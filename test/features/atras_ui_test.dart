import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../helpers_ui.dart';

/// Simula el botón (o gesto) atrás de Android.
Future<void> atras(WidgetTester tester) async {
  await tester.binding.handlePopRoute();
  await asentar(tester);
}

/// Cuenta las veces que la app pidió cerrarse.
int Function() contarSalidas(WidgetTester tester) {
  var salidas = 0;
  tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
    SystemChannels.platform,
    (llamada) async {
      if (llamada.method == 'SystemNavigator.pop') salidas++;
      return null;
    },
  );
  addTearDown(
    () => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null),
  );
  return () => salidas;
}

bool enInicio(WidgetTester tester) =>
    tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex == 0;

void main() {
  testWidgets('en Inicio hay que presionar atrás dos veces para salir',
      (tester) async {
    final salidas = contarSalidas(tester);
    await montarApp(tester);

    await atras(tester);
    expect(find.text('Presiona atrás otra vez para salir'), findsOneWidget);
    expect(salidas(), 0);

    await atras(tester);
    expect(salidas(), 1);
  });

  testWidgets('pasado el aviso, un solo atrás no sale', (tester) async {
    final salidas = contarSalidas(tester);
    await montarApp(tester);

    await atras(tester);
    await tester.pump(const Duration(seconds: 3));
    await asentar(tester);
    await atras(tester);
    expect(salidas(), 0);
    expect(find.text('Presiona atrás otra vez para salir'), findsOneWidget);
  });

  testWidgets('atrás desde otra pestaña vuelve a Inicio sin salir',
      (tester) async {
    final salidas = contarSalidas(tester);
    await montarApp(tester);
    await tocar(tester, find.text('Reportes'));
    expect(enInicio(tester), isFalse);

    await atras(tester);
    expect(enInicio(tester), isTrue);
    expect(find.text('Presiona atrás otra vez para salir'), findsNothing);
    expect(salidas(), 0);
  });

  testWidgets('atrás en un submenú de Ajustes vuelve a Ajustes',
      (tester) async {
    final salidas = contarSalidas(tester);
    await montarApp(tester);
    await tocar(tester, find.text('Ajustes'));
    await tocar(tester, find.text('Cuentas'));
    expect(find.text('Nueva cuenta'), findsOneWidget);

    await atras(tester);
    expect(find.text('Nueva cuenta'), findsNothing);
    expect(find.text('Monedas'), findsOneWidget); // raíz de Ajustes
    await atras(tester);
    expect(enInicio(tester), isTrue);
    expect(salidas(), 0);
  });
}
