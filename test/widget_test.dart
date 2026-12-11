import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/app.dart';

void main() {
  testWidgets('La app arranca con la barra de navegación', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: MiBalanceApp()));
    await tester.pumpAndSettle();

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationDestination), findsNWidgets(4));
  });
}
