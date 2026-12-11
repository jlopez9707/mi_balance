import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers_ui.dart';

int pestanaSeleccionada(WidgetTester tester) =>
    tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex;

void main() {
  testWidgets('Ya configurada, la app arranca en Inicio con la barra',
      (tester) async {
    await montarApp(tester);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(4));
    expect(pestanaSeleccionada(tester), 0);
    // Saldo total y la fila de Efectivo.
    expect(find.text('Bs. 100,00'), findsNWidgets(2));
  });

  testWidgets('deslizar cambia de pestaña y la barra la sigue', (tester) async {
    await montarApp(tester);

    await tester.fling(find.byType(PageView), const Offset(-400, 0), 1500);
    await asentar(tester);
    expect(pestanaSeleccionada(tester), 1);
    expect(find.text('Tu historial está vacío'), findsOneWidget);

    await tester.fling(find.byType(PageView), const Offset(400, 0), 1500);
    await asentar(tester);
    expect(pestanaSeleccionada(tester), 0);

    // Tocar la barra mueve las páginas.
    await tocar(tester, find.text('Ajustes'));
    expect(pestanaSeleccionada(tester), 3);
    expect(find.text('Tema'), findsOneWidget);

    // Al volver a Inicio, su contenido sigue ahí.
    await tocar(tester, find.text('Inicio'));
    expect(find.text('Aún no hay movimientos'), findsOneWidget);
  });
}
