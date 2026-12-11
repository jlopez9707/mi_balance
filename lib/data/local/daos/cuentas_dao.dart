import 'package:drift/drift.dart';

import '../app_database.dart';

part 'cuentas_dao.g.dart';

@DriftAccessor(tables: [Cuentas, Movimientos])
class CuentasDao extends DatabaseAccessor<AppDatabase> with _$CuentasDaoMixin {
  CuentasDao(super.attachedDatabase);

  SimpleSelectStatement<$CuentasTable, Cuenta> _delLibro(
    String libroId, {
    required bool incluirArchivadas,
  }) =>
      select(cuentas)
        ..where(
          (c) =>
              c.libroId.equals(libroId) &
              c.eliminadoEn.isNull() &
              (incluirArchivadas
                  ? const Constant(true)
                  : c.archivada.equals(false)),
        )
        ..orderBy([
          (c) => OrderingTerm(expression: c.orden),
          (c) => OrderingTerm(expression: c.nombre),
        ]);

  Future<List<Cuenta>> delLibro(
    String libroId, {
    bool incluirArchivadas = false,
  }) =>
      _delLibro(libroId, incluirArchivadas: incluirArchivadas).get();

  Stream<List<Cuenta>> observarDelLibro(
    String libroId, {
    bool incluirArchivadas = false,
  }) =>
      _delLibro(libroId, incluirArchivadas: incluirArchivadas).watch();

  Future<Cuenta?> porId(String id) =>
      (select(cuentas)..where((c) => c.id.equals(id) & c.eliminadoEn.isNull()))
          .getSingleOrNull();

  Future<void> insertar(CuentasCompanion cuenta) =>
      into(cuentas).insert(cuenta);

  Future<void> actualizar(String id, CuentasCompanion cambios) =>
      (update(cuentas)..where((c) => c.id.equals(id))).write(cambios);

  /// ¿Algún movimiento vigente usa esta cuenta (como origen o destino)?
  Future<bool> tieneMovimientos(String cuentaId) async {
    final q = selectOnly(movimientos)
      ..addColumns([movimientos.id])
      ..where(
        movimientos.eliminadoEn.isNull() &
            (movimientos.cuentaId.equals(cuentaId) |
                movimientos.cuentaDestinoId.equals(cuentaId)),
      )
      ..limit(1);
    return await q.getSingleOrNull() != null;
  }
}
