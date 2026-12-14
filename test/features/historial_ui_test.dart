import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/data/repositories/movimientos_repository.dart';
import 'package:mi_balance/domain/enums.dart';
import 'package:mi_balance/features/movimientos/fila_movimiento.dart';

import '../data/helpers.dart';
import '../helpers_ui.dart';

/// Último texto del widget con [clave] (o el propio, si es un `Text`).
String textoEn(WidgetTester tester, String clave) => tester
    .widgetList<Text>(
      find.descendant(
        of: find.byKey(Key(clave), skipOffstage: false),
        matching: find.byType(Text, skipOffstage: false),
        matchRoot: true,
      ),
    )
    .last
    .data!;

Finder filas() => find.byType(FilaMovimiento);

/// Dos gastos y un ingreso en diciembre; un gasto en noviembre.
Future<void> datosDelMes(Escenario e) async {
  await e.movimientos.crear(e.gasto(3000, fecha: DateTime(2026, 12, 10)));
  await e.movimientos.crear(
    DatosMovimiento(
      libroId: e.libroId,
      tipo: TipoMovimiento.gasto,
      fecha: DateTime(2026, 12, 11),
      cuentaId: e.efectivo,
      monto: 1500,
      categoriaId: e.transporte,
      nota: 'Pasaje al centro',
    ),
  );
  await e.movimientos.crear(e.ingreso(50000, fecha: DateTime(2026, 12, 2)));
  await e.movimientos.crear(e.gasto(1000, fecha: DateTime(2026, 11, 20)));
}

void main() {
  testWidgets('Inicio: resumen del mes, cambio de mes y paso al historial',
      (tester) async {
    await montarApp(tester, preparar: datosDelMes);

    expect(find.text('Diciembre de 2026'), findsOneWidget);
    expect(textoEn(tester, 'resumen_ingresos'), 'Bs. 500,00');
    expect(textoEn(tester, 'resumen_gastos'), 'Bs. 45,00');
    expect(textoEn(tester, 'resumen_ganancia'), 'Bs. 455,00');

    await tocar(tester, find.byTooltip('Período anterior'));
    expect(find.text('Noviembre de 2026'), findsOneWidget);
    expect(textoEn(tester, 'resumen_ingresos'), 'Bs. 0,00');
    expect(textoEn(tester, 'resumen_gastos'), 'Bs. 10,00');

    // Tocar "Gastos" abre el historial de gastos de noviembre.
    await tocar(tester, find.byKey(const Key('resumen_gastos')));
    expect(filas(), findsOneWidget);
    expect(find.widgetWithText(InputChip, 'Gastos'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const Key('selector_periodo_historial')),
        matching: find.text('Noviembre de 2026'),
      ),
      findsOneWidget,
    );
    expect(textoEn(tester, 'total_gastos_filtro_VES'), '−Bs. 10,00');

    // Las flechas del historial recorren los meses.
    await tocar(
      tester,
      find.descendant(
        of: find.byKey(const Key('selector_periodo_historial')),
        matching: find.byTooltip('Período siguiente'),
      ),
    );
    expect(filas(), findsNWidgets(2));
    expect(textoEn(tester, 'total_gastos_filtro_VES'), '−Bs. 45,00');
  });

  testWidgets('búsqueda por nota y por categoría; sin resultados',
      (tester) async {
    await montarApp(tester, preparar: datosDelMes);
    await tocar(tester, find.text('Movimientos'));
    expect(filas(), findsNWidgets(4));

    await tocar(tester, find.byTooltip('Buscar en notas y categorías'));
    await tester.enterText(find.byKey(const Key('campo_busqueda')), 'pasaje');
    await tester.pump(const Duration(milliseconds: 400));
    await asentar(tester);
    expect(filas(), findsOneWidget);

    await tester.enterText(find.byKey(const Key('campo_busqueda')), 'comida');
    await tester.pump(const Duration(milliseconds: 400));
    await asentar(tester);
    expect(filas(), findsNWidgets(2));

    await tester.enterText(find.byKey(const Key('campo_busqueda')), 'zzz');
    await tester.pump(const Duration(milliseconds: 400));
    await asentar(tester);
    expect(find.text('Sin resultados'), findsOneWidget);

    await tocar(tester, find.widgetWithText(TextButton, 'Limpiar'));
    expect(filas(), findsNWidgets(4));
    expect(find.byKey(const Key('campo_busqueda')), findsNothing);
  });

  testWidgets('hoja de filtros: tipo y cuenta; quitar un filtro',
      (tester) async {
    await montarApp(tester, preparar: datosDelMes);
    await tocar(tester, find.text('Movimientos'));

    await tocar(tester, find.byKey(const Key('boton_filtros')));
    await tocar(tester, find.widgetWithText(FilterChip, 'Gastos'));
    await tocar(tester, find.widgetWithText(ChoiceChip, 'Efectivo').last);
    await tocar(tester, find.byKey(const Key('aplicar_filtros')));

    expect(filas(), findsNWidgets(3));
    expect(find.text('3 movimientos'), findsOneWidget);
    expect(textoEn(tester, 'total_gastos_filtro_VES'), '−Bs. 55,00');
    expect(find.text('2'), findsOneWidget); // insignia: dos filtros

    // Quitar el filtro de tipo deja solo el de cuenta.
    final chipGastos = find.widgetWithText(InputChip, 'Gastos');
    await tocar(
      tester,
      find.descendant(of: chipGastos, matching: find.byIcon(Icons.clear)),
    );
    expect(filas(), findsNWidgets(3)); // el ingreso fue a Banco
    expect(find.text('1'), findsOneWidget);
  });
}
