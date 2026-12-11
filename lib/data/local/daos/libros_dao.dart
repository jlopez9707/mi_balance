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

  Future<void> insertarLibro(LibrosCompanion libro) =>
      into(libros).insert(libro);

  Future<Libro?> libroPorId(String id) =>
      (select(libros)..where((l) => l.id.equals(id) & l.eliminadoEn.isNull()))
          .getSingleOrNull();

  Stream<List<Libro>> observarLibros() => (select(libros)
        ..where((l) => l.eliminadoEn.isNull() & l.archivado.equals(false))
        ..orderBy([(l) => OrderingTerm(expression: l.orden)]))
      .watch();
}
