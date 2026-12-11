import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/data/repositories/movimientos_repository.dart';
import 'package:mi_balance/domain/enums.dart';
import 'package:mi_balance/domain/filtro_movimientos.dart';
import 'package:mi_balance/domain/reportes.dart';

import 'helpers.dart';

void main() {
  late Escenario e;

  setUp(() async => e = await Escenario.crear());
  tearDown(() => e.db.close());

  final dic = Periodo.mes(DateTime(2026, 12));

  test('por categoría: subcategorías a su principal, partes, de mayor a menor',
      () async {
    final taxi = await e.categorias.crear(
      libroId: e.libroId,
      tipo: TipoCategoria.gasto,
      nombre: 'Taxi',
      padreId: e.transporte,
    );
    await e.movimientos
        .crear(e.gasto(100, categoria: taxi, fecha: DateTime(2026, 12, 3)));
    await e.movimientos.crear(
      e.gasto(
        1000,
        fecha: DateTime(2026, 12, 4),
        partes: [
          DatosParte(categoriaId: e.comida, monto: 600),
          DatosParte(categoriaId: e.transporte, monto: 400),
        ],
      ),
    );
    await e.movimientos.crear(e.gasto(5000, fecha: DateTime(2026, 11, 4)));
    await e.movimientos.crear(e.ingreso(9000, fecha: DateTime(2026, 12, 4)));
    final borrado =
        await e.movimientos.crear(e.gasto(7000, fecha: DateTime(2026, 12, 5)));
    await e.movimientos.eliminar(borrado);

    final gastos = await e.movimientos
        .observarPorCategoria(
          e.libroId,
          tipo: TipoMovimiento.gasto,
          periodo: dic,
        )
        .first;
    expect(
      [for (final g in gastos) (g.categoriaId, g.total)],
      [(e.comida, 600), (e.transporte, 500)],
    );

    final ingresos = await e.movimientos
        .observarPorCategoria(
          e.libroId,
          tipo: TipoMovimiento.ingreso,
          periodo: dic,
        )
        .first;
    expect([for (final i in ingresos) i.total], [9000]);
  });

  test('por mes: ingresos y gastos de cada mes', () async {
    await e.movimientos.crear(e.gasto(100, fecha: DateTime(2026, 12, 3)));
    await e.movimientos.crear(e.gasto(200, fecha: DateTime(2026, 11, 3)));
    await e.movimientos.crear(e.ingreso(900, fecha: DateTime(2026, 11, 8)));
    await e.movimientos.crear(e.transferencia(50, de: e.banco, a: e.efectivo));

    final meses = mesesDelGrafico(dic);
    final totales = await e.movimientos.observarPorMes(e.libroId, meses).first;
    expect(totales, hasLength(6));
    expect((totales[5].ingresos, totales[5].gastos), (0, 100));
    expect((totales[4].ingresos, totales[4].gastos), (900, 200));
  });
}
