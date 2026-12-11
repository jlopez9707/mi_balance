import 'dart:convert';

import 'package:drift/drift.dart';

import '../../core/utils/reloj.dart';
import '../local/app_database.dart';
import 'ajustes_repository.dart';

/// Por qué un archivo no se puede restaurar.
enum MotivoRespaldoInvalido {
  /// No es un respaldo de Mi Balance (u otro tipo de archivo).
  noEsRespaldo,

  /// Lo hizo una versión más nueva de la app.
  versionNueva,

  /// Es un respaldo, pero está incompleto o dañado.
  danado,
}

class RespaldoInvalido implements Exception {
  const RespaldoInvalido(this.motivo);

  final MotivoRespaldoInvalido motivo;

  @override
  String toString() => 'RespaldoInvalido(${motivo.name})';
}

/// Respaldo leído y validado, listo para restaurar.
class ContenidoRespaldo {
  const ContenidoRespaldo._({
    required this.creadoEn,
    required this.tablas,
  });

  final DateTime creadoEn;

  /// Filas por tabla (nombres de columna de SQLite).
  final Map<String, List<Map<String, Object?>>> tablas;

  int _vigentes(String tabla) => (tablas[tabla] ?? const [])
      .where((f) => f['eliminado_en'] == null)
      .length;

  int get movimientos => _vigentes('movimientos');
  int get cuentas => _vigentes('cuentas');
}

/// Respaldo y restauración en un archivo portable (RF-09).
///
/// Formato: JSON con todas las filas de todas las tablas (borrados lógicos
/// incluidos), la versión del esquema y la fecha. Restaurar **reemplaza**
/// todos los datos, en una sola transacción.
class RespaldoRepository {
  RespaldoRepository(this._db, {Reloj reloj = relojSistema}) : _reloj = reloj;

  final AppDatabase _db;
  final Reloj _reloj;

  static const _app = 'mi_balance';

  /// Versión del formato del archivo (no del esquema de la base).
  static const formato = 1;

  /// En orden de dependencias: cada tabla solo apunta a las anteriores.
  List<TableInfo<Table, Object?>> get _tablas => [
        _db.monedas,
        _db.libros,
        _db.cuentas,
        _db.categorias,
        _db.movimientos,
        _db.movimientoPartes,
        _db.ajustes,
      ];

  /// Nombre sugerido: `mi_balance_respaldo_2026-12-11.json`.
  String nombreArchivo() {
    final f = DateTime.fromMillisecondsSinceEpoch(_reloj());
    String dos(int n) => n.toString().padLeft(2, '0');
    return 'mi_balance_respaldo_${f.year}-${dos(f.month)}-${dos(f.day)}.json';
  }

  Future<Uint8List> exportar() async {
    final tablas = <String, List<Map<String, Object?>>>{};
    for (final t in _tablas) {
      final filas = await _db
          .customSelect('SELECT * FROM ${t.actualTableName} ORDER BY id')
          .get();
      tablas[t.actualTableName] = [for (final f in filas) f.data];
    }
    final json = {
      'app': _app,
      'formato': formato,
      'esquema': _db.schemaVersion,
      'creado_en': _reloj(),
      'tablas': tablas,
    };
    return Uint8List.fromList(utf8.encode(jsonEncode(json)));
  }

  /// Lee y valida [bytes] sin tocar la base.
  ContenidoRespaldo leer(Uint8List bytes) {
    final Object? json;
    try {
      json = jsonDecode(utf8.decode(bytes));
    } on FormatException {
      throw const RespaldoInvalido(MotivoRespaldoInvalido.noEsRespaldo);
    }
    if (json is! Map<String, Object?> || json['app'] != _app) {
      throw const RespaldoInvalido(MotivoRespaldoInvalido.noEsRespaldo);
    }
    final version = json['formato'];
    final esquema = json['esquema'];
    if (version is! int || esquema is! int) {
      throw const RespaldoInvalido(MotivoRespaldoInvalido.danado);
    }
    if (version > formato || esquema > _db.schemaVersion) {
      throw const RespaldoInvalido(MotivoRespaldoInvalido.versionNueva);
    }
    // Esquemas anteriores: cuando exista una v2, migrar aquí las filas.
    if (esquema < _db.schemaVersion) {
      throw const RespaldoInvalido(MotivoRespaldoInvalido.danado);
    }

    final creado = json['creado_en'];
    final tablasJson = json['tablas'];
    if (creado is! int || tablasJson is! Map<String, Object?>) {
      throw const RespaldoInvalido(MotivoRespaldoInvalido.danado);
    }

    final tablas = <String, List<Map<String, Object?>>>{};
    for (final t in _tablas) {
      final filas = tablasJson[t.actualTableName];
      if (filas is! List) {
        throw const RespaldoInvalido(MotivoRespaldoInvalido.danado);
      }
      // Solo columnas conocidas y valores simples: los nombres de columna van
      // al SQL, así que un archivo manipulado no puede inyectar nada.
      final columnas = {for (final c in t.$columns) c.name};
      tablas[t.actualTableName] = [
        for (final fila in filas) _validarFila(fila, columnas),
      ];
    }
    if (tablas['libros']!.isEmpty) {
      throw const RespaldoInvalido(MotivoRespaldoInvalido.danado);
    }
    return ContenidoRespaldo._(
      creadoEn: DateTime.fromMillisecondsSinceEpoch(creado),
      tablas: tablas,
    );
  }

  Map<String, Object?> _validarFila(Object? fila, Set<String> columnas) {
    if (fila is! Map<String, Object?> || fila['id'] is! String) {
      throw const RespaldoInvalido(MotivoRespaldoInvalido.danado);
    }
    for (final MapEntry(:key, :value) in fila.entries) {
      final valorSimple = value == null || value is int || value is String;
      if (!columnas.contains(key) || !valorSimple) {
        throw const RespaldoInvalido(MotivoRespaldoInvalido.danado);
      }
    }
    return fila;
  }

  /// Reemplaza todos los datos por los de [contenido]. Si algo falla (p. ej.
  /// referencias rotas), no cambia nada.
  Future<void> restaurar(ContenidoRespaldo contenido) async {
    try {
      await _db.transaction(() async {
        for (final t in _tablas.reversed) {
          await _db.customStatement('DELETE FROM ${t.actualTableName}');
        }
        for (final t in _tablas) {
          var filas = contenido.tablas[t.actualTableName]!;
          if (t.actualTableName == 'categorias') {
            // Las principales antes que sus subcategorías.
            filas = [
              ...filas.where((f) => f['padre_id'] == null),
              ...filas.where((f) => f['padre_id'] != null),
            ];
          }
          for (final fila in filas) {
            final columnas = fila.keys.toList();
            await _db.customInsert(
              'INSERT INTO ${t.actualTableName} (${columnas.join(', ')}) '
              'VALUES (${List.filled(columnas.length, '?').join(', ')})',
              variables: [for (final c in columnas) _variable(fila[c])],
            );
          }
        }
        await _asegurarLibroActivo();
      });
    } on RespaldoInvalido {
      rethrow;
    } catch (_) {
      throw const RespaldoInvalido(MotivoRespaldoInvalido.danado);
    }
    // Avisa a todas las consultas observadas (saldos, historial...).
    _db.markTablesUpdated(_tablas);
  }

  /// Un respaldo incompleto no debe dejar la app "sin configurar": si falta
  /// el libro activo (o no existe), se usa el primero vigente.
  Future<void> _asegurarLibroActivo() async {
    final ajustes = AjustesRepository(_db, reloj: _reloj);
    final activo = await ajustes.leer(ClavesAjustes.libroActivo);
    final libros = await (_db.select(_db.libros)
          ..where((l) => l.eliminadoEn.isNull())
          ..orderBy([(l) => OrderingTerm.asc(l.orden)]))
        .get();
    if (libros.isEmpty) {
      throw const RespaldoInvalido(MotivoRespaldoInvalido.danado);
    }
    if (!libros.any((l) => l.id == activo)) {
      await ajustes.guardar(ClavesAjustes.libroActivo, libros.first.id);
    }
  }

  static Variable<Object> _variable(Object? valor) => switch (valor) {
        null => const Variable(null),
        final int n => Variable.withInt(n),
        final String s => Variable.withString(s),
        _ => throw const RespaldoInvalido(MotivoRespaldoInvalido.danado),
      };
}
