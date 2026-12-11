import 'package:drift/drift.dart';

import '../app_database.dart';

part 'ajustes_dao.g.dart';

@DriftAccessor(tables: [Ajustes])
class AjustesDao extends DatabaseAccessor<AppDatabase> with _$AjustesDaoMixin {
  AjustesDao(super.attachedDatabase);

  Future<String?> leer(String clave) async {
    final fila = await (select(ajustes)
          ..where((a) => a.clave.equals(clave) & a.eliminadoEn.isNull()))
        .getSingleOrNull();
    return fila?.valor;
  }

  Stream<String?> observar(String clave) => (select(ajustes)
        ..where((a) => a.clave.equals(clave) & a.eliminadoEn.isNull()))
      .watchSingleOrNull()
      .map((a) => a?.valor);

  Stream<Map<String, String>> observarVarias(Set<String> claves) =>
      (select(ajustes)
            ..where((a) => a.clave.isIn(claves) & a.eliminadoEn.isNull()))
          .watch()
          .map((filas) => {for (final a in filas) a.clave: a.valor});

  /// Inserta o actualiza el valor de [clave].
  Future<void> guardar({
    required String id,
    required String clave,
    required String valor,
    required int ahora,
  }) =>
      into(ajustes).insert(
        AjustesCompanion.insert(
          id: id,
          clave: clave,
          valor: valor,
          creadoEn: ahora,
          actualizadoEn: ahora,
        ),
        onConflict: DoUpdate(
          (_) => AjustesCompanion(
            valor: Value(valor),
            actualizadoEn: Value(ahora),
            eliminadoEn: const Value(null),
          ),
          target: [ajustes.clave],
        ),
      );
}
