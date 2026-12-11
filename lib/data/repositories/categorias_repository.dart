import 'package:drift/drift.dart';

import '../../core/utils/ids.dart';
import '../../core/utils/reloj.dart';
import '../../domain/enums.dart';
import '../../domain/reglas.dart';
import '../local/app_database.dart';
import 'resultado_borrado.dart';

class CategoriasRepository {
  CategoriasRepository(this._db, {Reloj reloj = relojSistema}) : _reloj = reloj;

  final AppDatabase _db;
  final Reloj _reloj;

  Stream<List<Categoria>> observar(
    String libroId, {
    TipoCategoria? tipo,
    bool incluirArchivadas = false,
  }) =>
      _db.categoriasDao.observarDelLibro(
        libroId,
        tipo: tipo,
        incluirArchivadas: incluirArchivadas,
      );

  Future<Categoria?> porId(String id) => _db.categoriasDao.porId(id);

  /// Crea una categoría. Con [padreId] es subcategoría (un solo nivel):
  /// el padre debe ser del mismo libro y tipo, y no ser a su vez subcategoría.
  Future<String> crear({
    required String libroId,
    required TipoCategoria tipo,
    required String nombre,
    String? padreId,
    String? icono,
    int? color,

    /// Sin valor, la categoría va al final de su tipo.
    int? orden,
  }) async {
    if (padreId != null) {
      final padre = await exigir(padreId, libroId);
      if (padre.tipo != tipo) {
        throw const ReglaIncumplida(MotivoInvalido.categoriaDeOtroTipo);
      }
      if (padre.padreId != null) {
        throw const ReglaIncumplida(MotivoInvalido.subcategoriaDeSubcategoria);
      }
    }
    final id = nuevoId();
    final ahora = _reloj();
    orden ??= await _db.categoriasDao.maxOrden(libroId, tipo) + 1;
    await _db.categoriasDao.insertar(
      CategoriasCompanion.insert(
        id: id,
        creadoEn: ahora,
        actualizadoEn: ahora,
        libroId: libroId,
        tipo: tipo,
        nombre: nombre,
        padreId: Value(padreId),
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
    Value<String?> icono = const Value.absent(),
    Value<int?> color = const Value.absent(),
    int? orden,
  }) =>
      _db.categoriasDao.actualizar(
        id,
        CategoriasCompanion(
          nombre: Value.absentIfNull(nombre),
          icono: icono,
          color: color,
          orden: Value.absentIfNull(orden),
          actualizadoEn: Value(_reloj()),
        ),
      );

  /// Archivar una categoría principal archiva también sus subcategorías.
  /// Restaurar una subcategoría restaura también su categoría principal.
  Future<void> archivar(String id, {bool archivada = true}) =>
      _db.transaction(() async {
        final cambios = CategoriasCompanion(
          archivada: Value(archivada),
          actualizadoEn: Value(_reloj()),
        );
        await _db.categoriasDao.actualizar(id, cambios);
        if (archivada) {
          await _db.categoriasDao.actualizarHijas(id, cambios);
        } else {
          final padreId = (await porId(id))?.padreId;
          if (padreId != null) {
            await _db.categoriasDao.actualizar(padreId, cambios);
          }
        }
      });

  /// Si está en uso (movimientos, partes o subcategorías) se archiva;
  /// si no, borrado lógico.
  Future<ResultadoBorrado> eliminar(String id) => _db.transaction(() async {
        if (await _db.categoriasDao.estaEnUso(id)) {
          await archivar(id);
          return ResultadoBorrado.archivado;
        }
        final ahora = _reloj();
        await _db.categoriasDao.actualizar(
          id,
          CategoriasCompanion(
            eliminadoEn: Value(ahora),
            actualizadoEn: Value(ahora),
          ),
        );
        return ResultadoBorrado.eliminado;
      });

  Future<Categoria> exigir(String id, String libroId) async {
    final categoria = await porId(id);
    if (categoria == null) {
      throw const ReglaIncumplida(MotivoInvalido.referenciaNoEncontrada);
    }
    if (categoria.libroId != libroId) {
      throw const ReglaIncumplida(MotivoInvalido.otroLibro);
    }
    return categoria;
  }
}
