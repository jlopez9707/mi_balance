import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/app.dart';
import 'package:mi_balance/core/settings/sesion_provider.dart';
import 'package:mi_balance/data/providers.dart';

import 'data/helpers.dart';

Future<void> montarAppConfigurada(WidgetTester tester) async {
  final db = baseEnMemoria();
  addTearDown(() => tester.runAsync(db.close));
  // Se ejecuta antes que el cierre (orden inverso): desmonta la app para
  // cerrar las consultas observadas, o el cierre de la base se bloquea.
  addTearDown(() async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
  });
  tester.platformDispatcher.localesTestValue = const [Locale('es')];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        databaseProvider.overrideWithValue(db),
        sesionInicialProvider.overrideWithValue(
          const Sesion(libroActivoId: 'libro', bienvenidaVista: true),
        ),
      ],
      child: const MiBalanceApp(),
    ),
  );
  await tester.pumpAndSettle();
}

int pestanaSeleccionada(WidgetTester tester) =>
    tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex;

void main() {
  testWidgets('Ya configurada, la app arranca en Inicio con la barra',
      (tester) async {
    await montarAppConfigurada(tester);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(4));
    expect(pestanaSeleccionada(tester), 0);
  });

  testWidgets('deslizar cambia de pestaña y la barra la sigue', (tester) async {
    await montarAppConfigurada(tester);

    await tester.fling(find.byType(PageView), const Offset(-400, 0), 1500);
    await tester.pumpAndSettle();
    expect(pestanaSeleccionada(tester), 1);
    expect(find.text('Tu historial está vacío'), findsOneWidget);

    await tester.fling(find.byType(PageView), const Offset(400, 0), 1500);
    await tester.pumpAndSettle();
    expect(pestanaSeleccionada(tester), 0);

    // Tocar la barra mueve las páginas.
    await tester.tap(find.text('Ajustes'));
    await tester.pumpAndSettle();
    expect(pestanaSeleccionada(tester), 3);
    expect(find.text('Tema'), findsOneWidget);

    // Al volver a Inicio, su contenido sigue ahí.
    await tester.tap(find.text('Inicio'));
    await tester.pumpAndSettle();
    expect(find.text('Aún no hay movimientos'), findsOneWidget);
  });
}
