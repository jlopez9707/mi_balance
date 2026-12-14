import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/domain/enums.dart';

import '../data/helpers.dart';
import '../helpers_ui.dart';

/// Agrega dólares y una cuenta "Zelle" con $ 50,00.
Future<void> conDolares(Escenario e, {int gastoUsd = 0}) async {
  final usd = await e.libros.crearMoneda(
    codigo: 'USD',
    nombre: 'Dólar',
    simbolo: r'$',
  );
  final zelle = await e.cuentas.crear(
    libroId: e.libroId,
    monedaId: usd,
    nombre: 'Zelle',
    tipo: TipoCuenta.billeteraDigital,
    saldoInicial: 5000,
  );
  if (gastoUsd > 0) {
    await e.movimientos.crear(e.gasto(gastoUsd, cuenta: zelle));
  }
}

String texto(WidgetTester tester, Finder f) => tester
    .widgetList<Text>(find.descendant(of: f, matching: find.byType(Text)))
    .map((t) => t.data)
    .join(' ');

void main() {
  testWidgets('Inicio: saldo por moneda y resumen con selector de moneda',
      (tester) async {
    await montarApp(
      tester,
      preparar: (e) async {
        await conDolares(e, gastoUsd: 1000);
        await e.movimientos.crear(e.gasto(4500));
      },
    );

    String clave(String k) => texto(tester, find.byKey(Key(k)));

    expect(clave('saldo_total_VES'), 'Bs. 55,00 VES');
    expect(clave('saldo_total_USD'), r'$ 40,00 USD');
    // Total en dólares y la cuenta Zelle, cada una en su moneda.
    expect(find.text(r'$ 40,00'), findsNWidgets(2));
    // Cada cuenta dice su moneda.
    expect(find.text('Efectivo · VES'), findsOneWidget);
    expect(find.textContaining('· USD'), findsOneWidget);

    // El resumen empieza en la principal; el selector cambia de moneda.
    expect(clave('resumen_gastos'), contains('Bs. 45,00'));
    await tocar(tester, find.byKey(const Key('moneda_USD')));
    expect(clave('resumen_gastos'), contains(r'$ 10,00'));
  });

  testWidgets('una sola moneda: sin selector y un solo saldo', (tester) async {
    await montarApp(tester);
    expect(find.byKey(const Key('saldo_total')), findsOneWidget);
    expect(find.byKey(const Key('moneda_VES')), findsNothing);
  });

  testWidgets('crear una cuenta en otra moneda', (tester) async {
    final e = await montarApp(tester, preparar: conDolares);
    await tocar(tester, find.text('Ajustes'));
    await tocar(tester, find.text('Cuentas'));
    await tocar(tester, find.text('Nueva cuenta'));
    // Pantalla alta: todo el formulario se construye sin desplazarse.
    tester.view.physicalSize = const Size(1080, 4800);
    await asentar(tester);

    await tester.enterText(find.byType(TextFormField).first, 'Binance');
    await tocar(tester, find.text('VES · Bolívar'));
    await tocar(tester, find.text('USD · Dólar').last);
    await tester.enterText(find.byType(TextFormField).last, '25');
    await tocar(tester, find.text('Guardar'));

    expect(find.text('Binance'), findsOneWidget);
    expect(find.text(r'$ 25,00'), findsOneWidget);

    await desmontar(tester);
    final cuentas = await tester.runAsync(
      () => e.db.select(e.db.cuentas).get(),
    );
    final binance = cuentas!.firstWhere((c) => c.nombre == 'Binance');
    expect(binance.monedaId, isNot(e.monedaId));
    expect(binance.saldoInicial, 2500);
  });

  testWidgets('transferir solo ofrece cuentas de la misma moneda',
      (tester) async {
    await montarApp(tester, preparar: conDolares);
    await tocar(tester, find.byKey(const Key('boton_nuevo_movimiento')));
    await tocar(tester, find.text('Transferencia'));

    // Desde Efectivo (VES): Banco sí, Zelle (USD) no.
    expect(find.text('Banco · VES'), findsNWidgets(2)); // desde y hacia
    expect(find.text('Zelle · USD'), findsOneWidget); // solo en "Desde"

    await tester.ensureVisible(find.text('Zelle · USD'));
    await asentar(tester);
    await tocar(tester, find.text('Zelle · USD'));
    expect(
      find.text('No hay otra cuenta en USD. Por ahora solo se transfiere '
          'entre cuentas de la misma moneda.'),
      findsOneWidget,
    );
    // El monto se muestra en dólares.
    expect(find.text(r'$ 0,00'), findsOneWidget);
  });

  testWidgets(
      'cambiar la moneda de una cuenta con movimientos avisa y pide '
      'confirmación', (tester) async {
    final e = await montarApp(
      tester,
      preparar: (e) async {
        await conDolares(e);
        await e.movimientos.crear(e.gasto(2500));
      },
    );
    await tocar(tester, find.text('Ajustes'));
    await tocar(tester, find.text('Cuentas'));
    await tocar(tester, find.widgetWithText(ListTile, 'Efectivo').last);
    tester.view.physicalSize = const Size(1080, 4800);
    await asentar(tester);

    expect(find.byKey(const Key('aviso_cambio_moneda')), findsNothing);
    await tocar(tester, find.text('VES · Bolívar'));
    await tocar(tester, find.text('USD · Dólar').last);
    expect(find.byKey(const Key('aviso_cambio_moneda')), findsOneWidget);
    expect(find.textContaining('no se aplica ninguna tasa'), findsOneWidget);

    await tocar(tester, find.text('Guardar'));
    expect(find.text('¿Cambiar la moneda?'), findsOneWidget);
    await tocar(tester, find.text('Cambiar moneda'));

    await desmontar(tester);
    final resultado = await tester.runAsync(() async {
      final cuenta = await e.cuentas.porId(e.efectivo);
      final moneda = await e.libros.moneda(cuenta!.monedaId);
      final saldos = await e.cuentas.saldos(e.libroId);
      final movimientos = await e.db.select(e.db.movimientos).get();
      return (moneda!.codigo, saldos.saldoDe(e.efectivo), movimientos.length);
    });
    // Mismo número, sin ajuste.
    expect(resultado, ('USD', 7500, 1));
  });

  testWidgets('con transferencias, la moneda de la cuenta queda fija',
      (tester) async {
    await montarApp(
      tester,
      preparar: (e) async {
        await conDolares(e);
        await e.movimientos
            .crear(e.transferencia(100, de: e.banco, a: e.efectivo));
      },
    );
    await tocar(tester, find.text('Ajustes'));
    await tocar(tester, find.text('Cuentas'));
    await tocar(tester, find.widgetWithText(ListTile, 'Efectivo').last);
    tester.view.physicalSize = const Size(1080, 4800);
    await asentar(tester);

    expect(
      find.text('La moneda no se puede cambiar porque la cuenta tiene '
          'transferencias con otras cuentas.'),
      findsOneWidget,
    );
    expect(find.text('Agregar moneda'), findsNothing);
  });

  testWidgets('el historial empieza sin filtros y muestra el código',
      (tester) async {
    await montarApp(
      tester,
      preparar: (e) async {
        await conDolares(e, gastoUsd: 1000);
        await e.movimientos.crear(e.gasto(4500));
      },
    );
    await tocar(tester, find.text('Movimientos'));

    expect(find.byType(InputChip), findsNothing);
    expect(find.text('−Bs. 45,00'), findsOneWidget);
    expect(find.text(r'−$ 10,00'), findsOneWidget);
    expect(find.text('USD'), findsOneWidget);
    expect(find.text('VES'), findsOneWidget);
  });

  testWidgets('al salir de Movimientos se quitan búsqueda y filtros',
      (tester) async {
    Future<void> preparar(Escenario e) => e.movimientos.crear(e.gasto(4500));
    await montarApp(tester, preparar: preparar);
    await tocar(tester, find.text('Movimientos'));
    await tocar(tester, find.byTooltip('Buscar en notas y categorías'));
    await tester.enterText(find.byKey(const Key('campo_busqueda')), 'xyz');
    await asentar(tester);
    expect(find.text('−Bs. 45,00'), findsNothing);

    await tocar(tester, find.text('Inicio'));
    await tocar(tester, find.text('Movimientos'));
    expect(find.text('−Bs. 45,00'), findsOneWidget);
    expect(find.byKey(const Key('campo_busqueda')), findsNothing);
  });

  testWidgets('Reportes vuelve al mes actual al regresar a la pestaña',
      (tester) async {
    Future<void> preparar(Escenario e) => e.movimientos.crear(e.gasto(4500));
    await montarApp(tester, preparar: preparar);
    await tocar(tester, find.text('Reportes'));
    final selector = find.byKey(const Key('selector_periodo_reportes'));
    await tocar(
      tester,
      find.descendant(
        of: selector,
        matching: find.byTooltip('Período anterior'),
      ),
    );
    expect(
      find.descendant(of: selector, matching: find.text('Noviembre de 2026')),
      findsOneWidget,
    );

    await tocar(tester, find.text('Inicio'));
    await tocar(tester, find.text('Reportes'));
    expect(
      find.descendant(of: selector, matching: find.text('Diciembre de 2026')),
      findsOneWidget,
    );
  });

  testWidgets('cambiar la moneda principal desde Ajustes → Monedas',
      (tester) async {
    final e = await montarApp(tester, preparar: conDolares);
    await tocar(tester, find.text('Ajustes'));
    await tocar(tester, find.text('Monedas'));
    await tocar(
      tester,
      find.descendant(
        of: find.byKey(const Key('tarjeta_moneda_principal')),
        matching: find.text('Cambiar'),
      ),
    );
    final usd = find.widgetWithText(RadioListTile<String>, 'USD · Dólar');
    await tocar(tester, usd);

    expect(
      texto(tester, find.byKey(const Key('tarjeta_moneda_principal'))),
      contains('USD · Dólar'),
    );
    await desmontar(tester);
    final libro = await tester.runAsync(() => e.libros.libro(e.libroId));
    final moneda = await tester.runAsync(
      () => e.libros.moneda(libro!.monedaPrincipalId),
    );
    expect(moneda!.codigo, 'USD');
  });

  testWidgets('Reportes: chips de moneda junto a Mes/Año', (tester) async {
    await montarApp(
      tester,
      preparar: (e) async {
        await conDolares(e, gastoUsd: 1000);
        await e.movimientos.crear(e.gasto(4500));
      },
    );
    await tocar(tester, find.text('Reportes'));
    String total() =>
        tester.widget<Text>(find.byKey(const Key('total_categorias'))).data!;
    expect(total(), contains('Bs. 45,00'));

    // Dos monedas caben en la mitad derecha: misma fila que Mes/Año.
    final mes = tester.getCenter(find.text('Mes'));
    final usd = find.byKey(const Key('moneda_USD'));
    expect(tester.getCenter(usd).dy, closeTo(mes.dy, 4));
    await tocar(tester, usd);
    expect(total(), contains(r'$ 10,00'));
  });

  testWidgets('Reportes: si las monedas no caben al lado, van debajo',
      (tester) async {
    await montarApp(
      tester,
      preparar: (e) async {
        await conDolares(e, gastoUsd: 1000);
        for (final codigo in ['EUR', 'COP', 'BRL', 'MXN']) {
          final id = await e.libros
              .crearMoneda(codigo: codigo, nombre: codigo, simbolo: codigo);
          await e.cuentas.crear(
            libroId: e.libroId,
            monedaId: id,
            nombre: 'Cuenta $codigo',
            tipo: TipoCuenta.banco,
          );
        }
      },
    );
    await tocar(tester, find.text('Reportes'));
    final mes = tester.getCenter(find.text('Mes'));
    final ves = tester.getCenter(find.byKey(const Key('moneda_VES')));
    expect(ves.dy, greaterThan(mes.dy + 20));
  });
}
