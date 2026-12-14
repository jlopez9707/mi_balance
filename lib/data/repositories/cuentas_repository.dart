import 'package:drift/drift.dart';

import '../../core/utils/ids.dart';
import '../../core/utils/reloj.dart';
import '../../domain/cambio_moneda.dart';
import '../../domain/enums.dart';
import '../../domain/reglas.dart';
import '../../domain/saldos.dart';
import '../local/app_database.dart';
import 'resultado_borrado.dart';

class CuentaConSaldo {
  const CuentaConSaldo(this.cuenta, this.saldo);

  final Cuenta cuenta;
  final int saldo;
}

class SaldosLibro {
  const SaldosLibro(this.cuentas);

  final List<CuentaConSaldo> cuentas;

  /// Saldo total por moneda (id → saldo): suma de las cuentas marcadas
  /// "incluir en total"; monedas distintas no se suman. En el orden de las
  /// cuentas, con la moneda [primero] (p. ej. la principal) delante si alguna
  /// cuenta la usa.
  Map<String, int> totalesPorMoneda({String? primero}) {
    final usadas = {for (final c in cuentas) c.cuenta.monedaId};
    final totales = <String, int>{
      if (primero != null && usadas.contains(primero)) primero: 0,
    };
    for (final c in cuentas.where((c) => c.cuenta.incluirEnTotal)) {
      totales.update(
        c.cuenta.monedaId,
        (t) => t + c.saldo,
        ifAbsent: () => c.saldo,
      );
    }
    return totales;
  }

  /// Saldo total de las cuentas en [monedaId] marcadas "incluir en total".
  int totalDe(String monedaId) => cuentas
      .where((c) => c.cuenta.incluirEnTotal && c.cuenta.monedaId == monedaId)
      .fold(0, (suma, c) => suma + c.saldo);

  int saldoDe(String cuentaId) =>
      cuentas.firstWhere((c) => c.cuenta.id == cuentaId).saldo;
}

class CuentasRepository {
  CuentasRepository(this._db, {Reloj reloj = relojSistema}) : _reloj = reloj;

  final AppDatabase _db;
  final Reloj _reloj;

  Stream<List<Cuenta>> observar(
    String libroId, {
    bool incluirArchivadas = false,
  }) =>
      _db.cuentasDao
          .observarDelLibro(libroId, incluirArchivadas: incluirArchivadas);

  Future<Cuenta?> porId(String id) => _db.cuentasDao.porId(id);

  Future<String> crear({
    required String libroId,
    required String monedaId,
    required String nombre,
    required TipoCuenta tipo,
    int saldoInicial = 0,
    bool incluirEnTotal = true,
    String? icono,
    int? color,

    /// Sin valor, la cuenta va al final de la lista.
    int? orden,
  }) async {
    validarTamanoMonto(saldoInicial);
    final id = nuevoId();
    final ahora = _reloj();
    orden ??= await _db.cuentasDao.maxOrden(libroId) + 1;
    await _db.cuentasDao.insertar(
      CuentasCompanion.insert(
        id: id,
        creadoEn: ahora,
        actualizadoEn: ahora,
        libroId: libroId,
        monedaId: monedaId,
        nombre: nombre,
        tipo: tipo,
        saldoInicial: Value(saldoInicial),
        incluirEnTotal: Value(incluirEnTotal),
        icono: Value(icono),
        color: Value(color),
        orden: Value(orden),
      ),
    );
    return id;
  }

  Future<void> editar(
    String id, {
    String? nombre,
    TipoCuenta? tipo,
    int? saldoInicial,
    bool? incluirEnTotal,
    Value<String?> icono = const Value.absent(),
    Value<int?> color = const Value.absent(),
    int? orden,
  }) {
    if (saldoInicial != null) validarTamanoMonto(saldoInicial);
    return _db.cuentasDao.actualizar(
      id,
      CuentasCompanion(
        nombre: Value.absentIfNull(nombre),
        tipo: Value.absentIfNull(tipo),
        saldoInicial: Value.absentIfNull(saldoInicial),
        incluirEnTotal: Value.absentIfNull(incluirEnTotal),
        icono: icono,
        color: color,
        orden: Value.absentIfNull(orden),
        actualizadoEn: Value(_reloj()),
      ),
    );
  }

  /// Cambia la moneda de la cuenta **sin aplicar tasas**: los números se
  /// conservan (100 Bs. → 100 $). Si las monedas tienen distintos
  /// decimales, el saldo inicial, los movimientos y sus partes se reescalan
  /// (ver `domain/cambio_moneda.dart`).
  ///
  /// [MotivoInvalido.monedaConTransferencias] si la cuenta tiene
  /// transferencias (quedarían entre monedas distintas);
  /// [MotivoInvalido.montoMenorQueUnidad] si algún monto quedaría en 0.
  Future<void> cambiarMoneda(String id, String monedaId) =>
      _db.transaction(() async {
        final cuenta = await porId(id);
        final destino = await _db.librosDao.monedaPorId(monedaId);
        if (cuenta == null || destino == null) {
          throw const ReglaIncumplida(MotivoInvalido.referenciaNoEncontrada);
        }
        if (cuenta.monedaId == monedaId) return;
        if (await _db.cuentasDao.tieneTransferencias(id)) {
          throw const ReglaIncumplida(MotivoInvalido.monedaConTransferencias);
        }
        final origen = await _db.librosDao.monedaPorId(cuenta.monedaId);
        final de = origen?.decimales ?? destino.decimales;
        final a = destino.decimales;
        final ahora = _reloj();

        var saldoInicial = cuenta.saldoInicial;
        if (de != a) {
          saldoInicial = reescalarMonto(cuenta.saldoInicial, de, a);
          validarMontoReescalado(cuenta.saldoInicial, saldoInicial);
          final movimientos = await (_db.select(_db.movimientos)
                ..where((m) => m.cuentaId.equals(id) & m.eliminadoEn.isNull()))
              .get();
          for (final m in movimientos) {
            final monto = reescalarMonto(m.monto, de, a);
            validarMontoReescalado(m.monto, monto);
            await (_db.update(_db.movimientos)..where((x) => x.id.equals(m.id)))
                .write(
              MovimientosCompanion(
                monto: Value(monto),
                actualizadoEn: Value(ahora),
              ),
            );
            if (!m.dividido) continue;
            final partes = await _db.movimientosDao.partesDe(m.id);
            final nuevas = reescalarPartes(
              [for (final p in partes) p.monto],
              monto,
              de,
              a,
            );
            for (final (i, p) in partes.indexed) {
              validarMontoReescalado(p.monto, nuevas[i]);
              if (nuevas[i] <= 0) {
                throw const ReglaIncumplida(MotivoInvalido.montoMenorQueUnidad);
              }
              await (_db.update(_db.movimientoPartes)
                    ..where((x) => x.id.equals(p.id)))
                  .write(
                MovimientoPartesCompanion(
                  monto: Value(nuevas[i]),
                  actualizadoEn: Value(ahora),
                ),
              );
            }
          }
        }
        await _db.cuentasDao.actualizar(
          id,
          CuentasCompanion(
            monedaId: Value(monedaId),
            saldoInicial: Value(saldoInicial),
            actualizadoEn: Value(ahora),
          ),
        );
      });

  /// ¿La cuenta tiene movimientos? (para avisar al cambiar su moneda)
  Future<bool> tieneMovimientos(String id) =>
      _db.cuentasDao.tieneMovimientos(id);

  /// ¿La cuenta tiene transferencias? (entonces su moneda no se cambia)
  Future<bool> tieneTransferencias(String id) =>
      _db.cuentasDao.tieneTransferencias(id);

  Future<void> archivar(String id, {bool archivada = true}) =>
      _db.cuentasDao.actualizar(
        id,
        CuentasCompanion(
          archivada: Value(archivada),
          actualizadoEn: Value(_reloj()),
        ),
      );

  /// Si la cuenta tiene movimientos se archiva; si no, borrado lógico.
  Future<ResultadoBorrado> eliminar(String id) => _db.transaction(() async {
        if (await _db.cuentasDao.tieneMovimientos(id)) {
          await archivar(id);
          return ResultadoBorrado.archivado;
        }
        final ahora = _reloj();
        await _db.cuentasDao.actualizar(
          id,
          CuentasCompanion(
            eliminadoEn: Value(ahora),
            actualizadoEn: Value(ahora),
          ),
        );
        return ResultadoBorrado.eliminado;
      });

  /// Saldos calculados de todas las cuentas del libro (archivadas incluidas).
  Future<SaldosLibro> saldos(String libroId) async {
    final cuentas =
        await _db.cuentasDao.delLibro(libroId, incluirArchivadas: true);
    final totales = await _db.movimientosDao.totales(libroId);
    final calculados = calcularSaldos(
      saldosIniciales: {for (final c in cuentas) c.id: c.saldoInicial},
      movimientos: totales,
    );
    return SaldosLibro([
      for (final c in cuentas) CuentaConSaldo(c, calculados[c.id]!),
    ]);
  }

  /// Igual que [saldos], pero se recalcula cuando cambian cuentas o movimientos.
  Stream<SaldosLibro> observarSaldos(String libroId) async* {
    yield await saldos(libroId);
    await for (final _ in _db.tableUpdates(
      TableUpdateQuery.onAllTables([_db.cuentas, _db.movimientos]),
    )) {
      yield await saldos(libroId);
    }
  }

  /// Verifica que la cuenta exista, esté vigente y pertenezca al libro.
  Future<Cuenta> exigir(String id, String libroId) async {
    final cuenta = await porId(id);
    if (cuenta == null) {
      throw const ReglaIncumplida(MotivoInvalido.referenciaNoEncontrada);
    }
    if (cuenta.libroId != libroId) {
      throw const ReglaIncumplida(MotivoInvalido.otroLibro);
    }
    return cuenta;
  }
}
