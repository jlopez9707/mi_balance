import 'package:drift/drift.dart';

import '../../../domain/saldos.dart';
import '../app_database.dart';

part 'movimientos_dao.g.dart';

@DriftAccessor(tables: [Movimientos, MovimientoPartes])
class MovimientosDao extends DatabaseAccessor<AppDatabase>
    with _$MovimientosDaoMixin {
  MovimientosDao(super.attachedDatabase);

  Future<Movimiento?> porId(String id) => (select(movimientos)
        ..where((m) => m.id.equals(id) & m.eliminadoEn.isNull()))
      .getSingleOrNull();

  Future<List<MovimientoParte>> partesDe(String movimientoId) =>
      (select(movimientoPartes)
            ..where(
              (p) =>
                  p.movimientoId.equals(movimientoId) & p.eliminadoEn.isNull(),
            ))
          .get();

  /// Movimientos vigentes del libro, más recientes primero.
  Stream<List<Movimiento>> observarRecientes(String libroId, {int? limite}) {
    final q = select(movimientos)
      ..where((m) => m.libroId.equals(libroId) & m.eliminadoEn.isNull())
      ..orderBy([
        (m) => OrderingTerm.desc(m.fecha),
        (m) => OrderingTerm.desc(m.id),
      ]);
    if (limite != null) q.limit(limite);
    return q.watch();
  }

  /// ¿El libro tiene al menos un movimiento vigente?
  Stream<bool> observarHayMovimientos(String libroId) {
    final filtro =
        movimientos.libroId.equals(libroId) & movimientos.eliminadoEn.isNull();
    final q = selectOnly(movimientos)
      ..addColumns([movimientos.id])
      ..where(filtro)
      ..limit(1);
    return q.watch().map((filas) => filas.isNotEmpty);
  }

  /// Movimientos vigentes de un período [desde, hasta), más recientes primero.
  Stream<List<Movimiento>> observarPeriodo(
    String libroId, {
    required int desde,
    required int hasta,
  }) =>
      (select(movimientos)
            ..where(
              (m) =>
                  m.libroId.equals(libroId) &
                  m.eliminadoEn.isNull() &
                  m.fecha.isBiggerOrEqualValue(desde) &
                  m.fecha.isSmallerThanValue(hasta),
            )
            ..orderBy([
              (m) => OrderingTerm.desc(m.fecha),
              (m) => OrderingTerm.desc(m.id),
            ]))
          .watch();

  Future<void> insertar(
    MovimientosCompanion movimiento,
    List<MovimientoPartesCompanion> partes,
  ) =>
      transaction(() async {
        await into(movimientos).insert(movimiento);
        for (final p in partes) {
          await into(movimientoPartes).insert(p);
        }
      });

  /// Actualiza el movimiento y reemplaza sus partes (las anteriores quedan
  /// con borrado lógico).
  Future<void> reemplazar(
    String id,
    MovimientosCompanion cambios,
    List<MovimientoPartesCompanion> partesNuevas, {
    required int ahora,
  }) =>
      transaction(() async {
        await (update(movimientos)..where((m) => m.id.equals(id)))
            .write(cambios);
        await _eliminarPartes(id, ahora);
        for (final p in partesNuevas) {
          await into(movimientoPartes).insert(p);
        }
      });

  /// Borrado lógico del movimiento y de sus partes.
  Future<void> marcarEliminado(String id, {required int ahora}) =>
      transaction(() async {
        await (update(movimientos)..where((m) => m.id.equals(id))).write(
          MovimientosCompanion(
            eliminadoEn: Value(ahora),
            actualizadoEn: Value(ahora),
          ),
        );
        await _eliminarPartes(id, ahora);
      });

  Future<void> _eliminarPartes(String movimientoId, int ahora) =>
      (update(movimientoPartes)
            ..where(
              (p) =>
                  p.movimientoId.equals(movimientoId) & p.eliminadoEn.isNull(),
            ))
          .write(
        MovimientoPartesCompanion(
          eliminadoEn: Value(ahora),
          actualizadoEn: Value(ahora),
        ),
      );

  /// Sumas de movimientos vigentes agrupadas por (tipo, cuenta, cuenta destino).
  /// Con [desde]/[hasta] se limita al período [desde, hasta).
  /// El cálculo de saldos/resumen se hace en `domain/saldos.dart`.
  Future<List<MontoMovimiento>> totales(
    String libroId, {
    int? desde,
    int? hasta,
  }) {
    final suma = movimientos.monto.sum();
    var filtro =
        movimientos.libroId.equals(libroId) & movimientos.eliminadoEn.isNull();
    if (desde != null) {
      filtro = filtro & movimientos.fecha.isBiggerOrEqualValue(desde);
    }
    if (hasta != null) {
      filtro = filtro & movimientos.fecha.isSmallerThanValue(hasta);
    }

    final q = selectOnly(movimientos)
      ..addColumns([
        movimientos.tipo,
        movimientos.cuentaId,
        movimientos.cuentaDestinoId,
        suma,
      ])
      ..where(filtro)
      ..groupBy([
        movimientos.tipo,
        movimientos.cuentaId,
        movimientos.cuentaDestinoId,
      ]);

    return q
        .map(
          (fila) => MontoMovimiento(
            tipo: fila.readWithConverter(movimientos.tipo)!,
            cuentaId: fila.read(movimientos.cuentaId)!,
            cuentaDestinoId: fila.read(movimientos.cuentaDestinoId),
            monto: fila.read(suma) ?? 0,
          ),
        )
        .get();
  }
}
