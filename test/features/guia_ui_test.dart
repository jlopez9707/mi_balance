import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/data/repositories/ajustes_repository.dart';

import '../data/helpers.dart';
import '../helpers_ui.dart';

/// Espera a que aparezca la guía (empieza tras una breve pausa).
Future<void> esperarGuia(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 500));
  await asentar(tester);
}

Future<String?> estadoGuia(WidgetTester tester, Escenario e) async {
  await desmontar(tester);
  final valor = await tester.runAsync(
    () => e.db.ajustesDao.leer(ClavesAjustes.guiaPrimerMovimiento),
  );
  return valor;
}

final tarjeta = find.byKey(const Key('guia_tarjeta'));

void main() {
  testWidgets('guía completa: botón + y los 5 pasos del formulario',
      (tester) async {
    final e = await montarApp(tester, guiaPendiente: true);
    await esperarGuia(tester);
    expect(find.text('Paso 1 de 6'), findsOneWidget);
    expect(find.text('Registra tu primer movimiento'), findsOneWidget);

    await tocar(tester, find.text('Probar'));
    await esperarGuia(tester);
    expect(find.text('Nuevo movimiento'), findsOneWidget);
    expect(find.text('Paso 2 de 6'), findsOneWidget);
    expect(find.text('Elige el tipo'), findsOneWidget);

    for (final titulo in [
      'Escribe el monto',
      'Elige la cuenta',
      'Elige la categoría',
      'Guarda',
    ]) {
      await tocar(tester, find.byKey(const Key('guia_siguiente')));
      expect(find.text(titulo), findsOneWidget);
    }
    expect(find.text('Paso 6 de 6'), findsOneWidget);
    await tocar(tester, find.text('¡Listo!'));
    expect(tarjeta, findsNothing);

    // El formulario queda listo para usarse.
    expect(find.byKey(const Key('guardar_movimiento')), findsOneWidget);
    expect(await estadoGuia(tester, e), ClavesAjustes.guiaVista);
  });

  testWidgets('omitir la guía en Inicio no la vuelve a mostrar',
      (tester) async {
    final e = await montarApp(tester, guiaPendiente: true);
    await esperarGuia(tester);
    await tocar(tester, find.text('Omitir guía'));
    expect(tarjeta, findsNothing);

    await tocar(tester, find.byKey(const Key('boton_nuevo_movimiento')));
    await esperarGuia(tester);
    expect(tarjeta, findsNothing);
    expect(await estadoGuia(tester, e), ClavesAjustes.guiaVista);
  });

  testWidgets('"Ver tutorial de nuevo" termina en Inicio con la guía',
      (tester) async {
    await montarApp(tester);
    await tocar(tester, find.text('Ajustes'));
    await tocar(tester, find.text('Ver tutorial de nuevo'));
    await tocar(tester, find.text('Saltar'));
    await esperarGuia(tester);
    expect(find.text('Paso 1 de 6'), findsOneWidget);
  });
}
