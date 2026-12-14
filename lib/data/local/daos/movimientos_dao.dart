import 'package:drift/drift.dart';

import '../../../domain/enums.dart';
import '../../../domain/filtro_movimientos.dart';
import '../../../domain/reportes.dart';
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

  /// Movimientos vigentes que cumplen [filtro], más recientes primero.
  Stream<List<Movimiento>> observarFiltrados(
    String libroId,
    FiltroMovimientos filtro, {
    int? limite,
  }) {
    final (where, vars) = _condiciones(libroId, filtro);
    return customSelect(
      'SELECT m.* FROM movimientos m WHERE $where '
      'ORDER BY m.fecha DESC, m.id DESC'
      '${limite != null ? ' LIMIT $limite' : ''}',
      variables: vars,
      readsFrom: {
        movimientos,
        movimientoPartes,
        attachedDatabase.categorias,
        attachedDatabase.cuentas,
      },
    ).watch().map(
          (filas) => [for (final f in filas) movimientos.map(f.data)],
        );
  }

  /// Cantidad, ingresos y gastos (por moneda) de los movimientos que cumplen
  /// [filtro]. Con categoría, de un movimiento dividido solo cuentan sus
  /// partes de esa categoría (o de sus subcategorías).
  Stream<TotalesFiltro> observarTotales(
    String libroId,
    FiltroMovimientos filtro,
  ) {
    final (where, vars) = _condiciones(libroId, filtro);
    final categoria = filtro.categoriaId;
    final monto = categoria == null
        ? 'm.monto'
        : 'CASE WHEN m.dividido = 1 THEN (SELECT COALESCE(SUM(p.monto), 0) '
            'FROM movimiento_partes p WHERE p.movimiento_id = m.id '
            'AND p.eliminado_en IS NULL AND p.categoria_id IN $_categoriaYHijas'
            ') ELSE m.monto END';
    return customSelect(
      'SELECT m.tipo AS tipo, c.moneda_id AS moneda, COUNT(*) AS cantidad, '
      'SUM($monto) AS total '
      'FROM movimientos m JOIN cuentas c ON c.id = m.cuenta_id '
      'WHERE $where GROUP BY m.tipo, c.moneda_id',
      variables: [
        if (categoria != null) ...[
          Variable.withString(categoria),
          Variable.withString(categoria),
        ],
        ...vars,
      ],
      readsFrom: {
        movimientos,
        movimientoPartes,
        attachedDatabase.categorias,
        attachedDatabase.cuentas,
      },
    ).watch().map((filas) {
      var cantidad = 0;
      final porMoneda = <String, ResumenPeriodo>{};
      for (final f in filas) {
        cantidad += f.read<int>('cantidad');
        final total = f.read<int?>('total') ?? 0;
        final moneda = f.read<String>('moneda');
        final previo = porMoneda[moneda] ?? ResumenPeriodo.vacio;
        switch (TipoMovimiento.values.byName(f.read<String>('tipo'))) {
          case TipoMovimiento.ingreso:
            porMoneda[moneda] = ResumenPeriodo(
              ingresos: previo.ingresos + total,
              gastos: previo.gastos,
            );
          case TipoMovimiento.gasto:
            porMoneda[moneda] = ResumenPeriodo(
              ingresos: previo.ingresos,
              gastos: previo.gastos + total,
            );
          case TipoMovimiento.transferencia || TipoMovimiento.ajuste:
            porMoneda.putIfAbsent(moneda, () => previo);
        }
      }
      return TotalesFiltro(cantidad: cantidad, porMoneda: porMoneda);
    });
  }

  /// Total por categoría principal de los movimientos de [tipo] (ingreso o
  /// gasto) en [desde, hasta): las subcategorías suman a su principal y de
  /// los divididos cuentan sus partes. De mayor a menor.
  Stream<List<TotalCategoria>> observarPorCategoria(
    String libroId, {
    required TipoMovimiento tipo,
    required int desde,
    required int hasta,
    String? monedaId,
  }) {
    final filtroMov = 'm.libro_id = ? AND m.eliminado_en IS NULL '
        'AND m.tipo = ? AND m.fecha >= ? AND m.fecha < ?'
        '${monedaId != null ? ' AND $_deMoneda' : ''}';
    final vars = [
      Variable.withString(libroId),
      Variable.withString(tipo.name),
      Variable.withInt(desde),
      Variable.withInt(hasta),
      if (monedaId != null) Variable.withString(monedaId),
    ];
    return customSelect(
      'SELECT COALESCE(c.padre_id, c.id) AS categoria, SUM(x.monto) AS total '
      'FROM ('
      'SELECT m.categoria_id AS categoria_id, m.monto AS monto '
      'FROM movimientos m WHERE $filtroMov AND m.dividido = 0 '
      'UNION ALL '
      'SELECT p.categoria_id, p.monto FROM movimiento_partes p '
      'JOIN movimientos m ON m.id = p.movimiento_id '
      'WHERE $filtroMov AND m.dividido = 1 AND p.eliminado_en IS NULL'
      ') x JOIN categorias c ON c.id = x.categoria_id '
      'GROUP BY COALESCE(c.padre_id, c.id) ORDER BY total DESC',
      variables: [...vars, ...vars],
      readsFrom: {
        movimientos,
        movimientoPartes,
        attachedDatabase.categorias,
        attachedDatabase.cuentas,
      },
    ).watch().map(
          (filas) => [
            for (final f in filas)
              TotalCategoria(
                categoriaId: f.read<String>('categoria'),
                total: f.read<int>('total'),
              ),
          ],
        );
  }

  /// Ingresos y gastos de [desde, hasta) con su fecha (para agrupar por mes
  /// en hora local, que SQLite no conoce).
  Stream<List<MontoFechado>> observarMontosFechados(
    String libroId, {
    required int desde,
    required int hasta,
    String? monedaId,
  }) {
    final cuentas = attachedDatabase.cuentas;
    final q = selectOnly(movimientos)
      ..addColumns([movimientos.fecha, movimientos.tipo, movimientos.monto])
      ..where(
        movimientos.libroId.equals(libroId) &
            movimientos.eliminadoEn.isNull() &
            movimientos.tipo.isIn([
              TipoMovimiento.ingreso.name,
              TipoMovimiento.gasto.name,
            ]) &
            movimientos.fecha.isBiggerOrEqualValue(desde) &
            movimientos.fecha.isSmallerThanValue(hasta) &
            (monedaId == null
                ? const Constant(true)
                : movimientos.cuentaId.isInQuery(
                    selectOnly(cuentas)
                      ..addColumns([cuentas.id])
                      ..where(cuentas.monedaId.equals(monedaId)),
                  )),
      );
    return q.watch().map(
          (filas) => [
            for (final f in filas)
              MontoFechado(
                fecha: DateTime.fromMillisecondsSinceEpoch(
                  f.read(movimientos.fecha)!,
                ),
                tipo: f.readWithConverter(movimientos.tipo)!,
                monto: f.read(movimientos.monto)!,
              ),
          ],
        );
  }

  /// Movimiento de una cuenta en la moneda dada (una variable). Las
  /// transferencias son siempre entre cuentas de la misma moneda.
  static const _deMoneda =
      'm.cuenta_id IN (SELECT id FROM cuentas WHERE moneda_id = ?)';

  /// Ids de una categoría y sus subcategorías (dos variables: el mismo id).
  static const _categoriaYHijas =
      '(SELECT id FROM categorias WHERE id = ? OR padre_id = ?)';

  /// Cláusula WHERE (sobre `movimientos m`) y sus variables, en orden.
  (String, List<Variable>) _condiciones(
    String libroId,
    FiltroMovimientos f,
  ) {
    final partes = <String>['m.libro_id = ?', 'm.eliminado_en IS NULL'];
    final vars = <Variable>[Variable.withString(libroId)];

    final periodo = f.periodo;
    if (periodo != null) {
      partes.add('m.fecha >= ? AND m.fecha < ?');
      vars
        ..add(Variable.withInt(periodo.desde.millisecondsSinceEpoch))
        ..add(Variable.withInt(periodo.hasta.millisecondsSinceEpoch));
    }
    if (f.tipos.isNotEmpty) {
      partes.add('m.tipo IN (${List.filled(f.tipos.length, '?').join(', ')})');
      vars.addAll([for (final t in f.tipos) Variable.withString(t.name)]);
    }
    if (f.cuentaId != null) {
      partes.add('(m.cuenta_id = ? OR m.cuenta_destino_id = ?)');
      vars.addAll([
        Variable.withString(f.cuentaId!),
        Variable.withString(f.cuentaId!),
      ]);
    }
    if (f.categoriaId != null) {
      partes.add(
        '(m.categoria_id IN $_categoriaYHijas OR m.id IN ('
        'SELECT p.movimiento_id FROM movimiento_partes p '
        'WHERE p.eliminado_en IS NULL AND p.categoria_id IN $_categoriaYHijas))',
      );
      vars.addAll([
        for (var i = 0; i < 4; i++) Variable.withString(f.categoriaId!),
      ]);
    }
    if (f.monedaId != null) {
      partes.add(_deMoneda);
      vars.add(Variable.withString(f.monedaId!));
    }
    final texto = f.textoLimpio;
    if (texto.isNotEmpty) {
      // Nota, categoría (o su principal) y categorías de las partes.
      const categoriaCoincide = '(SELECT c.id FROM categorias c '
          "WHERE c.nombre LIKE ? ESCAPE '\\' OR c.padre_id IN "
          "(SELECT id FROM categorias WHERE nombre LIKE ? ESCAPE '\\'))";
      partes.add(
        "(m.nota LIKE ? ESCAPE '\\' "
        'OR m.categoria_id IN $categoriaCoincide '
        'OR m.id IN (SELECT p.movimiento_id FROM movimiento_partes p '
        'WHERE p.eliminado_en IS NULL AND p.categoria_id IN $categoriaCoincide))',
      );
      final patron = '%${_escaparLike(texto)}%';
      vars.addAll([for (var i = 0; i < 5; i++) Variable.withString(patron)]);
    }
    return (partes.join(' AND '), vars);
  }

  static String _escaparLike(String texto) => texto
      .replaceAll(r'\', r'\\')
      .replaceAll('%', r'\%')
      .replaceAll('_', r'\_');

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
