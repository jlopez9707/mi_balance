import 'package:drift/drift.dart';

import '../../core/utils/ids.dart';
import '../../core/utils/reloj.dart';
import '../../domain/enums.dart';
import '../../domain/filtro_movimientos.dart';
import '../../domain/reportes.dart';
import '../../domain/reglas.dart';
import '../../domain/saldos.dart';
import '../local/app_database.dart';
import 'categorias_repository.dart';
import 'cuentas_repository.dart';

class DatosParte {
  const DatosParte({required this.categoriaId, required this.monto, this.nota});

  final String categoriaId;
  final int monto;
  final String? nota;
}

/// Lo que el usuario llena para crear o editar un movimiento.
class DatosMovimiento {
  const DatosMovimiento({
    required this.libroId,
    required this.tipo,
    required this.fecha,
    required this.cuentaId,
    required this.monto,
    this.categoriaId,
    this.cuentaDestinoId,
    this.nota,
    this.partes = const [],
  });

  final String libroId;
  final TipoMovimiento tipo;
  final DateTime fecha;
  final String cuentaId;
  final int monto;
  final String? categoriaId;
  final String? cuentaDestinoId;
  final String? nota;

  /// Vacío = no dividido (regla 5).
  final List<DatosParte> partes;
}

class MovimientosRepository {
  MovimientosRepository(this._db, {Reloj reloj = relojSistema})
      : _reloj = reloj,
        _cuentas = CuentasRepository(_db, reloj: reloj),
        _categorias = CategoriasRepository(_db, reloj: reloj);

  final AppDatabase _db;
  final Reloj _reloj;
  final CuentasRepository _cuentas;
  final CategoriasRepository _categorias;

  Future<Movimiento?> porId(String id) => _db.movimientosDao.porId(id);

  Future<List<MovimientoParte>> partesDe(String movimientoId) =>
      _db.movimientosDao.partesDe(movimientoId);

  Stream<List<Movimiento>> observarRecientes(String libroId, {int? limite}) =>
      _db.movimientosDao.observarRecientes(libroId, limite: limite);

  /// Historial con filtros (RF-07), más recientes primero.
  Stream<List<Movimiento>> observarFiltrados(
    String libroId,
    FiltroMovimientos filtro, {
    int? limite,
  }) =>
      _db.movimientosDao.observarFiltrados(libroId, filtro, limite: limite);

  Stream<TotalesFiltro> observarTotales(
    String libroId,
    FiltroMovimientos filtro,
  ) =>
      _db.movimientosDao.observarTotales(libroId, filtro);

  /// Reporte por categoría (RF-08): [tipo] es ingreso o gasto.
  Stream<List<TotalCategoria>> observarPorCategoria(
    String libroId, {
    required TipoMovimiento tipo,
    required Periodo periodo,
    String? monedaId,
  }) =>
      _db.movimientosDao.observarPorCategoria(
        libroId,
        tipo: tipo,
        desde: periodo.desde.millisecondsSinceEpoch,
        hasta: periodo.hasta.millisecondsSinceEpoch,
        monedaId: monedaId,
      );

  /// Ingresos y gastos por mes (RF-08).
  Stream<List<TotalesMes>> observarPorMes(
    String libroId,
    List<Periodo> meses, {
    String? monedaId,
  }) =>
      _db.movimientosDao
          .observarMontosFechados(
            libroId,
            desde: meses.first.desde.millisecondsSinceEpoch,
            hasta: meses.last.hasta.millisecondsSinceEpoch,
            monedaId: monedaId,
          )
          .map((montos) => agruparPorMes(montos, meses));

  Stream<bool> observarHayMovimientos(String libroId) =>
      _db.movimientosDao.observarHayMovimientos(libroId);

  Stream<List<Movimiento>> observarPeriodo(
    String libroId, {
    required DateTime desde,
    required DateTime hasta,
  }) =>
      _db.movimientosDao.observarPeriodo(
        libroId,
        desde: desde.millisecondsSinceEpoch,
        hasta: hasta.millisecondsSinceEpoch,
      );

  Future<String> crear(DatosMovimiento datos) async {
    await _validar(datos);
    final id = nuevoId();
    final ahora = _reloj();
    await _db.movimientosDao.insertar(
      MovimientosCompanion.insert(
        id: id,
        creadoEn: ahora,
        actualizadoEn: ahora,
        libroId: datos.libroId,
        tipo: datos.tipo,
        fecha: datos.fecha.millisecondsSinceEpoch,
        cuentaId: datos.cuentaId,
        monto: datos.monto,
        categoriaId: Value(datos.categoriaId),
        cuentaDestinoId: Value(datos.cuentaDestinoId),
        dividido: Value(datos.partes.isNotEmpty),
        nota: Value(datos.nota),
      ),
      _partes(id, datos.partes, ahora),
    );
    return id;
  }

  Future<void> editar(String id, DatosMovimiento datos) async {
    final actual = await porId(id);
    if (actual == null) {
      throw const ReglaIncumplida(MotivoInvalido.referenciaNoEncontrada);
    }
    if (actual.libroId != datos.libroId) {
      throw const ReglaIncumplida(MotivoInvalido.otroLibro);
    }
    await _validar(datos);
    final ahora = _reloj();
    await _db.movimientosDao.reemplazar(
      id,
      MovimientosCompanion(
        tipo: Value(datos.tipo),
        fecha: Value(datos.fecha.millisecondsSinceEpoch),
        cuentaId: Value(datos.cuentaId),
        monto: Value(datos.monto),
        categoriaId: Value(datos.categoriaId),
        cuentaDestinoId: Value(datos.cuentaDestinoId),
        dividido: Value(datos.partes.isNotEmpty),
        nota: Value(datos.nota),
        actualizadoEn: Value(ahora),
      ),
      _partes(id, datos.partes, ahora),
      ahora: ahora,
    );
  }

  /// Lleva el saldo calculado de la cuenta a [saldoNuevo] registrando un
  /// movimiento de tipo `ajuste` por la diferencia (con signo), fechado ahora.
  /// El saldo inicial no se toca. Devuelve la diferencia (0 = sin ajuste).
  Future<int> ajustarSaldo({
    required String libroId,
    required String cuentaId,
    required int saldoNuevo,
  }) =>
      _db.transaction(() async {
        await _cuentas.exigir(cuentaId, libroId);
        final saldos = await _cuentas.saldos(libroId);
        final diferencia = saldoNuevo - saldos.saldoDe(cuentaId);
        if (diferencia == 0) return 0;
        await crear(
          DatosMovimiento(
            libroId: libroId,
            tipo: TipoMovimiento.ajuste,
            fecha: DateTime.fromMillisecondsSinceEpoch(_reloj()),
            cuentaId: cuentaId,
            monto: diferencia,
          ),
        );
        return diferencia;
      });

  /// Borrado lógico (la confirmación la pide la UI).
  Future<void> eliminar(String id) =>
      _db.movimientosDao.marcarEliminado(id, ahora: _reloj());

  /// Ingresos, gastos y ganancia neta del período [desde, hasta). Con
  /// [monedaId], solo de las cuentas en esa moneda (no se mezclan monedas).
  Future<ResumenPeriodo> resumen(
    String libroId, {
    required DateTime desde,
    required DateTime hasta,
    String? monedaId,
  }) async {
    var totales = await _db.movimientosDao.totales(
      libroId,
      desde: desde.millisecondsSinceEpoch,
      hasta: hasta.millisecondsSinceEpoch,
    );
    if (monedaId != null) {
      final cuentas =
          await _db.cuentasDao.delLibro(libroId, incluirArchivadas: true);
      final ids = {
        for (final c in cuentas)
          if (c.monedaId == monedaId) c.id,
      };
      totales = totales.where((t) => ids.contains(t.cuentaId)).toList();
    }
    return calcularResumen(totales);
  }

  Stream<ResumenPeriodo> observarResumen(
    String libroId, {
    required DateTime desde,
    required DateTime hasta,
    String? monedaId,
  }) async* {
    Future<ResumenPeriodo> calcular() =>
        resumen(libroId, desde: desde, hasta: hasta, monedaId: monedaId);
    yield await calcular();
    await for (final _ in _db.tableUpdates(
      TableUpdateQuery.onAllTables([_db.movimientos, _db.cuentas]),
    )) {
      yield await calcular();
    }
  }

  Future<void> _validar(DatosMovimiento d) async {
    validarMovimiento(
      tipo: d.tipo,
      monto: d.monto,
      cuentaId: d.cuentaId,
      categoriaId: d.categoriaId,
      cuentaDestinoId: d.cuentaDestinoId,
      montosPartes: [for (final p in d.partes) p.monto],
    );
    final origen = await _cuentas.exigir(d.cuentaId, d.libroId);
    if (d.cuentaDestinoId != null) {
      final destino = await _cuentas.exigir(d.cuentaDestinoId!, d.libroId);
      if (destino.monedaId != origen.monedaId) {
        throw const ReglaIncumplida(MotivoInvalido.transferenciaOtraMoneda);
      }
    }
    final tipoCategoria = tipoCategoriaPara(d.tipo);
    final categoriaIds = [
      if (d.categoriaId != null) d.categoriaId!,
      for (final p in d.partes) p.categoriaId,
    ];
    for (final categoriaId in categoriaIds) {
      final categoria = await _categorias.exigir(categoriaId, d.libroId);
      if (categoria.tipo != tipoCategoria) {
        throw const ReglaIncumplida(MotivoInvalido.categoriaDeOtroTipo);
      }
    }
  }

  List<MovimientoPartesCompanion> _partes(
    String movimientoId,
    List<DatosParte> partes,
    int ahora,
  ) =>
      [
        for (final p in partes)
          MovimientoPartesCompanion.insert(
            id: nuevoId(),
            creadoEn: ahora,
            actualizadoEn: ahora,
            movimientoId: movimientoId,
            categoriaId: p.categoriaId,
            monto: p.monto,
            nota: Value(p.nota),
          ),
      ];
}
