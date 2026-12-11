import 'package:drift_dev/api/migrations_native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mi_balance/data/local/app_database.dart';

import 'generated/schema.dart';

/// El esquema de la app debe coincidir con el último exportado en
/// `drift_schemas/`. Al cambiar las tablas (fase 2):
/// 1. subir `schemaVersion` y escribir el paso en `AppDatabase.migration`;
/// 2. `dart run drift_dev make-migrations` (exporta el esquema nuevo y genera
///    pruebas de migración v1 → v2 con datos);
/// 3. migrar en `RespaldoRepository.leer` los respaldos del esquema anterior.
void main() {
  late SchemaVerifier verifier;

  setUpAll(() => verifier = SchemaVerifier(GeneratedHelper()));

  test('la base nueva coincide con el esquema exportado', () async {
    final conexion = await verifier.startAt(1);
    final db = AppDatabase(conexion);
    addTearDown(db.close);
    await verifier.migrateAndValidate(db, 1);
  });
}
