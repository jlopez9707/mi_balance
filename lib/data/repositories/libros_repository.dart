import 'package:drift/drift.dart';

import '../../core/utils/dinero.dart';
import '../../core/utils/ids.dart';
import '../../core/utils/reloj.dart';
import '../../domain/enums.dart';
import '../../domain/reglas.dart';
import '../local/app_database.dart';
import 'ajustes_repository.dart';

/// Libros (personal / negocio) y monedas. Cada cuenta tiene su moneda; la
/// principal del libro es la de las cuentas nuevas. Los montos nunca se
/// convierten entre monedas (aún no hay tasas).
class LibrosRepository {
  LibrosRepository(this._db, {Reloj reloj = relojSistema}) : _reloj = reloj;

  final AppDatabase _db;
  final Reloj _reloj;

  Future<String> crearMoneda({
    required String codigo,
    required String nombre,
    required String simbolo,
    int decimales = 2,
    PosicionSimbolo posicionSimbolo = PosicionSimbolo.antes,
    String separadorMiles = '.',
    String separadorDecimal = ',',
  }) async {
    final id = nuevoId();
    final ahora = _reloj();
    await _db.librosDao.insertarMoneda(
      MonedasCompanion.insert(
        id: id,
        creadoEn: ahora,
        actualizadoEn: ahora,
        codigo: codigo,
        nombre: nombre,
        simbolo: simbolo,
        decimales: Value(decimales),
        posicionSimbolo: Value(posicionSimbolo),
        separadorMiles: Value(separadorMiles),
        separadorDecimal: Value(separadorDecimal),
      ),
    );
    return id;
  }

  /// Edita el formato de la moneda. **No convierte montos** (decisión MVP).
  Future<void> editarMoneda(
    String id, {
    String? codigo,
    String? nombre,
    String? simbolo,
    int? decimales,
    PosicionSimbolo? posicionSimbolo,
    String? separadorMiles,
    String? separadorDecimal,
  }) =>
      _db.librosDao.actualizarMoneda(
        id,
        MonedasCompanion(
          codigo: Value.absentIfNull(codigo),
          nombre: Value.absentIfNull(nombre),
          simbolo: Value.absentIfNull(simbolo),
          decimales: Value.absentIfNull(decimales),
          posicionSimbolo: Value.absentIfNull(posicionSimbolo),
          separadorMiles: Value.absentIfNull(separadorMiles),
          separadorDecimal: Value.absentIfNull(separadorDecimal),
          actualizadoEn: Value(_reloj()),
        ),
      );

  Future<Moneda?> moneda(String id) => _db.librosDao.monedaPorId(id);

  Stream<List<Moneda>> observarMonedas() => _db.librosDao.observarMonedas();

  /// ¿La usa alguna cuenta o es la principal de algún libro?
  Future<bool> monedaEnUso(String id) => _db.librosDao.monedaEnUso(id);

  /// Borrado lógico; [MotivoInvalido.monedaEnUso] si alguna cuenta la usa o
  /// es la principal.
  Future<void> eliminarMoneda(String id) => _db.transaction(() async {
        if (await monedaEnUso(id)) {
          throw const ReglaIncumplida(MotivoInvalido.monedaEnUso);
        }
        final ahora = _reloj();
        await _db.librosDao.actualizarMoneda(
          id,
          MonedasCompanion(
            eliminadoEn: Value(ahora),
            actualizadoEn: Value(ahora),
          ),
        );
      });

  /// Cambia la moneda principal del libro (la de las cuentas nuevas y la que
  /// se muestra primero). No convierte montos.
  Future<void> fijarMonedaPrincipal(String libroId, String monedaId) =>
      _db.librosDao.actualizarLibro(
        libroId,
        LibrosCompanion(
          monedaPrincipalId: Value(monedaId),
          actualizadoEn: Value(_reloj()),
        ),
      );

  Stream<Libro?> observarLibro(String id) => _db.librosDao.observarLibro(id);

  Stream<Moneda?> observarMoneda(String id) => _db.librosDao.observarMoneda(id);

  Future<String> crearLibro({
    required String nombre,
    required String monedaPrincipalId,
    TipoLibro tipo = TipoLibro.personal,
    String? icono,
    int? color,
  }) async {
    final id = nuevoId();
    final ahora = _reloj();
    await _db.librosDao.insertarLibro(
      LibrosCompanion.insert(
        id: id,
        creadoEn: ahora,
        actualizadoEn: ahora,
        nombre: nombre,
        tipo: tipo,
        monedaPrincipalId: monedaPrincipalId,
        icono: Value(icono),
        color: Value(color),
      ),
    );
    return id;
  }

  Future<Libro?> libro(String id) => _db.librosDao.libroPorId(id);

  Stream<List<Libro>> observarLibros() => _db.librosDao.observarLibros();

  /// Libro con el que trabaja la app (guardado en `ajustes`).
  Future<String?> libroActivoId() =>
      _db.ajustesDao.leer(ClavesAjustes.libroActivo);

  Future<void> fijarLibroActivo(String libroId) => _db.ajustesDao.guardar(
        id: nuevoId(),
        clave: ClavesAjustes.libroActivo,
        valor: libroId,
        ahora: _reloj(),
      );
}

extension MonedaFormato on Moneda {
  FormatoMoneda get formato => FormatoMoneda(
        simbolo: simbolo,
        decimales: decimales,
        posicionSimbolo: posicionSimbolo,
        separadorMiles: separadorMiles,
        separadorDecimal: separadorDecimal,
      );
}
