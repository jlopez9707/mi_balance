import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:mi_balance/data/local/app_database.dart';
import 'package:mi_balance/data/repositories/categorias_repository.dart';
import 'package:mi_balance/data/repositories/cuentas_repository.dart';
import 'package:mi_balance/data/repositories/libros_repository.dart';
import 'package:mi_balance/data/repositories/movimientos_repository.dart';
import 'package:mi_balance/domain/enums.dart';

AppDatabase baseEnMemoria() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  return AppDatabase(NativeDatabase.memory());
}

/// Reloj de prueba que avanza 1 ms en cada lectura.
int Function() relojFalso([int inicio = 1700000000000]) {
  var t = inicio;
  return () => t++;
}

/// Libro personal con moneda, dos cuentas y categorías básicas.
class Escenario {
  Escenario._(this.db, this.reloj);

  final AppDatabase db;
  final int Function() reloj;

  late final libros = LibrosRepository(db, reloj: reloj);
  late final cuentas = CuentasRepository(db, reloj: reloj);
  late final categorias = CategoriasRepository(db, reloj: reloj);
  late final movimientos = MovimientosRepository(db, reloj: reloj);

  late String monedaId;
  late String libroId;
  late String efectivo;
  late String banco;
  late String sueldo;
  late String comida;
  late String transporte;

  static Future<Escenario> crear() async {
    final e = Escenario._(baseEnMemoria(), relojFalso());
    e.monedaId = await e.libros.crearMoneda(
      codigo: 'VES',
      nombre: 'Bolívar',
      simbolo: 'Bs.',
    );
    e.libroId = await e.libros.crearLibro(
      nombre: 'Personal',
      monedaPrincipalId: e.monedaId,
    );
    e.efectivo = await e.cuentas.crear(
      libroId: e.libroId,
      monedaId: e.monedaId,
      nombre: 'Efectivo',
      tipo: TipoCuenta.efectivo,
      saldoInicial: 10000,
    );
    e.banco = await e.cuentas.crear(
      libroId: e.libroId,
      monedaId: e.monedaId,
      nombre: 'Banco',
      tipo: TipoCuenta.banco,
    );
    e.sueldo = await e.categorias.crear(
      libroId: e.libroId,
      tipo: TipoCategoria.ingreso,
      nombre: 'Sueldo',
    );
    e.comida = await e.categorias.crear(
      libroId: e.libroId,
      tipo: TipoCategoria.gasto,
      nombre: 'Comida',
    );
    e.transporte = await e.categorias.crear(
      libroId: e.libroId,
      tipo: TipoCategoria.gasto,
      nombre: 'Transporte',
    );
    return e;
  }

  DatosMovimiento gasto(
    int monto, {
    String? cuenta,
    String? categoria,
    DateTime? fecha,
    List<DatosParte> partes = const [],
  }) =>
      DatosMovimiento(
        libroId: libroId,
        tipo: TipoMovimiento.gasto,
        fecha: fecha ?? DateTime.utc(2026, 12, 5),
        cuentaId: cuenta ?? efectivo,
        monto: monto,
        categoriaId: partes.isEmpty ? (categoria ?? comida) : null,
        partes: partes,
      );

  DatosMovimiento ingreso(int monto, {String? cuenta, DateTime? fecha}) =>
      DatosMovimiento(
        libroId: libroId,
        tipo: TipoMovimiento.ingreso,
        fecha: fecha ?? DateTime.utc(2026, 12, 1),
        cuentaId: cuenta ?? banco,
        monto: monto,
        categoriaId: sueldo,
      );

  DatosMovimiento transferencia(
    int monto, {
    required String de,
    required String a,
  }) =>
      DatosMovimiento(
        libroId: libroId,
        tipo: TipoMovimiento.transferencia,
        fecha: DateTime.utc(2026, 12, 3),
        cuentaId: de,
        cuentaDestinoId: a,
        monto: monto,
      );
}
