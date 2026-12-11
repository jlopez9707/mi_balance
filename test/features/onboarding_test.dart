import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/app.dart';
import 'package:mi_balance/core/settings/sesion_provider.dart';
import 'package:mi_balance/data/providers.dart';
import 'package:mi_balance/data/repositories/ajustes_repository.dart';

import '../data/helpers.dart';
import '../helpers_ui.dart';

/// Toca un botón que escribe en la base y espera (en tiempo real) a que
/// termine la escritura antes de seguir.
Future<void> tocarYGuardar(WidgetTester tester, String texto) =>
    tocar(tester, find.text(texto));

void main() {
  testWidgets(
      'primer uso: saltar bienvenida y configurar con valores por defecto',
      (tester) async {
    final db = baseEnMemoria();
    addTearDown(db.close);
    tester.platformDispatcher.localesTestValue = const [Locale('es')];
    addTearDown(tester.platformDispatcher.clearLocalesTestValue);
    // Pantalla de un teléfono típico (1080×2400).
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 2.75;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const MiBalanceApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Bienvenida
    expect(find.text('Registra en segundos'), findsOneWidget);
    await tocarYGuardar(tester, 'Saltar');

    // Paso 1: moneda (Bolívar por defecto)
    expect(find.text('Paso 1 de 3'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Bs. 1.234,56'),
      200,
      scrollable: find
          .descendant(
            of: find.byType(ListView),
            matching: find.byType(Scrollable),
          )
          .first,
    );
    expect(find.text('Bs. 1.234,56'), findsOneWidget);
    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();

    // Paso 2: cuenta (Efectivo por defecto) con saldo inicial
    expect(find.text('Paso 2 de 3'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField).last, '150,5');
    await tester.tap(find.text('Siguiente'));
    await tester.pumpAndSettle();

    // Paso 3: categorías (todas marcadas)
    expect(find.text('Paso 3 de 3'), findsOneWidget);
    await tocarYGuardar(tester, 'Listo');

    // Inicio, con la guía del primer movimiento.
    expect(find.byType(NavigationBar), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 500));
    await asentar(tester);
    expect(find.text('Registra tu primer movimiento'), findsOneWidget);
    await desmontar(tester);
    await tester.runAsync(() async {
      final sesion = await cargarSesion(AjustesRepository(db));
      expect(sesion.configurada, isTrue);
      expect(sesion.guiaPendiente, isTrue);
      final cuentas = await db.select(db.cuentas).get();
      expect(cuentas.single.nombre, 'Efectivo');
      expect(cuentas.single.saldoInicial, 15050);
      expect(await db.select(db.categorias).get(), hasLength(17));
    });
  });
}
