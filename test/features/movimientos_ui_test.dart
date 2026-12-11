import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/domain/enums.dart';
import 'package:mi_balance/features/cuentas/cuentas_screen.dart';
import 'package:mi_balance/features/movimientos/fila_movimiento.dart';
import 'package:mi_balance/features/movimientos/movimientos_providers.dart';
import 'package:mi_balance/features/movimientos/movimientos_screen.dart';

import '../helpers_ui.dart';

Future<void> teclear(WidgetTester tester, String teclas) async {
  for (final t in teclas.split(' ')) {
    await tester.tap(find.byKey(Key('tecla_$t')));
    await tester.pump();
  }
}

Future<void> guardar(WidgetTester tester) =>
    tocar(tester, find.byKey(const Key('guardar_movimiento')));

/// Saldo total de Inicio (aunque la pestaña esté fuera de la vista).
String saldoTotal(WidgetTester tester) => tester
    .widget<Text>(find.byKey(const Key('saldo_total'), skipOffstage: false))
    .data!;

void main() {
  testWidgets('gasto con la calculadora: 12+3 en Comida', (tester) async {
    final e = await montarApp(tester);
    await tocar(tester, find.byKey(const Key('boton_nuevo_movimiento')));
    expect(find.text('Nuevo movimiento'), findsOneWidget);

    await teclear(tester, '1 2 + 3');
    expect(find.text('12+3'), findsOneWidget);
    expect(find.text('Bs. 15,00'), findsOneWidget);

    await tocar(tester, find.text('Comida'));
    await guardar(tester);

    // De vuelta en Inicio: saldo total y saldo de Efectivo.
    expect(saldoTotal(tester), 'Bs. 85,00');
    expect(find.text('Bs. 85,00'), findsNWidgets(2));

    // En el historial.
    await tocar(tester, find.text('Movimientos'));
    expect(find.text('−Bs. 15,00'), findsOneWidget);
    expect(find.text('Comida'), findsOneWidget);

    await desmontar(tester);
    final movs = (await tester.runAsync(
      () => e.db.select(e.db.movimientos).get(),
    ))!;
    expect(movs.single.monto, 1500);
    expect(movs.single.tipo, TipoMovimiento.gasto);
    expect(movs.single.cuentaId, e.efectivo);
  });

  testWidgets('transferencia: no cambia el total', (tester) async {
    final e = await montarApp(tester);
    await tocar(tester, find.byKey(const Key('boton_nuevo_movimiento')));
    await tocar(tester, find.text('Transferencia'));
    await teclear(tester, '4 0');

    // Desde: Efectivo (preseleccionada). Hacia: Banco.
    await tocar(tester, find.widgetWithText(ChoiceChip, 'Banco').last);
    await guardar(tester);

    expect(saldoTotal(tester), 'Bs. 100,00');
    await tocar(tester, find.text('Movimientos'));
    expect(find.text('Efectivo → Banco'), findsOneWidget);

    await desmontar(tester);
    final saldos = (await tester.runAsync(() => e.cuentas.saldos(e.libroId)))!;
    expect(saldos.saldoDe(e.efectivo), 6000);
    expect(saldos.saldoDe(e.banco), 4000);
  });

  testWidgets('gasto dividido en dos categorías', (tester) async {
    final e = await montarApp(tester);
    await tocar(tester, find.byKey(const Key('boton_nuevo_movimiento')));
    await teclear(tester, '3 0');
    await tocar(tester, find.text('Comida'));
    await tocar(tester, find.byKey(const Key('tecla_ocultar')));
    await tocar(tester, find.text('Dividir en varias categorías'));

    // La primera parte trae Comida y el total; se ajusta a 20 + 10.
    await tester.enterText(find.byKey(const Key('parte_monto_0')), '20');
    await tocar(tester, find.byKey(const Key('parte_categoria_1')));
    await tocar(tester, find.text('Transporte').last);
    await tester.enterText(find.byKey(const Key('parte_monto_1')), '10');
    await asentar(tester);
    expect(find.text('Todo asignado'), findsOneWidget);

    await guardar(tester);
    expect(saldoTotal(tester), 'Bs. 70,00');
    await tocar(tester, find.text('Movimientos'));
    expect(find.text('Dividido'), findsOneWidget);

    await desmontar(tester);
    final mov = (await tester.runAsync(
      () => e.db.select(e.db.movimientos).getSingle(),
    ))!;
    expect(mov.dividido, isTrue);
    final partes =
        (await tester.runAsync(() => e.movimientos.partesDe(mov.id)))!;
    expect(
      partes.map((p) => (p.categoriaId, p.monto)),
      unorderedEquals([(e.comida, 2000), (e.transporte, 1000)]),
    );
  });

  testWidgets('editar y eliminar un movimiento', (tester) async {
    await montarApp(
      tester,
      preparar: (e) => e.movimientos.crear(e.gasto(1000)),
    );
    expect(saldoTotal(tester), 'Bs. 90,00');

    // Editar: 10 → 25.
    await tocar(tester, find.text('Movimientos'));
    await tocar(tester, find.text('Comida'));
    expect(find.text('Editar movimiento'), findsOneWidget);
    await tocar(tester, find.byKey(const Key('monto')));
    await teclear(tester, 'C 2 5');
    await guardar(tester);
    expect(saldoTotal(tester), 'Bs. 75,00');

    // Eliminar con confirmación.
    await tocar(tester, find.text('Comida'));
    await tocar(tester, find.byTooltip('Eliminar'));
    expect(find.text('¿Eliminar el movimiento?'), findsOneWidget);
    await tocar(tester, find.widgetWithText(FilledButton, 'Eliminar'));
    expect(saldoTotal(tester), 'Bs. 100,00');
    expect(find.text('Tu historial está vacío'), findsOneWidget);
  });

  testWidgets('sin categoría no deja guardar y lo explica', (tester) async {
    await montarApp(tester);
    await tocar(tester, find.byKey(const Key('boton_nuevo_movimiento')));
    await teclear(tester, '5');
    await guardar(tester);
    expect(find.text('Elige una categoría.'), findsOneWidget);
    expect(find.text('Nuevo movimiento'), findsOneWidget);
  });

  testWidgets('Inicio muestra el desglose por cuentas', (tester) async {
    await montarApp(
      tester,
      preparar: (e) => e.movimientos.crear(e.ingreso(25000)),
    );

    expect(saldoTotal(tester), 'Bs. 350,00');
    // Una fila por cuenta activa (el nombre "Efectivo" coincide con su tipo).
    expect(find.byType(FilaCuenta), findsNWidgets(2));
    expect(find.widgetWithText(FilaCuenta, 'Banco'), findsWidgets);
    expect(find.text('Bs. 250,00'), findsOneWidget); // Banco
    expect(find.text('Aún no hay movimientos'), findsNothing);

    // Tocar una cuenta abre su historial filtrado.
    await tocar(tester, find.widgetWithText(FilaCuenta, 'Banco').first);
    expect(find.widgetWithText(InputChip, 'Banco'), findsOneWidget);
    expect(find.byType(FilaMovimiento), findsOneWidget);
  });

  testWidgets('un solo botón +, fijo entre pestañas y oculto en Ajustes',
      (tester) async {
    await montarApp(tester);
    final boton = find.byType(FloatingActionButton, skipOffstage: false);
    expect(boton, findsOneWidget);

    await tocar(tester, find.text('Reportes'));
    expect(boton, findsOneWidget);

    await tocar(tester, find.text('Ajustes'));
    expect(find.byType(FloatingActionButton), findsNothing);
    await desmontar(tester);
  });

  testWidgets('los ajustes muestran su signo en el historial', (tester) async {
    await montarApp(
      tester,
      preparar: (e) async {
        // Efectivo 100 → 200 (+100); Banco 0 → −50 (−50).
        await e.movimientos.ajustarSaldo(
          libroId: e.libroId,
          cuentaId: e.efectivo,
          saldoNuevo: 20000,
        );
        await e.movimientos.ajustarSaldo(
          libroId: e.libroId,
          cuentaId: e.banco,
          saldoNuevo: -5000,
        );
      },
    );
    await tocar(tester, find.text('Movimientos'));
    expect(find.text('+Bs. 100,00'), findsOneWidget);
    expect(find.text('−Bs. 50,00'), findsOneWidget);
    await desmontar(tester);
  });

  testWidgets('el historial carga de 30 en 30 al desplazarse', (tester) async {
    await montarApp(
      tester,
      preparar: (e) async {
        for (var i = 1; i <= 35; i++) {
          await e.movimientos.crear(
            e.gasto(
              100,
              fecha: DateTime(2026, 11, 1, 8).add(Duration(hours: i)),
            ),
          );
        }
      },
    );
    await tocar(tester, find.text('Movimientos'));

    PaginaMovimientos pagina() => ProviderScope.containerOf(
          tester.element(find.byType(MovimientosScreen)),
        ).read(movimientosProvider).value!;

    expect(pagina().movimientos, hasLength(30));
    expect(pagina().hayMas, isTrue);

    // Desplazarse hasta el final carga el resto.
    for (var i = 0; i < 6 && pagina().hayMas; i++) {
      await tester.drag(find.byType(ListView).last, const Offset(0, -3000));
      await asentar(tester, vueltas: 3);
    }
    expect(pagina().movimientos, hasLength(35));
    expect(pagina().hayMas, isFalse);
  });
}
