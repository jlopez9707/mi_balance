import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/domain/enums.dart';
import 'package:mi_balance/domain/saldos.dart';

void main() {
  const efectivo = 'efectivo';
  const banco = 'banco';

  group('calcularSaldos', () {
    test('sin movimientos el saldo es el inicial', () {
      final s = calcularSaldos(
        saldosIniciales: {efectivo: 1000, banco: 0},
        movimientos: const [],
      );
      expect(s, {efectivo: 1000, banco: 0});
    });

    test('ingresos suman, gastos restan, ajustes con signo', () {
      final s = calcularSaldos(
        saldosIniciales: {efectivo: 1000},
        movimientos: const [
          MontoMovimiento(
            tipo: TipoMovimiento.ingreso,
            cuentaId: efectivo,
            monto: 5000,
          ),
          MontoMovimiento(
            tipo: TipoMovimiento.gasto,
            cuentaId: efectivo,
            monto: 1250,
          ),
          MontoMovimiento(
            tipo: TipoMovimiento.ajuste,
            cuentaId: efectivo,
            monto: -50,
          ),
        ],
      );
      expect(s[efectivo], 1000 + 5000 - 1250 - 50);
    });

    test('la transferencia mueve dinero sin cambiar el total', () {
      final s = calcularSaldos(
        saldosIniciales: {efectivo: 10000, banco: 2000},
        movimientos: const [
          MontoMovimiento(
            tipo: TipoMovimiento.transferencia,
            cuentaId: efectivo,
            cuentaDestinoId: banco,
            monto: 3000,
          ),
        ],
      );
      expect(s, {efectivo: 7000, banco: 5000});
      expect(s.values.reduce((a, b) => a + b), 12000);
    });

    test('ignora cuentas que no están en saldosIniciales', () {
      final s = calcularSaldos(
        saldosIniciales: {efectivo: 0},
        movimientos: const [
          MontoMovimiento(
            tipo: TipoMovimiento.transferencia,
            cuentaId: 'otra',
            cuentaDestinoId: efectivo,
            monto: 700,
          ),
        ],
      );
      expect(s, {efectivo: 700});
    });
  });

  group('calcularResumen', () {
    test(
        'ganancia neta = ingresos − gastos; transferencias y ajustes no cuentan',
        () {
      final r = calcularResumen(const [
        MontoMovimiento(
          tipo: TipoMovimiento.ingreso,
          cuentaId: efectivo,
          monto: 10000,
        ),
        MontoMovimiento(
          tipo: TipoMovimiento.gasto,
          cuentaId: efectivo,
          monto: 3500,
        ),
        MontoMovimiento(
          tipo: TipoMovimiento.transferencia,
          cuentaId: efectivo,
          cuentaDestinoId: banco,
          monto: 2000,
        ),
        MontoMovimiento(
          tipo: TipoMovimiento.ajuste,
          cuentaId: efectivo,
          monto: 999,
        ),
      ]);
      expect(r.ingresos, 10000);
      expect(r.gastos, 3500);
      expect(r.gananciaNeta, 6500);
    });

    test('la ganancia puede ser negativa', () {
      final r = calcularResumen(const [
        MontoMovimiento(
          tipo: TipoMovimiento.gasto,
          cuentaId: efectivo,
          monto: 800,
        ),
      ]);
      expect(r.gananciaNeta, -800);
    });
  });
}
