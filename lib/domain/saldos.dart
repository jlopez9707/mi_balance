import 'enums.dart';

/// Datos mínimos de un movimiento —o de la suma de varios movimientos con el
/// mismo tipo, cuenta y cuenta destino— necesarios para calcular saldos.
class MontoMovimiento {
  const MontoMovimiento({
    required this.tipo,
    required this.cuentaId,
    required this.monto,
    this.cuentaDestinoId,
  });

  final TipoMovimiento tipo;
  final String cuentaId;
  final String? cuentaDestinoId;
  final int monto;
}

/// Calcula el saldo de cada cuenta (regla 1: el saldo no se guarda, se calcula):
/// saldo_inicial + ingresos − gastos − transferencias salientes
/// + transferencias entrantes ± ajustes.
///
/// Solo se calculan las cuentas presentes en [saldosIniciales].
Map<String, int> calcularSaldos({
  required Map<String, int> saldosIniciales,
  required Iterable<MontoMovimiento> movimientos,
}) {
  final saldos = Map<String, int>.of(saldosIniciales);

  void sumar(String? cuentaId, int monto) {
    if (cuentaId != null && saldos.containsKey(cuentaId)) {
      saldos[cuentaId] = saldos[cuentaId]! + monto;
    }
  }

  for (final m in movimientos) {
    switch (m.tipo) {
      case TipoMovimiento.ingreso || TipoMovimiento.ajuste:
        sumar(m.cuentaId, m.monto);
      case TipoMovimiento.gasto:
        sumar(m.cuentaId, -m.monto);
      case TipoMovimiento.transferencia:
        sumar(m.cuentaId, -m.monto);
        sumar(m.cuentaDestinoId, m.monto);
    }
  }
  return saldos;
}

/// Totales de un período (regla 3).
class ResumenPeriodo {
  const ResumenPeriodo({required this.ingresos, required this.gastos});

  static const vacio = ResumenPeriodo(ingresos: 0, gastos: 0);

  final int ingresos;
  final int gastos;

  /// Ganancia neta = ingresos − gastos. Transferencias y ajustes no cuentan.
  int get gananciaNeta => ingresos - gastos;
}

ResumenPeriodo calcularResumen(Iterable<MontoMovimiento> movimientos) {
  var ingresos = 0;
  var gastos = 0;
  for (final m in movimientos) {
    switch (m.tipo) {
      case TipoMovimiento.ingreso:
        ingresos += m.monto;
      case TipoMovimiento.gasto:
        gastos += m.monto;
      case TipoMovimiento.transferencia || TipoMovimiento.ajuste:
        break;
    }
  }
  return ResumenPeriodo(ingresos: ingresos, gastos: gastos);
}
