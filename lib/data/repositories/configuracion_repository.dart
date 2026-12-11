import '../../core/utils/reloj.dart';
import '../../domain/enums.dart';
import '../local/app_database.dart';
import 'ajustes_repository.dart';
import 'categorias_repository.dart';
import 'cuentas_repository.dart';
import 'libros_repository.dart';

class CategoriaInicial {
  const CategoriaInicial({
    required this.tipo,
    required this.nombre,
    this.icono,
    this.color,
  });

  final TipoCategoria tipo;
  final String nombre;
  final String? icono;
  final int? color;
}

/// Lo que se elige en el asistente inicial (RF-25).
class DatosConfiguracionInicial {
  const DatosConfiguracionInicial({
    required this.codigoMoneda,
    required this.nombreMoneda,
    required this.simbolo,
    required this.decimales,
    required this.posicionSimbolo,
    required this.separadorMiles,
    required this.separadorDecimal,
    required this.nombreLibro,
    required this.nombreCuenta,
    required this.tipoCuenta,
    required this.saldoInicial,
    this.iconoCuenta,
    required this.categorias,
  });

  final String codigoMoneda;
  final String nombreMoneda;
  final String simbolo;
  final int decimales;
  final PosicionSimbolo posicionSimbolo;
  final String separadorMiles;
  final String separadorDecimal;
  final String nombreLibro;
  final String nombreCuenta;
  final TipoCuenta tipoCuenta;
  final int saldoInicial;
  final String? iconoCuenta;
  final List<CategoriaInicial> categorias;
}

class ConfiguracionRepository {
  ConfiguracionRepository(this._db, {Reloj reloj = relojSistema})
      : _libros = LibrosRepository(_db, reloj: reloj),
        _cuentas = CuentasRepository(_db, reloj: reloj),
        _categorias = CategoriasRepository(_db, reloj: reloj),
        _ajustes = AjustesRepository(_db, reloj: reloj);

  final AppDatabase _db;
  final LibrosRepository _libros;
  final CuentasRepository _cuentas;
  final CategoriasRepository _categorias;
  final AjustesRepository _ajustes;

  /// Crea moneda, libro personal, primera cuenta y categorías en una sola
  /// transacción, y deja el libro como activo. Devuelve el id del libro.
  Future<String> completar(DatosConfiguracionInicial d) =>
      _db.transaction(() async {
        final monedaId = await _libros.crearMoneda(
          codigo: d.codigoMoneda,
          nombre: d.nombreMoneda,
          simbolo: d.simbolo,
          decimales: d.decimales,
          posicionSimbolo: d.posicionSimbolo,
          separadorMiles: d.separadorMiles,
          separadorDecimal: d.separadorDecimal,
        );
        final libroId = await _libros.crearLibro(
          nombre: d.nombreLibro,
          monedaPrincipalId: monedaId,
        );
        await _cuentas.crear(
          libroId: libroId,
          monedaId: monedaId,
          nombre: d.nombreCuenta,
          tipo: d.tipoCuenta,
          saldoInicial: d.saldoInicial,
          icono: d.iconoCuenta,
        );
        for (final (i, c) in d.categorias.indexed) {
          await _categorias.crear(
            libroId: libroId,
            tipo: c.tipo,
            nombre: c.nombre,
            icono: c.icono,
            color: c.color,
            orden: i,
          );
        }
        await _libros.fijarLibroActivo(libroId);
        await _ajustes.guardar(ClavesAjustes.onboardingVisto, '1');
        await _ajustes.guardar(
          ClavesAjustes.guiaPrimerMovimiento,
          ClavesAjustes.guiaPendiente,
        );
        return libroId;
      });
}
