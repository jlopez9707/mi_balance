// Las restricciones `check(columna...)` de Drift parecen getters recursivos.
// ignore_for_file: recursive_getters

import 'package:drift/drift.dart';

import '../../domain/enums.dart';

/// Convenciones comunes a todas las tablas: id UUID v7, marcas de tiempo en ms
/// UTC y borrado lógico (`eliminado_en`). Filtrar siempre `eliminado_en IS NULL`.
mixin ColumnasComunes on Table {
  TextColumn get id => text()();
  IntColumn get creadoEn => integer()();
  IntColumn get actualizadoEn => integer()();
  IntColumn get eliminadoEn => integer().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Un solo registro en el MVP.
@DataClassName('Moneda')
class Monedas extends Table with ColumnasComunes {
  TextColumn get codigo => text().withLength(min: 1, max: 10)();
  TextColumn get nombre => text()();
  TextColumn get simbolo => text()();
  IntColumn get decimales => integer()
      .withDefault(const Constant(2))
      .check(decimales.isBetweenValues(0, 8))();
  TextColumn get posicionSimbolo => textEnum<PosicionSimbolo>()
      .withDefault(Constant(PosicionSimbolo.antes.name))();
  TextColumn get separadorMiles => text().withDefault(const Constant('.'))();
  TextColumn get separadorDecimal => text().withDefault(const Constant(','))();
}

@DataClassName('Libro')
class Libros extends Table with ColumnasComunes {
  TextColumn get nombre => text()();
  TextColumn get tipo => textEnum<TipoLibro>()();
  TextColumn get monedaPrincipalId => text().references(Monedas, #id)();
  TextColumn get icono => text().nullable()();
  IntColumn get color => integer().nullable()();
  IntColumn get orden => integer().withDefault(const Constant(0))();
  BoolColumn get archivado => boolean().withDefault(const Constant(false))();
}

@DataClassName('Cuenta')
@TableIndex(name: 'idx_cuentas_libro', columns: {#libroId})
class Cuentas extends Table with ColumnasComunes {
  TextColumn get libroId => text().references(Libros, #id)();
  TextColumn get monedaId => text().references(Monedas, #id)();
  TextColumn get nombre => text()();
  TextColumn get tipo => textEnum<TipoCuenta>()();
  IntColumn get saldoInicial => integer().withDefault(const Constant(0))();
  BoolColumn get incluirEnTotal =>
      boolean().withDefault(const Constant(true))();
  TextColumn get icono => text().nullable()();
  IntColumn get color => integer().nullable()();
  IntColumn get orden => integer().withDefault(const Constant(0))();
  BoolColumn get archivada => boolean().withDefault(const Constant(false))();
}

@DataClassName('Categoria')
@TableIndex(name: 'idx_categorias_libro', columns: {#libroId})
class Categorias extends Table with ColumnasComunes {
  TextColumn get libroId => text().references(Libros, #id)();
  TextColumn get padreId => text().nullable().references(Categorias, #id)();
  TextColumn get tipo => textEnum<TipoCategoria>()();
  TextColumn get nombre => text()();
  TextColumn get icono => text().nullable()();
  IntColumn get color => integer().nullable()();
  IntColumn get orden => integer().withDefault(const Constant(0))();
  BoolColumn get archivada => boolean().withDefault(const Constant(false))();
}

@DataClassName('Movimiento')
@TableIndex(name: 'idx_movimientos_libro_fecha', columns: {#libroId, #fecha})
@TableIndex(name: 'idx_movimientos_cuenta', columns: {#cuentaId})
@TableIndex(name: 'idx_movimientos_cuenta_destino', columns: {#cuentaDestinoId})
@TableIndex(name: 'idx_movimientos_categoria', columns: {#categoriaId})
class Movimientos extends Table with ColumnasComunes {
  TextColumn get libroId => text().references(Libros, #id)();
  TextColumn get tipo => textEnum<TipoMovimiento>()();

  /// Instante del movimiento en ms UTC.
  IntColumn get fecha => integer()();
  @ReferenceName('movimientosOrigen')
  TextColumn get cuentaId => text().references(Cuentas, #id)();

  /// Unidad mínima. Positivo siempre, salvo en ajustes (con signo, ≠ 0).
  IntColumn get monto => integer()();
  TextColumn get categoriaId => text().nullable().references(Categorias, #id)();
  @ReferenceName('movimientosDestino')
  TextColumn get cuentaDestinoId =>
      text().nullable().references(Cuentas, #id)();
  BoolColumn get dividido => boolean().withDefault(const Constant(false))();
  TextColumn get nota => text().nullable()();

  @override
  List<String> get customConstraints => [
        "CHECK (monto > 0 OR (tipo = 'ajuste' AND monto <> 0))",
        'CHECK (cuenta_destino_id IS NULL OR cuenta_destino_id <> cuenta_id)',
      ];
}

@DataClassName('MovimientoParte')
@TableIndex(name: 'idx_partes_movimiento', columns: {#movimientoId})
@TableIndex(name: 'idx_partes_categoria', columns: {#categoriaId})
class MovimientoPartes extends Table with ColumnasComunes {
  TextColumn get movimientoId => text().references(Movimientos, #id)();
  TextColumn get categoriaId => text().references(Categorias, #id)();
  IntColumn get monto => integer().check(monto.isBiggerThanValue(0))();
  TextColumn get nota => text().nullable()();
}

/// Ajustes clave → valor (tema, tamaño de fuente, modo de almacenamiento...).
@DataClassName('Ajuste')
class Ajustes extends Table with ColumnasComunes {
  TextColumn get clave => text().unique()();
  TextColumn get valor => text()();
}
