import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/domain/enums.dart';
import 'package:mi_balance/domain/filtro_movimientos.dart';
import 'package:mi_balance/domain/reportes.dart';

void main() {
  group('mesesDelGrafico', () {
    test('mes: los 6 que terminan en él, cruzando el año', () {
      final meses = mesesDelGrafico(Periodo.mes(DateTime(2026, 3)));
      expect(meses.first, Periodo.mes(DateTime(2025, 10)));
      expect(meses.last, Periodo.mes(DateTime(2026, 3)));
      expect(meses, hasLength(6));
    });

    test('año: sus 12 meses', () {
      final meses = mesesDelGrafico(Periodo.anio(2026));
      expect(meses, hasLength(12));
      expect(meses.first, Periodo.mes(DateTime(2026)));
      expect(meses.last, Periodo.mes(DateTime(2026, 12)));
    });

    test('rango: los meses que toca', () {
      final meses = mesesDelGrafico(
        Periodo.rango(DateTime(2026, 11, 20), DateTime(2027, 1, 5)),
      );
      expect(meses, [
        Periodo.mes(DateTime(2026, 11)),
        Periodo.mes(DateTime(2026, 12)),
        Periodo.mes(DateTime(2027)),
      ]);
    });
  });

  test('agruparPorMes: suma por mes y tipo; ignora lo de fuera', () {
    final meses = mesesDelGrafico(Periodo.mes(DateTime(2026, 12)));
    MontoFechado m(DateTime f, TipoMovimiento t, int monto) =>
        MontoFechado(fecha: f, tipo: t, monto: monto);
    final montos = [
      m(DateTime(2026, 12), TipoMovimiento.ingreso, 1000),
      m(DateTime(2026, 12, 31, 23), TipoMovimiento.gasto, 300),
      m(DateTime(2026, 12, 5), TipoMovimiento.gasto, 200),
      m(DateTime(2026, 11, 30), TipoMovimiento.gasto, 50),
      m(DateTime(2026, 12, 5), TipoMovimiento.transferencia, 999),
      m(DateTime(2027), TipoMovimiento.gasto, 999),
      m(DateTime(2026, 6, 30), TipoMovimiento.gasto, 999),
    ];
    final totales = agruparPorMes(montos, meses);

    expect(totales.last.ingresos, 1000);
    expect(totales.last.gastos, 500);
    expect(totales.last.neto, 500);
    expect(totales[4].gastos, 50);
    expect(totales.first.mes, Periodo.mes(DateTime(2026, 7)));
    expect(totales.first.gastos, 0);
  });

  test('porcentajeEnDecimas redondea con enteros', () {
    expect(porcentajeEnDecimas(1, 3), 333);
    expect(porcentajeEnDecimas(2, 3), 667);
    expect(porcentajeEnDecimas(1, 8), 125);
    expect(porcentajeEnDecimas(5, 5), 1000);
    expect(porcentajeEnDecimas(0, 0), 0);
  });
}
