import 'package:drift/drift.dart';

import '../app_database.dart';

part 'libros_dao.g.dart';

@DriftAccessor(tables: [Libros, Monedas])
class LibrosDao extends DatabaseAccessor<AppDatabase> with _$LibrosDaoMixin {
  LibrosDao(super.attachedDatabase);

  Future<void> insertarMoneda(MonedasCompanion moneda) =>
      into(monedas).insert(moneda);

  Future<void> actualizarMoneda(String id, MonedasCompanion cambios) =>
      (update(monedas)..where((m) => m.id.equals(id))).write(cambios);

  Future<Moneda?> monedaPorId(String id) =>
      (select(monedas)..where((m) => m.id.equals(id) & m.eliminadoEn.isNull()))
          .getSingleOrNull();

  Stream<Moneda?> observarMoneda(String id) =>
      (select(monedas)..where((m) => m.id.equals(id) & m.eliminadoEn.isNull()))
          .watchSingleOrNull();

  /// Monedas vigentes, en el orden en que se crearon.
  Stream<List<Moneda>> observarMonedas() => (select(monedas)
        ..where((m) => m.eliminadoEn.isNull())
        ..orderBy([(m) => OrderingTerm(expression: m.creadoEn)]))
      .watch();

  Future<void> actualizarLibro(String id, LibrosCompanion cambios) =>
      (update(libros)..where((l) => l.id.equals(id))).write(cambios);

  /// ¿Alguna cuenta vigente (archivada o no) o libro usa esta moneda?
  Future<bool> monedaEnUso(String monedaId) async {
    final cuentas = attachedDatabase.cuentas;
    final enCuentas = await (selectOnly(cuentas)
          ..addColumns([cuentas.id])
          ..where(
            cuentas.monedaId.equals(monedaId) & cuentas.eliminadoEn.isNull(),
          )
          ..limit(1))
        .getSingleOrNull();
    if (enCuentas != null) return true;
    final enLibros = await (selectOnly(libros)
          ..addColumns([libros.id])
          ..where(
            libros.monedaPrincipalId.equals(monedaId) &
                libros.eliminadoEn.isNull(),
          )
          ..limit(1))
        .getSingleOrNull();
    return enLibros != null;
  }

  Future<void> insertarLibro(LibrosCompanion libro) =>
      into(libros).insert(libro);

  Future<Libro?> libroPorId(String id) =>
      (select(libros)..where((l) => l.id.equals(id) & l.eliminadoEn.isNull()))
          .getSingleOrNull();

  Stream<Libro?> observarLibro(String id) =>
      (select(libros)..where((l) => l.id.equals(id) & l.eliminadoEn.isNull()))
          .watchSingleOrNull();

  Stream<List<Libro>> observarLibros() => (select(libros)
        ..where((l) => l.eliminadoEn.isNull() & l.archivado.equals(false))
        ..orderBy([(l) => OrderingTerm(expression: l.orden)]))
      .watch();
}
