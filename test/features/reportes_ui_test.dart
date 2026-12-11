import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/data/repositories/movimientos_repository.dart';
import 'package:mi_balance/domain/enums.dart';
import 'package:mi_balance/features/movimientos/fila_movimiento.dart';

import '../data/helpers.dart';
import '../helpers_ui.dart';

/// Diciembre: Comida 30 (25 + parte de 5), Transporte 15 (parte), Sueldo 500.
/// Noviembre: Comida 10.
Future<void> datos(Escenario e) async {
  await e.movimientos.crear(e.gasto(2500, fecha: DateTime(2026, 12, 10)));
  await e.movimientos.crear(
    DatosMovimiento(
      libroId: e.libroId,
      tipo: TipoMovimiento.gasto,
      fecha: DateTime(2026, 12, 11),
      cuentaId: e.efectivo,
      monto: 2000,
      partes: [
        DatosParte(categoriaId: e.comida, monto: 500),
        DatosParte(categoriaId: e.transporte, monto: 1500),
      ],
    ),
  );
  await e.movimientos.crear(e.ingreso(50000, fecha: DateTime(2026, 12, 2)));
  await e.movimientos.crear(e.gasto(1000, fecha: DateTime(2026, 11, 20)));
}

Finder enPeriodo(String texto) => find.descendant(
      of: find.byKey(const Key('selector_periodo_reportes')),
      matching: find.text(texto),
    );

void main() {
  testWidgets('torta por categoría: montos, porcentajes, ingresos y año',
      (tester) async {
    await montarApp(tester, preparar: datos);
    await tocar(tester, find.text('Reportes'));

    expect(enPeriodo('Diciembre de 2026'), findsOneWidget);
    expect(find.text('Bs. 45,00'), findsOneWidget); // total en el centro
    expect(find.text('Comida'), findsOneWidget);
    expect(find.text('Bs. 30,00'), findsOneWidget); // 25 + parte de 5
    expect(find.text('66,7 %'), findsOneWidget);
    expect(find.text('Transporte'), findsOneWidget);
    expect(find.text('33,3 %'), findsOneWidget);
    expect(find.byKey(const Key('grafico_meses')), findsOneWidget);

    await tocar(
      tester,
      find.descendant(
        of: find.byType(SegmentedButton<TipoMovimiento>),
        matching: find.text('Ingresos'),
      ),
    );
    expect(find.text('Sueldo'), findsOneWidget);
    expect(find.text('100,0 %'), findsOneWidget);

    await tocar(tester, find.byTooltip('Período anterior'));
    expect(enPeriodo('Noviembre de 2026'), findsOneWidget);
    expect(find.text('No hay ingresos en este período.'), findsOneWidget);

    await tocar(tester, find.text('Año'));
    expect(enPeriodo('2026'), findsOneWidget);
    expect(find.text('Sueldo'), findsOneWidget);
  });

  testWidgets('tocar una categoría abre su historial del período',
      (tester) async {
    await montarApp(tester, preparar: datos);
    await tocar(tester, find.text('Reportes'));
    await tocar(tester, find.text('Transporte'));

    expect(find.widgetWithText(InputChip, 'Transporte'), findsOneWidget);
    expect(find.byType(FilaMovimiento), findsOneWidget); // el dividido
    expect(find.text('−Bs. 15,00'), findsOneWidget); // solo su parte
  });
}
