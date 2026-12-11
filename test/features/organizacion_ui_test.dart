import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/app.dart';
import 'package:mi_balance/core/settings/sesion_provider.dart';
import 'package:mi_balance/data/providers.dart';

import '../data/helpers.dart';

/// App configurada sobre el escenario de prueba (Bs. 100,00 en efectivo).
Future<Escenario> montar(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 2.75;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.localesTestValue = const [Locale('es')];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);

  final e = (await tester.runAsync(Escenario.crear))!;
  addTearDown(() => tester.runAsync(e.db.close));
  // Se ejecuta antes que el cierre (orden inverso): desmonta la app para
  // cerrar las consultas observadas, o el cierre de la base se bloquea.
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(e.db),
        sesionInicialProvider.overrideWithValue(
          Sesion(libroActivoId: e.libroId, bienvenidaVista: true),
        ),
      ],
      child: const MiBalanceApp(),
    ),
  );
  await asentar(tester);
  return e;
}

/// Deja correr la base en tiempo real y luego redibuja.
Future<void> asentar(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 50)),
    );
    await tester.pumpAndSettle();
  }
}

Future<void> tocar(WidgetTester tester, Finder f) async {
  await tester.tap(f);
  await asentar(tester);
}

/// Desmonta la app para cerrar consultas observadas antes de leer la base.
Future<void> desmontar(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('crear una cuenta la muestra con su saldo y suma al total',
      (tester) async {
    final e = await montar(tester);
    await tocar(tester, find.text('Ajustes'));
    await tocar(tester, find.text('Cuentas'));

    expect(find.text('Efectivo'), findsWidgets);
    expect(find.text('Bs. 100,00'), findsWidgets);

    await tocar(tester, find.text('Nueva cuenta'));
    await tester.enterText(find.byType(TextFormField).first, 'Ahorros');
    await tester.enterText(find.byType(TextFormField).last, '50,5');
    await tocar(tester, find.text('Guardar'));

    expect(find.text('Ahorros'), findsOneWidget);
    expect(find.text('Bs. 50,50'), findsOneWidget);
    expect(find.text('Bs. 150,50'), findsOneWidget); // total

    await desmontar(tester);
    final cuentas = await tester.runAsync(
      () => e.db.select(e.db.cuentas).get(),
    );
    expect(cuentas!.map((c) => c.nombre), contains('Ahorros'));
  });

  testWidgets('eliminar una cuenta sin movimientos la quita de la lista',
      (tester) async {
    await montar(tester);
    await tocar(tester, find.text('Ajustes'));
    await tocar(tester, find.text('Cuentas'));
    await tocar(tester, find.text('Banco').first);

    await tocar(tester, find.byType(PopupMenuButton<String>));
    await tocar(tester, find.text('Eliminar'));
    expect(find.text('¿Eliminar la cuenta?'), findsOneWidget);
    await tocar(tester, find.widgetWithText(FilledButton, 'Eliminar'));

    expect(find.text('Cuenta eliminada'), findsOneWidget);
    expect(find.widgetWithText(ListTile, 'Banco'), findsNothing);
    await desmontar(tester);
  });

  testWidgets('agregar una subcategoría la muestra bajo su principal',
      (tester) async {
    final e = await montar(tester);
    await tocar(tester, find.text('Ajustes'));
    await tocar(tester, find.text('Categorías'));

    // Botón "+" de la fila "Comida".
    await tocar(
      tester,
      find.descendant(
        of: find.widgetWithText(ListTile, 'Comida'),
        matching: find.byIcon(Icons.add),
      ),
    );
    expect(find.text('Nueva subcategoría'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'Mercado');
    await tocar(tester, find.text('Guardar'));

    expect(find.text('Mercado'), findsOneWidget);
    await desmontar(tester);
    final mercado = await tester.runAsync(
      () => (e.db.select(e.db.categorias)
            ..where((c) => c.nombre.equals('Mercado')))
          .getSingle(),
    );
    expect(mercado!.padreId, e.comida);
  });

  testWidgets('al salir de un submenú de Ajustes, Ajustes vuelve a su raíz',
      (tester) async {
    await montar(tester);
    await tocar(tester, find.text('Ajustes'));
    await tocar(tester, find.text('Cuentas'));
    expect(find.text('Saldo total'), findsOneWidget);

    await tocar(tester, find.text('Inicio'));
    expect(find.text('Aún no hay movimientos'), findsOneWidget);

    await tocar(tester, find.text('Ajustes'));
    expect(find.text('Organización'), findsOneWidget);
    expect(find.text('Saldo total'), findsNothing);

    // Y el deslizamiento vuelve a funcionar desde la raíz.
    await tester.fling(find.byType(PageView), const Offset(400, 0), 1500);
    await asentar(tester);
    expect(find.text('Sin datos todavía'), findsOneWidget); // Reportes
    await desmontar(tester);
  });
}
