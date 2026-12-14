import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/data/repositories/movimientos_repository.dart';
import 'package:mi_balance/domain/enums.dart';
import 'package:mi_balance/domain/filtro_movimientos.dart';

import 'helpers.dart';

void main() {
  late Escenario e;

  setUp(() async => e = await Escenario.crear());
  tearDown(() => e.db.close());

  Future<List<int>> montos(FiltroMovimientos f) async => [
        for (final m
            in await e.movimientos.observarFiltrados(e.libroId, f).first)
          m.monto,
      ];

  Future<TotalesFiltro> totales(FiltroMovimientos f) =>
      e.movimientos.observarTotales(e.libroId, f).first;

  DatosMovimiento conNota(int monto, String nota, {DateTime? fecha}) =>
      DatosMovimiento(
        libroId: e.libroId,
        tipo: TipoMovimiento.gasto,
        fecha: fecha ?? DateTime(2026, 12, 6),
        cuentaId: e.efectivo,
        monto: monto,
        categoriaId: e.transporte,
        nota: nota,
      );

  group('periodo', () {
    test('mes: incluye el primer día y excluye el siguiente mes', () async {
      await e.movimientos.crear(e.gasto(100, fecha: DateTime(2026, 11, 30)));
      await e.movimientos.crear(e.gasto(200, fecha: DateTime(2026, 12)));
      await e.movimientos
          .crear(e.gasto(300, fecha: DateTime(2026, 12, 31, 23, 59)));
      await e.movimientos.crear(e.gasto(400, fecha: DateTime(2027)));

      final dic = Periodo.mes(DateTime(2026, 12, 15));
      expect(await montos(FiltroMovimientos(periodo: dic)), [300, 200]);
      expect(dic.anterior(), Periodo.mes(DateTime(2026, 11)));
      expect(dic.siguiente(), Periodo.mes(DateTime(2027)));
      expect(dic.siguiente().anterior(), dic);
    });

    test('rango: ambos días completos incluidos', () async {
      await e.movimientos.crear(e.gasto(100, fecha: DateTime(2026, 12, 2, 8)));
      await e.movimientos
          .crear(e.gasto(200, fecha: DateTime(2026, 12, 4, 23, 30)));
      await e.movimientos.crear(e.gasto(300, fecha: DateTime(2026, 12, 5)));

      final f = FiltroMovimientos(
        periodo: Periodo.rango(DateTime(2026, 12, 2), DateTime(2026, 12, 4)),
      );
      expect(await montos(f), [200, 100]);
    });
  });

  test('tipo y cuenta (origen o destino)', () async {
    await e.movimientos.crear(e.gasto(100));
    await e.movimientos.crear(e.ingreso(200));
    await e.movimientos.crear(e.transferencia(300, de: e.banco, a: e.efectivo));

    expect(
      await montos(const FiltroMovimientos(tipos: {TipoMovimiento.ingreso})),
      [200],
    );
    final efectivo = await montos(FiltroMovimientos(cuentaId: e.efectivo));
    expect(efectivo, unorderedEquals([100, 300]));
  });

  test('categoría: incluye subcategorías y partes; totales solo de esas partes',
      () async {
    final taxi = await e.categorias.crear(
      libroId: e.libroId,
      tipo: TipoCategoria.gasto,
      nombre: 'Taxi',
      padreId: e.transporte,
    );
    await e.movimientos.crear(e.gasto(100, categoria: e.transporte));
    await e.movimientos.crear(e.gasto(200, categoria: taxi));
    await e.movimientos.crear(e.gasto(400)); // comida
    await e.movimientos.crear(
      e.gasto(
        1000,
        partes: [
          DatosParte(categoriaId: e.comida, monto: 700),
          DatosParte(categoriaId: taxi, monto: 300),
        ],
      ),
    );

    final f = FiltroMovimientos(categoriaId: e.transporte);
    expect(await montos(f), unorderedEquals([100, 200, 1000]));
    final t = await totales(f);
    expect(t.cantidad, 3);
    expect(t.porMoneda[e.monedaId]!.gastos, 100 + 200 + 300);
  });

  test('búsqueda en la nota y en el nombre de la categoría', () async {
    await e.movimientos.crear(conNota(100, 'Pasaje al centro'));
    await e.movimientos.crear(conNota(200, '50% de descuento'));
    await e.movimientos.crear(e.gasto(300)); // Comida, sin nota

    expect(await montos(const FiltroMovimientos(texto: 'PASAJE')), [100]);
    expect(await montos(const FiltroMovimientos(texto: 'comi')), [300]);
    // Los comodines de LIKE se buscan como texto.
    expect(await montos(const FiltroMovimientos(texto: '%')), [200]);
    expect(await montos(const FiltroMovimientos(texto: '  ')), hasLength(3));
  });

  test('totales: ingresos y gastos; transferencias y ajustes no cuentan',
      () async {
    await e.movimientos.crear(e.gasto(100));
    await e.movimientos.crear(e.ingreso(500));
    await e.movimientos.crear(e.transferencia(50, de: e.banco, a: e.efectivo));
    await e.movimientos.ajustarSaldo(
      libroId: e.libroId,
      cuentaId: e.efectivo,
      saldoNuevo: 0,
    );

    final t = await totales(FiltroMovimientos.vacio);
    expect(t.cantidad, 4);
    final r = t.porMoneda[e.monedaId]!;
    expect(r.ingresos, 500);
    expect(r.gastos, 100);
    expect(r.gananciaNeta, 400);
  });

  test('ignora movimientos eliminados', () async {
    final id = await e.movimientos.crear(e.gasto(100));
    await e.movimientos.eliminar(id);
    expect(await montos(FiltroMovimientos.vacio), isEmpty);
    expect((await totales(FiltroMovimientos.vacio)).cantidad, 0);
  });
}
