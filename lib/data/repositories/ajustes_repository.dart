import '../../core/utils/ids.dart';
import '../../core/utils/reloj.dart';
import '../local/app_database.dart';

/// Claves conocidas de la tabla `ajustes`.
abstract final class ClavesAjustes {
  static const tema = 'tema';
  static const libroActivo = 'libro_activo_id';
  static const onboardingVisto = 'onboarding_visto';
  static const modoAlmacenamiento = 'modo_almacenamiento';
  static const tamanoFuente = 'tamano_fuente';
  static const ultimaCuenta = 'ultima_cuenta_id';

  /// Último respaldo guardado o compartido (ms) y "más tarde" (ms).
  static const ultimoRespaldo = 'ultimo_respaldo';
  static const respaldoPospuestoHasta = 'respaldo_pospuesto_hasta';

  /// Guía del primer movimiento: [guiaPendiente] o [guiaVista].
  static const guiaPrimerMovimiento = 'guia_primer_movimiento';
  static const guiaPendiente = 'pendiente';
  static const guiaVista = 'vista';
}

class AjustesRepository {
  AjustesRepository(this._db, {Reloj reloj = relojSistema}) : _reloj = reloj;

  final AppDatabase _db;
  final Reloj _reloj;

  Future<String?> leer(String clave) => _db.ajustesDao.leer(clave);

  Stream<String?> observar(String clave) => _db.ajustesDao.observar(clave);

  /// Valores de varias claves a la vez (las que no existen no aparecen).
  Stream<Map<String, String>> observarVarias(Set<String> claves) =>
      _db.ajustesDao.observarVarias(claves);

  Future<void> guardar(String clave, String valor) => _db.ajustesDao.guardar(
        id: nuevoId(),
        clave: clave,
        valor: valor,
        ahora: _reloj(),
      );
}
