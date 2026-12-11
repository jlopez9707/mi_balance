import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/data/repositories/ajustes_repository.dart';
import 'package:mi_balance/data/repositories/respaldo_repository.dart';
import 'package:mi_balance/domain/recordatorio_respaldo.dart';
import 'package:mi_balance/features/respaldo/archivos_respaldo.dart';
import 'package:mi_balance/features/respaldo/respaldo_screen.dart';

import '../helpers_ui.dart';

class ArchivosFalsos implements ArchivosRespaldo {
  Uint8List? guardado;
  Uint8List? paraElegir;

  @override
  Future<bool> guardar(String nombre, Uint8List bytes) async {
    guardado = bytes;
    return true;
  }

  @override
  Future<bool> compartir(
    String nombre,
    Uint8List bytes, {
    String? asunto,
  }) async =>
      true;

  @override
  Future<Uint8List?> elegir() async => paraElegir;
}

String saldoTotal(WidgetTester tester) => tester
    .widget<Text>(find.byKey(const Key('saldo_total'), skipOffstage: false))
    .data!;

/// Desplaza hasta el botón (puede quedar bajo la barra inferior) y lo toca.
Future<void> tocarBoton(WidgetTester tester, String clave) async {
  final boton = find.byKey(Key(clave));
  await tester.scrollUntilVisible(
    boton,
    200,
    scrollable: find
        .descendant(
          of: find.byType(RespaldoScreen),
          matching: find.byType(Scrollable),
        )
        .first,
  );
  await tester.pump();
  await tocar(tester, boton);
}

Future<void> abrirRespaldo(WidgetTester tester) async {
  await tocar(tester, find.text('Ajustes'));
  await tocar(tester, find.text('Respaldo y restauración'));
}

void main() {
  testWidgets('guardar un respaldo registra la fecha', (tester) async {
    final archivos = ArchivosFalsos();
    await montarApp(
      tester,
      overrides: [archivosRespaldoProvider.overrideWithValue(archivos)],
    );
    await abrirRespaldo(tester);
    expect(find.text('Aún no has hecho ningún respaldo.'), findsOneWidget);

    await tocarBoton(tester, 'respaldo_guardar');
    expect(archivos.guardado, isNotNull);
    expect(find.text('Respaldo guardado'), findsOneWidget);
    expect(
      tester.widget<Text>(find.byKey(const Key('ultimo_respaldo'))).data,
      startsWith('Último respaldo: 15 dic 2026'),
    );
    final json = jsonDecode(utf8.decode(archivos.guardado!)) as Map;
    expect(json['app'], 'mi_balance');
  });

  testWidgets('restaurar reemplaza los datos tras confirmar', (tester) async {
    final archivos = ArchivosFalsos();
    await montarApp(
      tester,
      overrides: [archivosRespaldoProvider.overrideWithValue(archivos)],
      preparar: (e) async {
        // Respaldo sin movimientos; luego un gasto que se perderá.
        archivos.paraElegir =
            await RespaldoRepository(e.db, reloj: e.reloj).exportar();
        await e.movimientos.crear(e.gasto(2500));
      },
    );
    expect(saldoTotal(tester), 'Bs. 75,00');

    await abrirRespaldo(tester);
    await tocarBoton(tester, 'respaldo_restaurar');
    expect(find.text('¿Restaurar este respaldo?'), findsOneWidget);
    expect(find.textContaining('0 movimientos en 2 cuentas'), findsOneWidget);
    await tocar(tester, find.widgetWithText(FilledButton, 'Restaurar'));

    expect(find.text('Datos restaurados'), findsOneWidget);
    await asentar(tester, vueltas: 12);
    expect(saldoTotal(tester), 'Bs. 100,00');
  });

  testWidgets('un archivo que no es respaldo se rechaza sin cambiar nada',
      (tester) async {
    final archivos = ArchivosFalsos()
      ..paraElegir = Uint8List.fromList(utf8.encode('hola'));
    await montarApp(
      tester,
      overrides: [archivosRespaldoProvider.overrideWithValue(archivos)],
    );
    await abrirRespaldo(tester);
    await tocarBoton(tester, 'respaldo_restaurar');
    expect(
      find.text('Ese archivo no es un respaldo de Mi Balance.'),
      findsOneWidget,
    );
    expect(find.text('¿Restaurar este respaldo?'), findsNothing);
  });

  testWidgets('recordatorio semanal en Inicio; "Más tarde" lo oculta',
      (tester) async {
    await montarApp(
      tester,
      preparar: (e) async {
        await e.movimientos.crear(e.gasto(100));
        final ajustes = AjustesRepository(e.db);
        await ajustes.guardar(
          ClavesAjustes.modoAlmacenamiento,
          ModoAlmacenamiento.conRespaldo.name,
        );
        final hace9 = hoyEnPruebas.subtract(const Duration(days: 9));
        await ajustes.guardar(
          ClavesAjustes.ultimoRespaldo,
          '${hace9.millisecondsSinceEpoch}',
        );
      },
    );
    expect(find.text('Tu último respaldo fue hace 9 días.'), findsOneWidget);

    await tocar(tester, find.text('Más tarde'));
    expect(find.byKey(const Key('recordatorio_respaldo')), findsNothing);
  });

  testWidgets('el recordatorio no aparece en modo "Solo en este teléfono"',
      (tester) async {
    await montarApp(
      tester,
      preparar: (e) => e.movimientos.crear(e.gasto(100)),
    );
    expect(find.byKey(const Key('recordatorio_respaldo')), findsNothing);
  });

  testWidgets('tamaño de letra: se aplica al instante y se guarda',
      (tester) async {
    final e = await montarApp(tester);
    await tocar(tester, find.text('Ajustes'));
    await tocar(tester, find.text('Tamaño de letra'));
    await tocar(tester, find.text('Grande'));

    final escala = MediaQuery.textScalerOf(
      tester.element(find.text('Así se verán los textos de la app.')),
    );
    expect(escala.scale(10), closeTo(11.5, 0.001));

    await tocar(tester, find.text('Aceptar'));
    expect(find.text('Grande'), findsOneWidget); // subtítulo en Ajustes
    await desmontar(tester);
    final guardado = await tester
        .runAsync(() => e.db.ajustesDao.leer(ClavesAjustes.tamanoFuente));
    expect(guardado, 'grande');
  });
}
