import 'enums.dart';
import 'saldos.dart';

enum TipoPeriodo { mes, anio, rango }

/// Intervalo de fechas [desde, hasta) en hora local.
class Periodo {
  const Periodo._(this.tipo, this.desde, this.hasta);

  /// El mes calendario que contiene [fecha].
  factory Periodo.mes(DateTime fecha) => Periodo._(
        TipoPeriodo.mes,
        DateTime(fecha.year, fecha.month),
        DateTime(fecha.year, fecha.month + 1),
      );

  factory Periodo.anio(int anio) =>
      Periodo._(TipoPeriodo.anio, DateTime(anio), DateTime(anio + 1));

  /// Días completos de [primerDia] a [ultimoDia], ambos incluidos.
  factory Periodo.rango(DateTime primerDia, DateTime ultimoDia) => Periodo._(
        TipoPeriodo.rango,
        DateTime(primerDia.year, primerDia.month, primerDia.day),
        DateTime(ultimoDia.year, ultimoDia.month, ultimoDia.day + 1),
      );

  final TipoPeriodo tipo;
  final DateTime desde;
  final DateTime hasta;

  /// Último día incluido.
  DateTime get ultimoDia => DateTime(hasta.year, hasta.month, hasta.day - 1);

  /// Meses y años se pueden recorrer con flechas; un rango libre no.
  bool get navegable => tipo != TipoPeriodo.rango;

  Periodo anterior() => switch (tipo) {
        TipoPeriodo.mes => Periodo.mes(DateTime(desde.year, desde.month - 1)),
        TipoPeriodo.anio => Periodo.anio(desde.year - 1),
        TipoPeriodo.rango => this,
      };

  Periodo siguiente() => switch (tipo) {
        TipoPeriodo.mes => Periodo.mes(hasta),
        TipoPeriodo.anio => Periodo.anio(desde.year + 1),
        TipoPeriodo.rango => this,
      };

  @override
  bool operator ==(Object other) =>
      other is Periodo &&
      other.tipo == tipo &&
      other.desde == desde &&
      other.hasta == hasta;

  @override
  int get hashCode => Object.hash(tipo, desde, hasta);
}

/// Filtros del historial (RF-07). Vacío = todos los movimientos.
class FiltroMovimientos {
  const FiltroMovimientos({
    this.periodo,
    this.tipos = const {},
    this.cuentaId,
    this.categoriaId,
    this.monedaId,
    this.texto = '',
  });

  static const vacio = FiltroMovimientos();

  /// `null` = cualquier fecha.
  final Periodo? periodo;

  /// Vacío = todos los tipos.
  final Set<TipoMovimiento> tipos;

  /// Movimientos que salen de esta cuenta o llegan a ella.
  final String? cuentaId;

  /// Incluye sus subcategorías y las partes de movimientos divididos.
  final String? categoriaId;

  /// Movimientos de cuentas en esta moneda.
  final String? monedaId;

  /// Busca en la nota y en el nombre de la categoría.
  final String texto;

  String get textoLimpio => texto.trim();

  /// Filtros elegidos en la hoja de filtros (sin contar la búsqueda).
  int get cantidad =>
      (periodo != null ? 1 : 0) +
      (tipos.isNotEmpty ? 1 : 0) +
      (cuentaId != null ? 1 : 0) +
      (categoriaId != null ? 1 : 0) +
      (monedaId != null ? 1 : 0);

  bool get activo => cantidad > 0 || textoLimpio.isNotEmpty;

  /// Para quitar un valor se pasa una función que devuelve `null`,
  /// p. ej. `copyWith(cuentaId: () => null)`.
  FiltroMovimientos copyWith({
    Periodo? Function()? periodo,
    Set<TipoMovimiento>? tipos,
    String? Function()? cuentaId,
    String? Function()? categoriaId,
    String? Function()? monedaId,
    String? texto,
  }) =>
      FiltroMovimientos(
        periodo: periodo != null ? periodo() : this.periodo,
        tipos: tipos ?? this.tipos,
        cuentaId: cuentaId != null ? cuentaId() : this.cuentaId,
        categoriaId: categoriaId != null ? categoriaId() : this.categoriaId,
        monedaId: monedaId != null ? monedaId() : this.monedaId,
        texto: texto ?? this.texto,
      );

  @override
  bool operator ==(Object other) =>
      other is FiltroMovimientos &&
      other.periodo == periodo &&
      other.tipos.length == tipos.length &&
      other.tipos.containsAll(tipos) &&
      other.cuentaId == cuentaId &&
      other.categoriaId == categoriaId &&
      other.monedaId == monedaId &&
      other.texto == texto;

  @override
  int get hashCode => Object.hash(
        periodo,
        Object.hashAllUnordered(tipos),
        cuentaId,
        categoriaId,
        monedaId,
        texto,
      );
}

/// Totales de los movimientos que cumplen un filtro. Ingresos y gastos van
/// por moneda (id → totales): montos de monedas distintas no se suman.
class TotalesFiltro {
  const TotalesFiltro({required this.cantidad, required this.porMoneda});

  static const vacio = TotalesFiltro(cantidad: 0, porMoneda: {});

  final int cantidad;
  final Map<String, ResumenPeriodo> porMoneda;
}
