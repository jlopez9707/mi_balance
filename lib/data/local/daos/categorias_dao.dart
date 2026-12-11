import 'package:drift/drift.dart';

import '../../../domain/enums.dart';
import '../app_database.dart';

part 'categorias_dao.g.dart';

@DriftAccessor(tables: [Categorias, Movimientos, MovimientoPartes])
class CategoriasDao extends DatabaseAccessor<AppDatabase>
    with _$CategoriasDaoMixin {
  CategoriasDao(super.attachedDatabase);

  Stream<List<Categoria>> observarDelLibro(
    String libroId, {
    TipoCategoria? tipo,
    bool incluirArchivadas = false,
  }) =>
      (select(categorias)
            ..where(
              (c) =>
                  c.libroId.equals(libroId) &
                  c.eliminadoEn.isNull() &
                  (tipo == null
                      ? const Constant(true)
                      : c.tipo.equalsValue(tipo)) &
                  (incluirArchivadas
                      ? const Constant(true)
                      : c.archivada.equals(false)),
            )
            ..orderBy([
              (c) => OrderingTerm(expression: c.orden),
              (c) => OrderingTerm(expression: c.nombre),
            ]))
          .watch();

  Future<Categoria?> porId(String id) => (select(categorias)
        ..where((c) => c.id.equals(id) & c.eliminadoEn.isNull()))
      .getSingleOrNull();

  Future<void> insertar(CategoriasCompanion categoria) =>
      into(categorias).insert(categoria);

  Future<void> actualizar(String id, CategoriasCompanion cambios) =>
      (update(categorias)..where((c) => c.id.equals(id))).write(cambios);

  Future<void> actualizarHijas(String padreId, CategoriasCompanion cambios) =>
      (update(categorias)
            ..where((c) => c.padreId.equals(padreId) & c.eliminadoEn.isNull()))
          .write(cambios);

  /// Mayor `orden` de las categorías vigentes del libro y tipo (−1 si no hay).
  Future<int> maxOrden(String libroId, TipoCategoria tipo) async {
    final maximo = categorias.orden.max();
    final q = selectOnly(categorias)
      ..addColumns([maximo])
      ..where(
        categorias.libroId.equals(libroId) &
            categorias.tipo.equalsValue(tipo) &
            categorias.eliminadoEn.isNull(),
      );
    return (await q.map((f) => f.read(maximo)).getSingle()) ?? -1;
  }

  /// ¿La usa algún movimiento o parte vigente, o tiene subcategorías vigentes?
  Future<bool> estaEnUso(String categoriaId) async {
    final enMovimientos = selectOnly(movimientos)
      ..addColumns([movimientos.id])
      ..where(
        movimientos.eliminadoEn.isNull() &
            movimientos.categoriaId.equals(categoriaId),
      )
      ..limit(1);
    if (await enMovimientos.getSingleOrNull() != null) return true;

    final enPartes = selectOnly(movimientoPartes)
      ..addColumns([movimientoPartes.id])
      ..where(
        movimientoPartes.eliminadoEn.isNull() &
            movimientoPartes.categoriaId.equals(categoriaId),
      )
      ..limit(1);
    if (await enPartes.getSingleOrNull() != null) return true;

    final hijas = selectOnly(categorias)
      ..addColumns([categorias.id])
      ..where(
        categorias.eliminadoEn.isNull() &
            categorias.padreId.equals(categoriaId),
      )
      ..limit(1);
    return await hijas.getSingleOrNull() != null;
  }
}
