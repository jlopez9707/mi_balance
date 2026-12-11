import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mi_balance/core/settings/theme_mode_provider.dart';

import '../helpers_ui.dart';

/// Pautas de accesibilidad de Flutter en las pantallas principales:
/// todo lo tocable tiene etiqueta (TalkBack) y mide al menos 48×48 dp.
Future<void> revisar(WidgetTester tester) async {
  await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
  await expectLater(tester, meetsGuideline(textContrastGuideline));
}

void main() {
  testWidgets('Inicio', (tester) async {
    final semantica = tester.ensureSemantics();
    await montarApp(tester, preparar: (e) => e.movimientos.crear(e.gasto(100)));
    await revisar(tester);
    semantica.dispose();
  });

  testWidgets('Movimientos con filtros', (tester) async {
    final semantica = tester.ensureSemantics();
    await montarApp(tester, preparar: (e) => e.movimientos.crear(e.gasto(100)));
    await tocar(tester, find.text('Movimientos'));
    await revisar(tester);
    semantica.dispose();
  });

  testWidgets('Nuevo movimiento', (tester) async {
    final semantica = tester.ensureSemantics();
    await montarApp(tester);
    await tocar(tester, find.byKey(const Key('boton_nuevo_movimiento')));
    await revisar(tester);
    semantica.dispose();
  });

  testWidgets('Reportes', (tester) async {
    final semantica = tester.ensureSemantics();
    await montarApp(tester, preparar: (e) => e.movimientos.crear(e.gasto(100)));
    await tocar(tester, find.text('Reportes'));
    await revisar(tester);
    semantica.dispose();
  });

  testWidgets('Ajustes', (tester) async {
    final semantica = tester.ensureSemantics();
    await montarApp(tester);
    await tocar(tester, find.text('Ajustes'));
    await revisar(tester);
    semantica.dispose();
  });

  testWidgets('modo oscuro: Inicio, Movimientos y Reportes', (tester) async {
    final semantica = tester.ensureSemantics();
    await montarApp(
      tester,
      overrides: [temaInicialProvider.overrideWithValue(ThemeMode.dark)],
      preparar: (e) => e.movimientos.crear(e.gasto(100)),
    );
    await revisar(tester);
    await tocar(tester, find.text('Movimientos'));
    await revisar(tester);
    await tocar(tester, find.text('Reportes'));
    await revisar(tester);
    semantica.dispose();
  });
}
