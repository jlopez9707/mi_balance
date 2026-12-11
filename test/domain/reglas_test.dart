import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/domain/enums.dart';
import 'package:mi_balance/domain/reglas.dart';

Matcher incumple(MotivoInvalido motivo) => throwsA(
      isA<ReglaIncumplida>().having((e) => e.motivo, 'motivo', motivo),
    );

void main() {
  group('validarMovimiento', () {
    test('gasto válido', () {
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.gasto,
          monto: 100,
          cuentaId: 'c',
          categoriaId: 'cat',
        ),
        returnsNormally,
      );
    });

    test('monto máximo: se acepta el límite, no uno más (ni en ajustes)', () {
      void gasto(int monto) => validarMovimiento(
            tipo: TipoMovimiento.gasto,
            monto: monto,
            cuentaId: 'c',
            categoriaId: 'cat',
          );
      expect(() => gasto(montoMaximo), returnsNormally);
      expect(
        () => gasto(montoMaximo + 1),
        incumple(MotivoInvalido.montoDemasiadoGrande),
      );
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.ajuste,
          monto: -montoMaximo - 1,
          cuentaId: 'c',
        ),
        incumple(MotivoInvalido.montoDemasiadoGrande),
      );
    });

    test('monto debe ser positivo', () {
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.gasto,
          monto: 0,
          cuentaId: 'c',
          categoriaId: 'cat',
        ),
        incumple(MotivoInvalido.montoNoPositivo),
      );
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.ingreso,
          monto: -5,
          cuentaId: 'c',
          categoriaId: 'cat',
        ),
        incumple(MotivoInvalido.montoNoPositivo),
      );
    });

    test('ingreso/gasto sin dividir requiere categoría', () {
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.ingreso,
          monto: 100,
          cuentaId: 'c',
        ),
        incumple(MotivoInvalido.faltaCategoria),
      );
    });

    test('transferencia requiere destino distinto y sin categoría', () {
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.transferencia,
          monto: 100,
          cuentaId: 'c',
        ),
        incumple(MotivoInvalido.faltaCuentaDestino),
      );
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.transferencia,
          monto: 100,
          cuentaId: 'c',
          cuentaDestinoId: 'c',
        ),
        incumple(MotivoInvalido.mismaCuenta),
      );
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.transferencia,
          monto: 100,
          cuentaId: 'c',
          cuentaDestinoId: 'd',
          categoriaId: 'cat',
        ),
        incumple(MotivoInvalido.categoriaNoPermitida),
      );
    });

    test('ajuste admite signo pero no cero', () {
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.ajuste,
          monto: -300,
          cuentaId: 'c',
        ),
        returnsNormally,
      );
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.ajuste,
          monto: 0,
          cuentaId: 'c',
        ),
        incumple(MotivoInvalido.ajusteEnCero),
      );
    });
  });

  group('movimiento dividido', () {
    test('las partes deben sumar el total', () {
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.gasto,
          monto: 1000,
          cuentaId: 'c',
          montosPartes: [600, 400],
        ),
        returnsNormally,
      );
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.gasto,
          monto: 1000,
          cuentaId: 'c',
          montosPartes: [600, 399],
        ),
        incumple(MotivoInvalido.partesNoSuman),
      );
    });

    test('dividido no lleva categoría propia', () {
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.gasto,
          monto: 1000,
          cuentaId: 'c',
          categoriaId: 'cat',
          montosPartes: [500, 500],
        ),
        incumple(MotivoInvalido.categoriaNoPermitida),
      );
    });

    test('al menos 2 partes, todas positivas', () {
      expect(
        () => validarPartes(1000, [1000]),
        incumple(MotivoInvalido.divisionConUnaParte),
      );
      expect(
        () => validarPartes(1000, [1100, -100]),
        incumple(MotivoInvalido.parteNoPositiva),
      );
    });

    test('transferencias y ajustes no se dividen', () {
      expect(
        () => validarMovimiento(
          tipo: TipoMovimiento.transferencia,
          monto: 1000,
          cuentaId: 'c',
          cuentaDestinoId: 'd',
          montosPartes: [500, 500],
        ),
        incumple(MotivoInvalido.divisionNoPermitida),
      );
    });
  });
}
