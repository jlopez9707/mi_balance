import 'enums.dart';

enum MotivoInvalido {
  montoNoPositivo,
  ajusteEnCero,
  faltaCategoria,
  categoriaNoPermitida,
  categoriaDeOtroTipo,
  faltaCuentaDestino,
  cuentaDestinoNoPermitida,
  mismaCuenta,
  divisionNoPermitida,
  divisionConUnaParte,
  parteNoPositiva,
  partesNoSuman,
  referenciaNoEncontrada,
  otroLibro,
  subcategoriaDeSubcategoria,
  montoDemasiadoGrande,

  /// Transferencia entre cuentas de monedas distintas (aún sin tasas).
  transferenciaOtraMoneda,

  /// Cambiar la moneda de una cuenta con transferencias: quedarían entre
  /// cuentas de monedas distintas.
  monedaConTransferencias,

  /// Al cambiar a una moneda con menos decimales, algún monto quedaría en 0.
  montoMenorQueUnidad,

  /// Eliminar una moneda que usan cuentas o que es la principal.
  monedaEnUso,
}

/// Monto máximo de un movimiento, parte o saldo inicial, en unidad mínima
/// (999.999.999.999,99 con 2 decimales). Así ni millones de movimientos
/// sumados desbordan los enteros de 64 bits de SQLite.
const montoMaximo = 99999999999999;

/// Lanza [MotivoInvalido.montoDemasiadoGrande] si |[monto]| > [montoMaximo].
void validarTamanoMonto(int monto) {
  if (monto.abs() > montoMaximo) {
    throw const ReglaIncumplida(MotivoInvalido.montoDemasiadoGrande);
  }
}

/// Se lanza cuando una operación incumple una regla de negocio.
class ReglaIncumplida implements Exception {
  const ReglaIncumplida(this.motivo);

  final MotivoInvalido motivo;

  @override
  String toString() => 'ReglaIncumplida(${motivo.name})';
}

/// Valida la forma de un movimiento antes de guardarlo.
/// [montosPartes] vacío = movimiento no dividido.
void validarMovimiento({
  required TipoMovimiento tipo,
  required int monto,
  required String cuentaId,
  String? categoriaId,
  String? cuentaDestinoId,
  List<int> montosPartes = const [],
}) {
  final dividido = montosPartes.isNotEmpty;
  validarTamanoMonto(monto);
  montosPartes.forEach(validarTamanoMonto);

  // Regla 2: monto siempre positivo (salvo ajustes, que llevan signo).
  if (tipo == TipoMovimiento.ajuste) {
    if (monto == 0) throw const ReglaIncumplida(MotivoInvalido.ajusteEnCero);
  } else if (monto <= 0) {
    throw const ReglaIncumplida(MotivoInvalido.montoNoPositivo);
  }

  switch (tipo) {
    case TipoMovimiento.ingreso || TipoMovimiento.gasto:
      if (cuentaDestinoId != null) {
        throw const ReglaIncumplida(MotivoInvalido.cuentaDestinoNoPermitida);
      }
      if (dividido) {
        // Regla 5: movimiento dividido → categoria_id nulo.
        if (categoriaId != null) {
          throw const ReglaIncumplida(MotivoInvalido.categoriaNoPermitida);
        }
        validarPartes(monto, montosPartes);
      } else if (categoriaId == null) {
        throw const ReglaIncumplida(MotivoInvalido.faltaCategoria);
      }
    case TipoMovimiento.transferencia:
      if (dividido) {
        throw const ReglaIncumplida(MotivoInvalido.divisionNoPermitida);
      }
      if (categoriaId != null) {
        throw const ReglaIncumplida(MotivoInvalido.categoriaNoPermitida);
      }
      if (cuentaDestinoId == null) {
        throw const ReglaIncumplida(MotivoInvalido.faltaCuentaDestino);
      }
      if (cuentaDestinoId == cuentaId) {
        throw const ReglaIncumplida(MotivoInvalido.mismaCuenta);
      }
    case TipoMovimiento.ajuste:
      if (dividido) {
        throw const ReglaIncumplida(MotivoInvalido.divisionNoPermitida);
      }
      if (categoriaId != null) {
        throw const ReglaIncumplida(MotivoInvalido.categoriaNoPermitida);
      }
      if (cuentaDestinoId != null) {
        throw const ReglaIncumplida(MotivoInvalido.cuentaDestinoNoPermitida);
      }
  }
}

/// Las partes de un movimiento dividido: al menos 2, todas positivas,
/// y su suma debe igualar el monto total.
void validarPartes(int total, List<int> partes) {
  if (partes.length < 2) {
    throw const ReglaIncumplida(MotivoInvalido.divisionConUnaParte);
  }
  if (partes.any((p) => p <= 0)) {
    throw const ReglaIncumplida(MotivoInvalido.parteNoPositiva);
  }
  if (partes.fold<int>(0, (a, b) => a + b) != total) {
    throw const ReglaIncumplida(MotivoInvalido.partesNoSuman);
  }
}

/// Categoría de movimiento que corresponde a un tipo de movimiento.
TipoCategoria? tipoCategoriaPara(TipoMovimiento tipo) => switch (tipo) {
      TipoMovimiento.ingreso => TipoCategoria.ingreso,
      TipoMovimiento.gasto => TipoCategoria.gasto,
      _ => null,
    };
