import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/core/settings/sesion_provider.dart';
import 'package:mi_balance/data/providers.dart';
import 'package:mi_balance/domain/enums.dart';
import 'package:mi_balance/features/moneda/editor_moneda.dart';
import 'package:mi_balance/features/moneda/moneda_screen.dart';
import 'package:mi_balance/l10n/app_localizations.dart';

import '../data/helpers.dart';

/// Monta el editor con estado en un StatefulBuilder y devuelve un getter
/// de los valores actuales.
Future<ValoresMoneda Function()> montarEditor(
  WidgetTester tester, {
  required bool decimalesEditables,
}) async {
  var valores = const ValoresMoneda(
    codigo: 'VES',
    nombre: 'Bolívar',
    simbolo: 'Bs.',
  );
  await tester.pumpWidget(
    MaterialApp(
      locale: const Locale('es'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(
        body: StatefulBuilder(
          builder: (context, setState) => SingleChildScrollView(
            child: EditorMoneda(
              valores: valores,
              decimalesEditables: decimalesEditables,
              onChanged: (v) => setState(() => valores = v),
            ),
          ),
        ),
      ),
    ),
  );
  return () => valores;
}

/// Abre el desplegable de monedas y elige la que contiene [texto].
Future<void> elegirMoneda(WidgetTester tester, String texto) async {
  await tester.tap(find.byType(DropdownButtonFormField<String>));
  await tester.pumpAndSettle();
  await tester.tap(find.textContaining(texto).last);
  await tester.pumpAndSettle();
}

void main() {
  setUp(() {
    TestWidgetsFlutterBinding.ensureInitialized()
        .platformDispatcher
        .localesTestValue = const [Locale('es')];
  });

  testWidgets('en el asistente, elegir CLP pone 0 decimales', (tester) async {
    tester.view.physicalSize = const Size(1080, 3000);
    addTearDown(tester.view.reset);
    final valores = await montarEditor(tester, decimalesEditables: true);

    await elegirMoneda(tester, 'CLP');
    expect(valores().codigo, 'CLP');
    expect(valores().decimales, 0);
    expect(find.text(r'$ 123.456'), findsOneWidget);
  });

  testWidgets('"Otra" vacía los campos y escribir un código conocido lo elige',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 3000);
    addTearDown(tester.view.reset);
    final valores = await montarEditor(tester, decimalesEditables: true);
    expect(find.text('VES · Bolívar (Bs.)'), findsOneWidget);

    await elegirMoneda(tester, 'Otra');
    expect(valores().codigo, '');
    expect(valores().simbolo, '');

    await tester.enterText(find.widgetWithText(TextFormField, 'Código'), 'USD');
    await tester.pumpAndSettle();
    expect(find.text(r'USD · Dólar estadounidense ($)'), findsOneWidget);
  });

  testWidgets('al editar, los decimales no cambian', (tester) async {
    tester.view.physicalSize = const Size(1080, 3000);
    addTearDown(tester.view.reset);
    final valores = await montarEditor(tester, decimalesEditables: false);

    await elegirMoneda(tester, 'CLP');
    expect(valores().codigo, 'CLP');
    expect(valores().decimales, 2);
    expect(
      find.text('Los decimales no se pueden cambiar después de la '
          'configuración inicial.'),
      findsOneWidget,
    );
  });

  testWidgets('Ajustes → Moneda guarda los cambios sin tocar montos',
      (tester) async {
    tester.view.physicalSize = const Size(1080, 3000);
    addTearDown(tester.view.reset);
    final e = await tester.runAsync(Escenario.crear);
    addTearDown(() => tester.runAsync(e!.db.close));
    await tester.runAsync(() => e!.movimientos.crear(e.gasto(1250)));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(e!.db),
          sesionInicialProvider.overrideWithValue(
            Sesion(libroActivoId: e.libroId, bienvenidaVista: true),
          ),
        ],
        child: const MaterialApp(
          locale: Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: MonedaScreen(),
        ),
      ),
    );
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 100)),
    );
    await tester.pumpAndSettle();

    await elegirMoneda(tester, 'BRL');
    await tester.ensureVisible(find.text('100 R\$'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('100 R\$'));
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      await tester.tap(find.text('Guardar'));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();

    // Desmonta la pantalla para cerrar su consulta observada antes de leer
    // la base en tiempo real (si no, queda esperando al reloj simulado).
    await tester.pumpWidget(const SizedBox());
    await tester.pumpAndSettle();

    await tester.runAsync(() async {
      final moneda = await e.libros.moneda(e.monedaId);
      expect(moneda!.codigo, 'BRL');
      expect(moneda.simbolo, r'R$');
      expect(moneda.posicionSimbolo, PosicionSimbolo.despues);
      expect(moneda.decimales, 2);
      final saldos = await e.cuentas.saldos(e.libroId);
      expect(saldos.saldoDe(e.efectivo), 10000 - 1250);
    });
  });
}
