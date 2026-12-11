/// Tipos del dominio. Se guardan en SQLite por su `name` (texto),
/// así que **no renombrar** valores existentes sin una migración.
library;

enum TipoLibro { personal, negocio }

enum PosicionSimbolo { antes, despues }

enum TipoCuenta { efectivo, banco, billeteraDigital, tarjeta, cripto, otro }

enum TipoCategoria { ingreso, gasto }

enum TipoMovimiento {
  ingreso,
  gasto,
  transferencia,

  /// Corrección manual del saldo de una cuenta. Es el único tipo cuyo monto
  /// lleva signo (positivo suma, negativo resta). No cuenta como ingreso ni
  /// gasto en la ganancia neta.
  ajuste,
}
