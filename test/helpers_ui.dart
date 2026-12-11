import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/app.dart';
import 'package:mi_balance/core/settings/sesion_provider.dart';
import 'package:mi_balance/data/providers.dart';

import 'data/helpers.dart';

/// Deja correr la base (tiempo real) y avanza la UI (tiempo simulado).
/// No usa `pumpAndSettle`: un indicador de carga nunca "se asienta".
Future<void> asentar(WidgetTester tester, {int vueltas = 6}) async {
  for (var i = 0; i < vueltas; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 30)),
    );
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> tocar(WidgetTester tester, Finder f) async {
  await tester.tap(f);
  await asentar(tester);
}

/// Pantalla de teléfono en español.
void prepararPantalla(WidgetTester tester) {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 2.75;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.localesTestValue = const [Locale('es')];
  addTearDown(tester.platformDispatcher.clearLocalesTestValue);
}

/// "Hoy" para las pantallas en las pruebas de UI (mes del resumen, filtros).
final hoyEnPruebas = DateTime(2026, 12, 15, 12);

/// Desmonta la app para cerrar consultas observadas antes de leer la base.
Future<void> desmontar(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  // Deja terminar las consultas que quedaron a medias en el reloj simulado
  // (retienen la base y bloquearían su cierre).
  for (var i = 0; i < 5; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// App configurada sobre el escenario de prueba (Bs. 100,00 en efectivo).
///
/// Los datos extra se cargan con [preparar] **antes** de montar la app:
/// escribir en la base con la app montada puede bloquearse, porque las
/// pantallas relanzan sus consultas en el reloj simulado.
Future<Escenario> montarApp(
  WidgetTester tester, {
  Future<void> Function(Escenario e)? preparar,
  bool guiaPendiente = false,
  List<Override> overrides = const [],
}) async {
  prepararPantalla(tester);
  final e = (await tester.runAsync(() async {
    final e = await Escenario.crear();
    await preparar?.call(e);
    return e;
  }))!;
  addTearDown(() => tester.runAsync(e.db.close));
  // Se ejecuta antes que el cierre (orden inverso).
  addTearDown(() => desmontar(tester));
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        ...overrides,
        databaseProvider.overrideWithValue(e.db),
        relojProvider.overrideWithValue(
          () => hoyEnPruebas.millisecondsSinceEpoch,
        ),
        sesionInicialProvider.overrideWithValue(
          Sesion(
            libroActivoId: e.libroId,
            bienvenidaVista: true,
            guiaPendiente: guiaPendiente,
          ),
        ),
      ],
      child: const MiBalanceApp(),
    ),
  );
  await asentar(tester);
  return e;
}
