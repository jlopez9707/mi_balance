import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../domain/enums.dart';
import 'daos/ajustes_dao.dart';
import 'daos/categorias_dao.dart';
import 'daos/cuentas_dao.dart';
import 'daos/libros_dao.dart';
import 'daos/movimientos_dao.dart';
import 'tablas.dart';

export 'tablas.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [
    Monedas,
    Libros,
    Cuentas,
    Categorias,
    Movimientos,
    MovimientoPartes,
    Ajustes,
  ],
  daos: [AjustesDao, LibrosDao, CuentasDao, CategoriasDao, MovimientosDao],
)
class AppDatabase extends _$AppDatabase {
  /// Sin [executor] abre el archivo `mi_balance.sqlite` del teléfono.
  /// Las pruebas pasan una base en memoria.
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'mi_balance'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        // Fase 2+: agregar aquí los pasos (p. ej. tablas de tasas) con
        // `dart run drift_dev make-migrations`.
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
        },
      );
}
