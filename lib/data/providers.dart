import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/utils/reloj.dart';
import 'local/app_database.dart';
import 'repositories/ajustes_repository.dart';
import 'repositories/categorias_repository.dart';
import 'repositories/configuracion_repository.dart';
import 'repositories/cuentas_repository.dart';
import 'repositories/libros_repository.dart';
import 'repositories/movimientos_repository.dart';
import 'repositories/respaldo_repository.dart';

/// Base de datos única de la app. `main.dart` la sobrescribe con la instancia
/// ya abierta; las pruebas, con una base en memoria.
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

/// Hora actual (las pruebas la fijan).
final relojProvider = Provider<Reloj>((ref) => relojSistema);

final ajustesRepositoryProvider = Provider<AjustesRepository>(
  (ref) => AjustesRepository(ref.watch(databaseProvider)),
);

final librosRepositoryProvider = Provider<LibrosRepository>(
  (ref) => LibrosRepository(ref.watch(databaseProvider)),
);

final cuentasRepositoryProvider = Provider<CuentasRepository>(
  (ref) => CuentasRepository(ref.watch(databaseProvider)),
);

final categoriasRepositoryProvider = Provider<CategoriasRepository>(
  (ref) => CategoriasRepository(ref.watch(databaseProvider)),
);

final movimientosRepositoryProvider = Provider<MovimientosRepository>(
  (ref) => MovimientosRepository(ref.watch(databaseProvider)),
);

final configuracionRepositoryProvider = Provider<ConfiguracionRepository>(
  (ref) => ConfiguracionRepository(ref.watch(databaseProvider)),
);

final respaldoRepositoryProvider = Provider<RespaldoRepository>(
  (ref) => RespaldoRepository(
    ref.watch(databaseProvider),
    reloj: ref.watch(relojProvider),
  ),
);
