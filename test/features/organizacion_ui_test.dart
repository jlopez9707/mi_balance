import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mi_balance/domain/enums.dart';

import '../helpers_ui.dart';

void main() {
  testWidgets('crear una cuenta la muestra con su saldo y suma al total',
      (tester) async {
    final e = await montarApp(tester);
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

  testWidgets('editar el saldo actual registra un ajuste por la diferencia',
      (tester) async {
    // Efectivo: saldo inicial 100 + ingreso 50 = 150.
    final e = await montarApp(
      tester,
      preparar: (e) => e.movimientos.crear(e.ingreso(5000, cuenta: e.efectivo)),
    );
    await tocar(tester, find.text('Ajustes'));
    await tocar(tester, find.text('Cuentas'));
    await tocar(tester, find.widgetWithText(ListTile, 'Bs. 150,00'));

    final campoSaldo = find.widgetWithText(TextFormField, 'Saldo actual');
    expect(
      tester.widget<TextFormField>(campoSaldo).controller!.text,
      '150,00',
    );
    await tester.enterText(campoSaldo, '200');
    await tester.pump();
    expect(find.text('Se registrará un ajuste de +Bs. 50,00.'), findsOneWidget);
    await tocar(tester, find.text('Guardar'));

    expect(find.text('Bs. 200,00'), findsWidgets);
    expect(find.text('Bs. 150,00'), findsNothing);

    await desmontar(tester);
    final resultado = await tester.runAsync(() async {
      final cuenta = await e.cuentas.porId(e.efectivo);
      final movs = await e.db.select(e.db.movimientos).get();
      return (cuenta!, movs);
    });
    final (cuenta, movs) = resultado!;
    expect(cuenta.saldoInicial, 10000); // no cambia
    final ajustes = movs.where((m) => m.tipo == TipoMovimiento.ajuste);
    expect(ajustes.map((m) => m.monto), [5000]);
  });

  testWidgets('eliminar una cuenta sin movimientos la quita de la lista',
      (tester) async {
    await montarApp(tester);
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
    final e = await montarApp(tester);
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
    await montarApp(tester);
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
