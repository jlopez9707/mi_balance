import 'package:drift/drift.dart' hide isNull, isNotNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/core/utils/ids.dart';
import 'package:mi_balance/data/local/app_database.dart';
import 'package:mi_balance/domain/enums.dart';
import 'package:mi_balance/domain/filtro_movimientos.dart';
import 'package:mi_balance/domain/reportes.dart';

import 'helpers.dart';

/// Con 10.000 movimientos (unos 5 años de uso intenso) las consultas de la
/// app deben seguir siendo instantáneas. Los límites son holgados para no
/// fallar en máquinas lentas; los tiempos reales se imprimen.
void main() {
  late Escenario e;
  const cantidad = 10000;

  setUpAll(() async {
    e = await Escenario.crear();
    final inicio = DateTime(2022);
    await e.db.batch((b) {
      for (var i = 0; i < cantidad; i++) {
        final esIngreso = i % 10 == 0;
        b.insert(
          e.db.movimientos,
          MovimientosCompanion.insert(
            id: nuevoId(),
            creadoEn: 0,
            actualizadoEn: 0,
            libroId: e.libroId,
            tipo: esIngreso ? TipoMovimiento.ingreso : TipoMovimiento.gasto,
            fecha: inicio.add(Duration(hours: i * 4)).millisecondsSinceEpoch,
            cuentaId: i.isEven ? e.efectivo : e.banco,
            monto: 100 + i % 5000,
            categoriaId: Value(
              esIngreso ? e.sueldo : (i % 3 == 0 ? e.transporte : e.comida),
            ),
            nota: Value(i % 7 == 0 ? 'Pasaje número $i' : null),
          ),
        );
      }
    });
  });
  tearDownAll(() => e.db.close());

  Future<T> medir<T>(String que, Future<T> Function() consulta) async {
    await consulta(); // calienta la caché de SQLite
    final reloj = Stopwatch()..start();
    final resultado = await consulta();
    reloj.stop();
    // ignore: avoid_print
    print('$que: ${reloj.elapsedMilliseconds} ms');
    expect(reloj.elapsedMilliseconds, lessThan(500), reason: que);
    return resultado;
  }

  test('saldos de todas las cuentas', () async {
    final s = await medir('saldos', () => e.cuentas.saldos(e.libroId));
    expect(s.cuentas, hasLength(2));
  });

  test('primera página del historial, con y sin filtros', () async {
    final pagina = await medir(
      'historial (31)',
      () => e.movimientos
          .observarFiltrados(e.libroId, FiltroMovimientos.vacio, limite: 31)
          .first,
    );
    expect(pagina, hasLength(31));
    await medir(
      'historial filtrado (mes + cuenta + categoría)',
      () => e.movimientos
          .observarFiltrados(
            e.libroId,
            FiltroMovimientos(
              periodo: Periodo.mes(DateTime(2024, 6)),
              cuentaId: e.efectivo,
              categoriaId: e.comida,
            ),
            limite: 31,
          )
          .first,
    );
    await medir(
      'búsqueda de texto',
      () => e.movimientos
          .observarFiltrados(
            e.libroId,
            const FiltroMovimientos(texto: 'pasaje'),
            limite: 31,
          )
          .first,
    );
  });

  test('totales y resumen del mes', () async {
    final t = await medir(
      'totales (todo)',
      () => e.movimientos
          .observarTotales(e.libroId, FiltroMovimientos.vacio)
          .first,
    );
    expect(t.cantidad, cantidad);
    final mes = Periodo.mes(DateTime(2024, 6));
    await medir(
      'resumen del mes',
      () =>
          e.movimientos.resumen(e.libroId, desde: mes.desde, hasta: mes.hasta),
    );
  });

  test('reportes del año', () async {
    final anio = Periodo.anio(2024);
    await medir(
      'por categoría (año)',
      () => e.movimientos
          .observarPorCategoria(
            e.libroId,
            tipo: TipoMovimiento.gasto,
            periodo: anio,
          )
          .first,
    );
    await medir(
      'por mes (12 meses)',
      () =>
          e.movimientos.observarPorMes(e.libroId, mesesDelGrafico(anio)).first,
    );
  });
}
