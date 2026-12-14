import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es')
  ];

  /// No description provided for @appTitle.
  ///
  /// In es, this message translates to:
  /// **'Mi Balance'**
  String get appTitle;

  /// No description provided for @navInicio.
  ///
  /// In es, this message translates to:
  /// **'Inicio'**
  String get navInicio;

  /// No description provided for @navMovimientos.
  ///
  /// In es, this message translates to:
  /// **'Movimientos'**
  String get navMovimientos;

  /// No description provided for @navReportes.
  ///
  /// In es, this message translates to:
  /// **'Reportes'**
  String get navReportes;

  /// No description provided for @navAjustes.
  ///
  /// In es, this message translates to:
  /// **'Ajustes'**
  String get navAjustes;

  /// No description provided for @nuevoMovimiento.
  ///
  /// In es, this message translates to:
  /// **'Nuevo movimiento'**
  String get nuevoMovimiento;

  /// No description provided for @proximamente.
  ///
  /// In es, this message translates to:
  /// **'Disponible en la próxima etapa'**
  String get proximamente;

  /// No description provided for @inicioVacioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Aún no hay movimientos'**
  String get inicioVacioTitulo;

  /// No description provided for @inicioVacioMensaje.
  ///
  /// In es, this message translates to:
  /// **'Toca el botón + para registrar tu primer ingreso o gasto.'**
  String get inicioVacioMensaje;

  /// No description provided for @movimientosVacioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Tu historial está vacío'**
  String get movimientosVacioTitulo;

  /// No description provided for @movimientosVacioMensaje.
  ///
  /// In es, this message translates to:
  /// **'Aquí verás todos tus ingresos, gastos y transferencias.'**
  String get movimientosVacioMensaje;

  /// No description provided for @reportesVacioTitulo.
  ///
  /// In es, this message translates to:
  /// **'Sin datos todavía'**
  String get reportesVacioTitulo;

  /// No description provided for @reportesVacioMensaje.
  ///
  /// In es, this message translates to:
  /// **'Registra algunos gastos y aquí verás en qué se va tu dinero.'**
  String get reportesVacioMensaje;

  /// No description provided for @ajustesTema.
  ///
  /// In es, this message translates to:
  /// **'Tema'**
  String get ajustesTema;

  /// No description provided for @temaSistema.
  ///
  /// In es, this message translates to:
  /// **'Sistema'**
  String get temaSistema;

  /// No description provided for @temaClaro.
  ///
  /// In es, this message translates to:
  /// **'Claro'**
  String get temaClaro;

  /// No description provided for @temaOscuro.
  ///
  /// In es, this message translates to:
  /// **'Oscuro'**
  String get temaOscuro;

  /// No description provided for @bienvenidaSaltar.
  ///
  /// In es, this message translates to:
  /// **'Saltar'**
  String get bienvenidaSaltar;

  /// No description provided for @bienvenidaSiguiente.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get bienvenidaSiguiente;

  /// No description provided for @bienvenidaEmpezar.
  ///
  /// In es, this message translates to:
  /// **'Empezar'**
  String get bienvenidaEmpezar;

  /// No description provided for @bienvenida1Titulo.
  ///
  /// In es, this message translates to:
  /// **'Registra en segundos'**
  String get bienvenida1Titulo;

  /// No description provided for @bienvenida1Texto.
  ///
  /// In es, this message translates to:
  /// **'Anota cada ingreso o gasto con pocos toques, sin depender del banco ni de internet.'**
  String get bienvenida1Texto;

  /// No description provided for @bienvenida2Titulo.
  ///
  /// In es, this message translates to:
  /// **'Tus datos son tuyos'**
  String get bienvenida2Titulo;

  /// No description provided for @bienvenida2Texto.
  ///
  /// In es, this message translates to:
  /// **'Todo se guarda en tu teléfono. Nada sale de él sin que tú lo decidas, y puedes respaldarlo en un archivo.'**
  String get bienvenida2Texto;

  /// No description provided for @bienvenida3Titulo.
  ///
  /// In es, this message translates to:
  /// **'Mira a dónde va tu dinero'**
  String get bienvenida3Titulo;

  /// No description provided for @bienvenida3Texto.
  ///
  /// In es, this message translates to:
  /// **'Saldo de cada cuenta, ganancia del mes y gráficos claros para decidir mejor.'**
  String get bienvenida3Texto;

  /// No description provided for @configTitulo.
  ///
  /// In es, this message translates to:
  /// **'Configuración inicial'**
  String get configTitulo;

  /// No description provided for @configPasoDe.
  ///
  /// In es, this message translates to:
  /// **'Paso {actual} de {total}'**
  String configPasoDe(int actual, int total);

  /// No description provided for @configAtras.
  ///
  /// In es, this message translates to:
  /// **'Atrás'**
  String get configAtras;

  /// No description provided for @configSiguiente.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get configSiguiente;

  /// No description provided for @configListo.
  ///
  /// In es, this message translates to:
  /// **'Listo'**
  String get configListo;

  /// No description provided for @configError.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar la configuración. Intenta de nuevo.'**
  String get configError;

  /// No description provided for @campoObligatorio.
  ///
  /// In es, this message translates to:
  /// **'Campo obligatorio'**
  String get campoObligatorio;

  /// No description provided for @montoInvalido.
  ///
  /// In es, this message translates to:
  /// **'Monto no válido'**
  String get montoInvalido;

  /// No description provided for @monedaTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Con qué moneda vas a trabajar?'**
  String get monedaTitulo;

  /// No description provided for @monedaAyuda.
  ///
  /// In es, this message translates to:
  /// **'Podrás cambiar el símbolo y el formato más adelante.'**
  String get monedaAyuda;

  /// No description provided for @monedaElegir.
  ///
  /// In es, this message translates to:
  /// **'Moneda'**
  String get monedaElegir;

  /// No description provided for @monedaPersonalizada.
  ///
  /// In es, this message translates to:
  /// **'Otra'**
  String get monedaPersonalizada;

  /// No description provided for @monedaCodigo.
  ///
  /// In es, this message translates to:
  /// **'Código'**
  String get monedaCodigo;

  /// No description provided for @monedaNombre.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get monedaNombre;

  /// No description provided for @monedaSimbolo.
  ///
  /// In es, this message translates to:
  /// **'Símbolo'**
  String get monedaSimbolo;

  /// No description provided for @monedaDecimales.
  ///
  /// In es, this message translates to:
  /// **'Decimales'**
  String get monedaDecimales;

  /// No description provided for @monedaFormato.
  ///
  /// In es, this message translates to:
  /// **'Formato de números'**
  String get monedaFormato;

  /// No description provided for @monedaPosicion.
  ///
  /// In es, this message translates to:
  /// **'Posición del símbolo'**
  String get monedaPosicion;

  /// No description provided for @monedaVistaPrevia.
  ///
  /// In es, this message translates to:
  /// **'Así se verán tus montos'**
  String get monedaVistaPrevia;

  /// No description provided for @monedaVES.
  ///
  /// In es, this message translates to:
  /// **'Bolívar'**
  String get monedaVES;

  /// No description provided for @monedaUSD.
  ///
  /// In es, this message translates to:
  /// **'Dólar estadounidense'**
  String get monedaUSD;

  /// No description provided for @monedaEUR.
  ///
  /// In es, this message translates to:
  /// **'Euro'**
  String get monedaEUR;

  /// No description provided for @monedaCOP.
  ///
  /// In es, this message translates to:
  /// **'Peso colombiano'**
  String get monedaCOP;

  /// No description provided for @cuentaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Tu primera cuenta'**
  String get cuentaTitulo;

  /// No description provided for @cuentaAyuda.
  ///
  /// In es, this message translates to:
  /// **'Una cuenta es donde tienes dinero: efectivo, un banco, una billetera digital…'**
  String get cuentaAyuda;

  /// No description provided for @cuentaNombre.
  ///
  /// In es, this message translates to:
  /// **'Nombre de la cuenta'**
  String get cuentaNombre;

  /// No description provided for @cuentaTipo.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get cuentaTipo;

  /// No description provided for @cuentaSaldoInicial.
  ///
  /// In es, this message translates to:
  /// **'Saldo actual'**
  String get cuentaSaldoInicial;

  /// No description provided for @cuentaSaldoAyuda.
  ///
  /// In es, this message translates to:
  /// **'¿Cuánto tienes hoy en esta cuenta? Puede ser 0.'**
  String get cuentaSaldoAyuda;

  /// No description provided for @tipoCuentaEfectivo.
  ///
  /// In es, this message translates to:
  /// **'Efectivo'**
  String get tipoCuentaEfectivo;

  /// No description provided for @tipoCuentaBanco.
  ///
  /// In es, this message translates to:
  /// **'Banco'**
  String get tipoCuentaBanco;

  /// No description provided for @tipoCuentaBilleteraDigital.
  ///
  /// In es, this message translates to:
  /// **'Billetera digital'**
  String get tipoCuentaBilleteraDigital;

  /// No description provided for @tipoCuentaTarjeta.
  ///
  /// In es, this message translates to:
  /// **'Tarjeta'**
  String get tipoCuentaTarjeta;

  /// No description provided for @tipoCuentaCripto.
  ///
  /// In es, this message translates to:
  /// **'Cripto'**
  String get tipoCuentaCripto;

  /// No description provided for @tipoCuentaOtro.
  ///
  /// In es, this message translates to:
  /// **'Otro'**
  String get tipoCuentaOtro;

  /// No description provided for @categoriasTitulo.
  ///
  /// In es, this message translates to:
  /// **'Elige tus categorías'**
  String get categoriasTitulo;

  /// No description provided for @categoriasAyuda.
  ///
  /// In es, this message translates to:
  /// **'Desmarca las que no uses. Podrás editarlas o crear más después.'**
  String get categoriasAyuda;

  /// No description provided for @categoriasGastos.
  ///
  /// In es, this message translates to:
  /// **'Gastos'**
  String get categoriasGastos;

  /// No description provided for @categoriasIngresos.
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get categoriasIngresos;

  /// No description provided for @categoriasMinimo.
  ///
  /// In es, this message translates to:
  /// **'Elige al menos una categoría de gastos y una de ingresos.'**
  String get categoriasMinimo;

  /// No description provided for @catComida.
  ///
  /// In es, this message translates to:
  /// **'Comida y mercado'**
  String get catComida;

  /// No description provided for @catTransporte.
  ///
  /// In es, this message translates to:
  /// **'Transporte'**
  String get catTransporte;

  /// No description provided for @catCasa.
  ///
  /// In es, this message translates to:
  /// **'Casa y servicios'**
  String get catCasa;

  /// No description provided for @catSalud.
  ///
  /// In es, this message translates to:
  /// **'Salud y farmacia'**
  String get catSalud;

  /// No description provided for @catEducacion.
  ///
  /// In es, this message translates to:
  /// **'Educación'**
  String get catEducacion;

  /// No description provided for @catRopa.
  ///
  /// In es, this message translates to:
  /// **'Ropa y cuidado personal'**
  String get catRopa;

  /// No description provided for @catOcio.
  ///
  /// In es, this message translates to:
  /// **'Ocio y salidas'**
  String get catOcio;

  /// No description provided for @catTelefono.
  ///
  /// In es, this message translates to:
  /// **'Teléfono y suscripciones'**
  String get catTelefono;

  /// No description provided for @catFamilia.
  ///
  /// In es, this message translates to:
  /// **'Regalos y familia'**
  String get catFamilia;

  /// No description provided for @catComisiones.
  ///
  /// In es, this message translates to:
  /// **'Comisiones bancarias'**
  String get catComisiones;

  /// No description provided for @catOtrosGastos.
  ///
  /// In es, this message translates to:
  /// **'Otros gastos'**
  String get catOtrosGastos;

  /// No description provided for @catSueldo.
  ///
  /// In es, this message translates to:
  /// **'Sueldo'**
  String get catSueldo;

  /// No description provided for @catExtras.
  ///
  /// In es, this message translates to:
  /// **'Trabajos extra y freelance'**
  String get catExtras;

  /// No description provided for @catVentas.
  ///
  /// In es, this message translates to:
  /// **'Ventas'**
  String get catVentas;

  /// No description provided for @catRemesas.
  ///
  /// In es, this message translates to:
  /// **'Regalos y remesas'**
  String get catRemesas;

  /// No description provided for @catIntereses.
  ///
  /// In es, this message translates to:
  /// **'Intereses y rendimientos'**
  String get catIntereses;

  /// No description provided for @catOtrosIngresos.
  ///
  /// In es, this message translates to:
  /// **'Otros ingresos'**
  String get catOtrosIngresos;

  /// No description provided for @libroPersonal.
  ///
  /// In es, this message translates to:
  /// **'Personal'**
  String get libroPersonal;

  /// No description provided for @ajustesTutorial.
  ///
  /// In es, this message translates to:
  /// **'Ver tutorial de nuevo'**
  String get ajustesTutorial;

  /// No description provided for @monedaUSDT.
  ///
  /// In es, this message translates to:
  /// **'Tether (USDT)'**
  String get monedaUSDT;

  /// No description provided for @monedaBRL.
  ///
  /// In es, this message translates to:
  /// **'Real brasileño'**
  String get monedaBRL;

  /// No description provided for @monedaCUP.
  ///
  /// In es, this message translates to:
  /// **'Peso cubano'**
  String get monedaCUP;

  /// No description provided for @monedaMXN.
  ///
  /// In es, this message translates to:
  /// **'Peso mexicano'**
  String get monedaMXN;

  /// No description provided for @monedaARS.
  ///
  /// In es, this message translates to:
  /// **'Peso argentino'**
  String get monedaARS;

  /// No description provided for @monedaCLP.
  ///
  /// In es, this message translates to:
  /// **'Peso chileno'**
  String get monedaCLP;

  /// No description provided for @monedaPEN.
  ///
  /// In es, this message translates to:
  /// **'Sol peruano'**
  String get monedaPEN;

  /// No description provided for @monedaGuardar.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get monedaGuardar;

  /// No description provided for @monedaGuardada.
  ///
  /// In es, this message translates to:
  /// **'Moneda actualizada'**
  String get monedaGuardada;

  /// No description provided for @monedaAvisoSinConversion.
  ///
  /// In es, this message translates to:
  /// **'Cambiar la moneda o su formato no convierte tus montos: solo cambia cómo se muestran.'**
  String get monedaAvisoSinConversion;

  /// No description provided for @monedaDecimalesFijos.
  ///
  /// In es, this message translates to:
  /// **'Los decimales no se pueden cambiar porque hay cuentas en esta moneda.'**
  String get monedaDecimalesFijos;

  /// No description provided for @errorGuardar.
  ///
  /// In es, this message translates to:
  /// **'No se pudo guardar. Intenta de nuevo.'**
  String get errorGuardar;

  /// No description provided for @guardar.
  ///
  /// In es, this message translates to:
  /// **'Guardar'**
  String get guardar;

  /// No description provided for @cancelar.
  ///
  /// In es, this message translates to:
  /// **'Cancelar'**
  String get cancelar;

  /// No description provided for @eliminar.
  ///
  /// In es, this message translates to:
  /// **'Eliminar'**
  String get eliminar;

  /// No description provided for @archivar.
  ///
  /// In es, this message translates to:
  /// **'Archivar'**
  String get archivar;

  /// No description provided for @desarchivar.
  ///
  /// In es, this message translates to:
  /// **'Restaurar'**
  String get desarchivar;

  /// No description provided for @icono.
  ///
  /// In es, this message translates to:
  /// **'Icono'**
  String get icono;

  /// No description provided for @color.
  ///
  /// In es, this message translates to:
  /// **'Color'**
  String get color;

  /// No description provided for @elegirIcono.
  ///
  /// In es, this message translates to:
  /// **'Elige un icono'**
  String get elegirIcono;

  /// No description provided for @ajustesCuentas.
  ///
  /// In es, this message translates to:
  /// **'Cuentas'**
  String get ajustesCuentas;

  /// No description provided for @ajustesCategorias.
  ///
  /// In es, this message translates to:
  /// **'Categorías'**
  String get ajustesCategorias;

  /// No description provided for @ajustesSeccionOrganizacion.
  ///
  /// In es, this message translates to:
  /// **'Organización'**
  String get ajustesSeccionOrganizacion;

  /// No description provided for @ajustesSeccionApariencia.
  ///
  /// In es, this message translates to:
  /// **'Apariencia'**
  String get ajustesSeccionApariencia;

  /// No description provided for @ajustesSeccionAyuda.
  ///
  /// In es, this message translates to:
  /// **'Ayuda'**
  String get ajustesSeccionAyuda;

  /// No description provided for @archivadas.
  ///
  /// In es, this message translates to:
  /// **'Archivadas ({cantidad})'**
  String archivadas(int cantidad);

  /// No description provided for @cuentasNueva.
  ///
  /// In es, this message translates to:
  /// **'Nueva cuenta'**
  String get cuentasNueva;

  /// No description provided for @cuentasEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar cuenta'**
  String get cuentasEditar;

  /// No description provided for @cuentasTotal.
  ///
  /// In es, this message translates to:
  /// **'Saldo total'**
  String get cuentasTotal;

  /// No description provided for @cuentaFueraDelTotal.
  ///
  /// In es, this message translates to:
  /// **'Fuera del total'**
  String get cuentaFueraDelTotal;

  /// No description provided for @cuentaArchivadaEtiqueta.
  ///
  /// In es, this message translates to:
  /// **'Archivada'**
  String get cuentaArchivadaEtiqueta;

  /// No description provided for @cuentaIncluirEnTotal.
  ///
  /// In es, this message translates to:
  /// **'Incluir en el saldo total'**
  String get cuentaIncluirEnTotal;

  /// No description provided for @cuentaIncluirEnTotalAyuda.
  ///
  /// In es, this message translates to:
  /// **'Desactívalo para cuentas que no quieres sumar, como ahorros a largo plazo.'**
  String get cuentaIncluirEnTotalAyuda;

  /// No description provided for @cuentaSaldoEditarAyuda.
  ///
  /// In es, this message translates to:
  /// **'Si lo cambias, se registrará un ajuste de saldo por la diferencia.'**
  String get cuentaSaldoEditarAyuda;

  /// No description provided for @cuentaAjustePrevio.
  ///
  /// In es, this message translates to:
  /// **'Se registrará un ajuste de {monto}.'**
  String cuentaAjustePrevio(String monto);

  /// No description provided for @cuentaEliminarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar la cuenta?'**
  String get cuentaEliminarTitulo;

  /// No description provided for @cuentaEliminarMensaje.
  ///
  /// In es, this message translates to:
  /// **'Si tiene movimientos, se archivará en lugar de eliminarse para no perder tu historial.'**
  String get cuentaEliminarMensaje;

  /// No description provided for @cuentaEliminada.
  ///
  /// In es, this message translates to:
  /// **'Cuenta eliminada'**
  String get cuentaEliminada;

  /// No description provided for @cuentaArchivadaPorUso.
  ///
  /// In es, this message translates to:
  /// **'La cuenta tiene movimientos: se archivó en lugar de eliminarse.'**
  String get cuentaArchivadaPorUso;

  /// No description provided for @cuentaArchivada.
  ///
  /// In es, this message translates to:
  /// **'Cuenta archivada'**
  String get cuentaArchivada;

  /// No description provided for @cuentaRestaurada.
  ///
  /// In es, this message translates to:
  /// **'Cuenta restaurada'**
  String get cuentaRestaurada;

  /// No description provided for @categoriaNueva.
  ///
  /// In es, this message translates to:
  /// **'Nueva categoría'**
  String get categoriaNueva;

  /// No description provided for @subcategoriaNueva.
  ///
  /// In es, this message translates to:
  /// **'Nueva subcategoría'**
  String get subcategoriaNueva;

  /// No description provided for @categoriaEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar categoría'**
  String get categoriaEditar;

  /// No description provided for @categoriaNombre.
  ///
  /// In es, this message translates to:
  /// **'Nombre'**
  String get categoriaNombre;

  /// No description provided for @categoriaPadre.
  ///
  /// In es, this message translates to:
  /// **'Categoría principal'**
  String get categoriaPadre;

  /// No description provided for @categoriaPadreNinguna.
  ///
  /// In es, this message translates to:
  /// **'Ninguna (es una categoría principal)'**
  String get categoriaPadreNinguna;

  /// No description provided for @categoriaAgregarSub.
  ///
  /// In es, this message translates to:
  /// **'Agregar subcategoría'**
  String get categoriaAgregarSub;

  /// No description provided for @subcategoriaDe.
  ///
  /// In es, this message translates to:
  /// **'Subcategoría de {nombre}'**
  String subcategoriaDe(String nombre);

  /// No description provided for @categoriaEliminarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar la categoría?'**
  String get categoriaEliminarTitulo;

  /// No description provided for @categoriaEliminarMensaje.
  ///
  /// In es, this message translates to:
  /// **'Si tiene movimientos o subcategorías, se archivará en lugar de eliminarse.'**
  String get categoriaEliminarMensaje;

  /// No description provided for @categoriaEliminada.
  ///
  /// In es, this message translates to:
  /// **'Categoría eliminada'**
  String get categoriaEliminada;

  /// No description provided for @categoriaArchivadaPorUso.
  ///
  /// In es, this message translates to:
  /// **'La categoría está en uso: se archivó en lugar de eliminarse.'**
  String get categoriaArchivadaPorUso;

  /// No description provided for @categoriaArchivada.
  ///
  /// In es, this message translates to:
  /// **'Categoría archivada'**
  String get categoriaArchivada;

  /// No description provided for @categoriaRestaurada.
  ///
  /// In es, this message translates to:
  /// **'Categoría restaurada'**
  String get categoriaRestaurada;

  /// No description provided for @categoriasVaciasTitulo.
  ///
  /// In es, this message translates to:
  /// **'No hay categorías'**
  String get categoriasVaciasTitulo;

  /// No description provided for @categoriasVaciasMensaje.
  ///
  /// In es, this message translates to:
  /// **'Toca «Nueva categoría» para crear la primera.'**
  String get categoriasVaciasMensaje;

  /// No description provided for @movNuevo.
  ///
  /// In es, this message translates to:
  /// **'Nuevo movimiento'**
  String get movNuevo;

  /// No description provided for @movEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar movimiento'**
  String get movEditar;

  /// No description provided for @movGasto.
  ///
  /// In es, this message translates to:
  /// **'Gasto'**
  String get movGasto;

  /// No description provided for @movIngreso.
  ///
  /// In es, this message translates to:
  /// **'Ingreso'**
  String get movIngreso;

  /// No description provided for @movTransferencia.
  ///
  /// In es, this message translates to:
  /// **'Transferencia'**
  String get movTransferencia;

  /// No description provided for @movAjuste.
  ///
  /// In es, this message translates to:
  /// **'Ajuste de saldo'**
  String get movAjuste;

  /// No description provided for @movDividido.
  ///
  /// In es, this message translates to:
  /// **'Dividido'**
  String get movDividido;

  /// No description provided for @movDivididoEn.
  ///
  /// In es, this message translates to:
  /// **'Dividido en {cantidad} categorías'**
  String movDivididoEn(int cantidad);

  /// No description provided for @movCuenta.
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get movCuenta;

  /// No description provided for @movDesde.
  ///
  /// In es, this message translates to:
  /// **'Desde'**
  String get movDesde;

  /// No description provided for @movHacia.
  ///
  /// In es, this message translates to:
  /// **'Hacia'**
  String get movHacia;

  /// No description provided for @movCategoria.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get movCategoria;

  /// No description provided for @movFecha.
  ///
  /// In es, this message translates to:
  /// **'Fecha'**
  String get movFecha;

  /// No description provided for @movNota.
  ///
  /// In es, this message translates to:
  /// **'Nota (opcional)'**
  String get movNota;

  /// No description provided for @movHoy.
  ///
  /// In es, this message translates to:
  /// **'Hoy'**
  String get movHoy;

  /// No description provided for @movAyer.
  ///
  /// In es, this message translates to:
  /// **'Ayer'**
  String get movAyer;

  /// No description provided for @movDividir.
  ///
  /// In es, this message translates to:
  /// **'Dividir en varias categorías'**
  String get movDividir;

  /// No description provided for @movAgregarParte.
  ///
  /// In es, this message translates to:
  /// **'Agregar parte'**
  String get movAgregarParte;

  /// No description provided for @movParteMonto.
  ///
  /// In es, this message translates to:
  /// **'Monto'**
  String get movParteMonto;

  /// No description provided for @movFaltaAsignar.
  ///
  /// In es, this message translates to:
  /// **'Falta asignar {monto}'**
  String movFaltaAsignar(String monto);

  /// No description provided for @movSobraAsignar.
  ///
  /// In es, this message translates to:
  /// **'Sobra {monto}'**
  String movSobraAsignar(String monto);

  /// No description provided for @movTodoAsignado.
  ///
  /// In es, this message translates to:
  /// **'Todo asignado'**
  String get movTodoAsignado;

  /// No description provided for @movGuardado.
  ///
  /// In es, this message translates to:
  /// **'Movimiento guardado'**
  String get movGuardado;

  /// No description provided for @movEliminarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar el movimiento?'**
  String get movEliminarTitulo;

  /// No description provided for @movEliminarMensaje.
  ///
  /// In es, this message translates to:
  /// **'Esta acción no se puede deshacer.'**
  String get movEliminarMensaje;

  /// No description provided for @movEliminado.
  ///
  /// In es, this message translates to:
  /// **'Movimiento eliminado'**
  String get movEliminado;

  /// No description provided for @movSinCuentaDestino.
  ///
  /// In es, this message translates to:
  /// **'Crea otra cuenta para poder hacer transferencias.'**
  String get movSinCuentaDestino;

  /// No description provided for @movVerTodos.
  ///
  /// In es, this message translates to:
  /// **'Ver todos'**
  String get movVerTodos;

  /// No description provided for @movRecientes.
  ///
  /// In es, this message translates to:
  /// **'Últimos movimientos'**
  String get movRecientes;

  /// No description provided for @errMontoNoPositivo.
  ///
  /// In es, this message translates to:
  /// **'Escribe un monto mayor que cero.'**
  String get errMontoNoPositivo;

  /// No description provided for @errFaltaCategoria.
  ///
  /// In es, this message translates to:
  /// **'Elige una categoría.'**
  String get errFaltaCategoria;

  /// No description provided for @errFaltaCuentaDestino.
  ///
  /// In es, this message translates to:
  /// **'Elige la cuenta de destino.'**
  String get errFaltaCuentaDestino;

  /// No description provided for @errMismaCuenta.
  ///
  /// In es, this message translates to:
  /// **'La cuenta de origen y la de destino deben ser distintas.'**
  String get errMismaCuenta;

  /// No description provided for @errPartesNoSuman.
  ///
  /// In es, this message translates to:
  /// **'Las partes deben sumar el monto total.'**
  String get errPartesNoSuman;

  /// No description provided for @errDivisionConUnaParte.
  ///
  /// In es, this message translates to:
  /// **'Divide en al menos 2 partes.'**
  String get errDivisionConUnaParte;

  /// No description provided for @errParteNoPositiva.
  ///
  /// In es, this message translates to:
  /// **'Cada parte debe tener un monto mayor que cero y una categoría.'**
  String get errParteNoPositiva;

  /// No description provided for @errCalculo.
  ///
  /// In es, this message translates to:
  /// **'Revisa la operación: no se puede calcular.'**
  String get errCalculo;

  /// No description provided for @inicioAdministrar.
  ///
  /// In es, this message translates to:
  /// **'Administrar'**
  String get inicioAdministrar;

  /// No description provided for @movBuscar.
  ///
  /// In es, this message translates to:
  /// **'Buscar en notas y categorías'**
  String get movBuscar;

  /// No description provided for @movFiltrar.
  ///
  /// In es, this message translates to:
  /// **'Filtrar'**
  String get movFiltrar;

  /// No description provided for @movCerrarBusqueda.
  ///
  /// In es, this message translates to:
  /// **'Cerrar búsqueda'**
  String get movCerrarBusqueda;

  /// No description provided for @filtrosTitulo.
  ///
  /// In es, this message translates to:
  /// **'Filtros'**
  String get filtrosTitulo;

  /// No description provided for @filtroPeriodo.
  ///
  /// In es, this message translates to:
  /// **'Período'**
  String get filtroPeriodo;

  /// No description provided for @filtroTodo.
  ///
  /// In es, this message translates to:
  /// **'Todo'**
  String get filtroTodo;

  /// No description provided for @filtroEsteMes.
  ///
  /// In es, this message translates to:
  /// **'Este mes'**
  String get filtroEsteMes;

  /// No description provided for @filtroMesAnterior.
  ///
  /// In es, this message translates to:
  /// **'Mes anterior'**
  String get filtroMesAnterior;

  /// No description provided for @filtroEsteAnio.
  ///
  /// In es, this message translates to:
  /// **'Este año'**
  String get filtroEsteAnio;

  /// No description provided for @filtroElegirFechas.
  ///
  /// In es, this message translates to:
  /// **'Elegir fechas'**
  String get filtroElegirFechas;

  /// No description provided for @filtroTipo.
  ///
  /// In es, this message translates to:
  /// **'Tipo'**
  String get filtroTipo;

  /// No description provided for @filtroGastos.
  ///
  /// In es, this message translates to:
  /// **'Gastos'**
  String get filtroGastos;

  /// No description provided for @filtroIngresos.
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get filtroIngresos;

  /// No description provided for @filtroTransferencias.
  ///
  /// In es, this message translates to:
  /// **'Transferencias'**
  String get filtroTransferencias;

  /// No description provided for @filtroAjustes.
  ///
  /// In es, this message translates to:
  /// **'Ajustes de saldo'**
  String get filtroAjustes;

  /// No description provided for @filtroMoneda.
  ///
  /// In es, this message translates to:
  /// **'Moneda'**
  String get filtroMoneda;

  /// No description provided for @filtroCuenta.
  ///
  /// In es, this message translates to:
  /// **'Cuenta'**
  String get filtroCuenta;

  /// No description provided for @filtroCategoria.
  ///
  /// In es, this message translates to:
  /// **'Categoría'**
  String get filtroCategoria;

  /// No description provided for @filtroTodas.
  ///
  /// In es, this message translates to:
  /// **'Todas'**
  String get filtroTodas;

  /// No description provided for @filtroLimpiar.
  ///
  /// In es, this message translates to:
  /// **'Limpiar'**
  String get filtroLimpiar;

  /// No description provided for @filtroVerResultados.
  ///
  /// In es, this message translates to:
  /// **'Ver resultados'**
  String get filtroVerResultados;

  /// No description provided for @filtroQuitar.
  ///
  /// In es, this message translates to:
  /// **'Quitar filtro'**
  String get filtroQuitar;

  /// No description provided for @filtroSinResultadosTitulo.
  ///
  /// In es, this message translates to:
  /// **'Sin resultados'**
  String get filtroSinResultadosTitulo;

  /// No description provided for @filtroSinResultadosMensaje.
  ///
  /// In es, this message translates to:
  /// **'Ningún movimiento coincide con la búsqueda o los filtros.'**
  String get filtroSinResultadosMensaje;

  /// No description provided for @filtroCantidad.
  ///
  /// In es, this message translates to:
  /// **'{cantidad, plural, =1{1 movimiento} other{{cantidad} movimientos}}'**
  String filtroCantidad(int cantidad);

  /// No description provided for @periodoAnterior.
  ///
  /// In es, this message translates to:
  /// **'Período anterior'**
  String get periodoAnterior;

  /// No description provided for @periodoSiguiente.
  ///
  /// In es, this message translates to:
  /// **'Período siguiente'**
  String get periodoSiguiente;

  /// No description provided for @resumenIngresos.
  ///
  /// In es, this message translates to:
  /// **'Ingresos'**
  String get resumenIngresos;

  /// No description provided for @resumenGastos.
  ///
  /// In es, this message translates to:
  /// **'Gastos'**
  String get resumenGastos;

  /// No description provided for @resumenGanancia.
  ///
  /// In es, this message translates to:
  /// **'Ganancia neta'**
  String get resumenGanancia;

  /// No description provided for @guiaPaso.
  ///
  /// In es, this message translates to:
  /// **'Paso {actual} de {total}'**
  String guiaPaso(int actual, int total);

  /// No description provided for @guiaOmitir.
  ///
  /// In es, this message translates to:
  /// **'Omitir guía'**
  String get guiaOmitir;

  /// No description provided for @guiaSiguiente.
  ///
  /// In es, this message translates to:
  /// **'Siguiente'**
  String get guiaSiguiente;

  /// No description provided for @guiaListo.
  ///
  /// In es, this message translates to:
  /// **'¡Listo!'**
  String get guiaListo;

  /// No description provided for @guiaProbar.
  ///
  /// In es, this message translates to:
  /// **'Probar'**
  String get guiaProbar;

  /// No description provided for @guiaBotonTitulo.
  ///
  /// In es, this message translates to:
  /// **'Registra tu primer movimiento'**
  String get guiaBotonTitulo;

  /// No description provided for @guiaBotonTexto.
  ///
  /// In es, this message translates to:
  /// **'Con este botón anotas un gasto, un ingreso o una transferencia. Te mostramos cómo, paso a paso.'**
  String get guiaBotonTexto;

  /// No description provided for @guiaTipoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Elige el tipo'**
  String get guiaTipoTitulo;

  /// No description provided for @guiaTipoTexto.
  ///
  /// In es, this message translates to:
  /// **'¿Gastaste, recibiste dinero o lo moviste entre tus cuentas?'**
  String get guiaTipoTexto;

  /// No description provided for @guiaMontoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Escribe el monto'**
  String get guiaMontoTitulo;

  /// No description provided for @guiaMontoTexto.
  ///
  /// In es, this message translates to:
  /// **'Usa el teclado de abajo. También hace cuentas: si escribes 12+3, se guarda 15.'**
  String get guiaMontoTexto;

  /// No description provided for @guiaCuentaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Elige la cuenta'**
  String get guiaCuentaTitulo;

  /// No description provided for @guiaCuentaTexto.
  ///
  /// In es, this message translates to:
  /// **'De dónde sale el dinero (o adónde llega). La próxima vez aparecerá elegida la última que usaste.'**
  String get guiaCuentaTexto;

  /// No description provided for @guiaCategoriaTitulo.
  ///
  /// In es, this message translates to:
  /// **'Elige la categoría'**
  String get guiaCategoriaTitulo;

  /// No description provided for @guiaCategoriaTexto.
  ///
  /// In es, this message translates to:
  /// **'Así sabrás en qué se va tu dinero. Si una categoría tiene subcategorías, aparecen debajo al tocarla.'**
  String get guiaCategoriaTexto;

  /// No description provided for @guiaGuardarTitulo.
  ///
  /// In es, this message translates to:
  /// **'Guarda'**
  String get guiaGuardarTitulo;

  /// No description provided for @guiaGuardarTexto.
  ///
  /// In es, this message translates to:
  /// **'El saldo de la cuenta se actualiza solo. Puedes editar o borrar el movimiento desde el historial.'**
  String get guiaGuardarTexto;

  /// No description provided for @salirPresionaOtraVez.
  ///
  /// In es, this message translates to:
  /// **'Presiona atrás otra vez para salir'**
  String get salirPresionaOtraVez;

  /// No description provided for @reportesMes.
  ///
  /// In es, this message translates to:
  /// **'Mes'**
  String get reportesMes;

  /// No description provided for @reportesAnio.
  ///
  /// In es, this message translates to:
  /// **'Año'**
  String get reportesAnio;

  /// No description provided for @reportesPorCategoria.
  ///
  /// In es, this message translates to:
  /// **'Por categoría'**
  String get reportesPorCategoria;

  /// No description provided for @reportesIngresosVsGastos.
  ///
  /// In es, this message translates to:
  /// **'Ingresos vs. gastos'**
  String get reportesIngresosVsGastos;

  /// No description provided for @reportesSinGastos.
  ///
  /// In es, this message translates to:
  /// **'No hay gastos en este período.'**
  String get reportesSinGastos;

  /// No description provided for @reportesSinIngresos.
  ///
  /// In es, this message translates to:
  /// **'No hay ingresos en este período.'**
  String get reportesSinIngresos;

  /// No description provided for @reportesSinDatosMeses.
  ///
  /// In es, this message translates to:
  /// **'No hay ingresos ni gastos en estos meses.'**
  String get reportesSinDatosMeses;

  /// No description provided for @reportesTotal.
  ///
  /// In es, this message translates to:
  /// **'Total'**
  String get reportesTotal;

  /// No description provided for @reportesPorcentaje.
  ///
  /// In es, this message translates to:
  /// **'{valor} %'**
  String reportesPorcentaje(String valor);

  /// No description provided for @reportesAyudaCategoria.
  ///
  /// In es, this message translates to:
  /// **'Toca una categoría para ver sus movimientos.'**
  String get reportesAyudaCategoria;

  /// No description provided for @ajustesSeccionDatos.
  ///
  /// In es, this message translates to:
  /// **'Datos'**
  String get ajustesSeccionDatos;

  /// No description provided for @ajustesRespaldo.
  ///
  /// In es, this message translates to:
  /// **'Respaldo y restauración'**
  String get ajustesRespaldo;

  /// No description provided for @ajustesTamanoLetra.
  ///
  /// In es, this message translates to:
  /// **'Tamaño de letra'**
  String get ajustesTamanoLetra;

  /// No description provided for @tamanoPequena.
  ///
  /// In es, this message translates to:
  /// **'Pequeña'**
  String get tamanoPequena;

  /// No description provided for @tamanoNormal.
  ///
  /// In es, this message translates to:
  /// **'Normal'**
  String get tamanoNormal;

  /// No description provided for @tamanoGrande.
  ///
  /// In es, this message translates to:
  /// **'Grande'**
  String get tamanoGrande;

  /// No description provided for @tamanoMuyGrande.
  ///
  /// In es, this message translates to:
  /// **'Muy grande'**
  String get tamanoMuyGrande;

  /// No description provided for @tamanoVistaPrevia.
  ///
  /// In es, this message translates to:
  /// **'Así se verán los textos de la app.'**
  String get tamanoVistaPrevia;

  /// No description provided for @respaldoIntro.
  ///
  /// In es, this message translates to:
  /// **'Tus datos están solo en este teléfono. Si lo pierdes, se daña o desinstalas la app, se pierden. Guarda un respaldo en Google Drive, en tu correo o en tu computadora.'**
  String get respaldoIntro;

  /// No description provided for @respaldoModo.
  ///
  /// In es, this message translates to:
  /// **'Modo de almacenamiento'**
  String get respaldoModo;

  /// No description provided for @respaldoModoLocal.
  ///
  /// In es, this message translates to:
  /// **'Solo en este teléfono'**
  String get respaldoModoLocal;

  /// No description provided for @respaldoModoLocalAyuda.
  ///
  /// In es, this message translates to:
  /// **'Sin recordatorios. Haz un respaldo cuando quieras.'**
  String get respaldoModoLocalAyuda;

  /// No description provided for @respaldoModoConRespaldo.
  ///
  /// In es, this message translates to:
  /// **'Teléfono + respaldo'**
  String get respaldoModoConRespaldo;

  /// No description provided for @respaldoModoConRespaldoAyuda.
  ///
  /// In es, this message translates to:
  /// **'Te recordaremos hacer un respaldo cada semana.'**
  String get respaldoModoConRespaldoAyuda;

  /// No description provided for @respaldoCrear.
  ///
  /// In es, this message translates to:
  /// **'Hacer un respaldo'**
  String get respaldoCrear;

  /// No description provided for @respaldoUltimo.
  ///
  /// In es, this message translates to:
  /// **'Último respaldo: {fecha}'**
  String respaldoUltimo(String fecha);

  /// No description provided for @respaldoNunca.
  ///
  /// In es, this message translates to:
  /// **'Aún no has hecho ningún respaldo.'**
  String get respaldoNunca;

  /// No description provided for @respaldoGuardar.
  ///
  /// In es, this message translates to:
  /// **'Guardar en el teléfono'**
  String get respaldoGuardar;

  /// No description provided for @respaldoCompartir.
  ///
  /// In es, this message translates to:
  /// **'Enviar o compartir'**
  String get respaldoCompartir;

  /// No description provided for @respaldoCompartirAyuda.
  ///
  /// In es, this message translates to:
  /// **'Guárdalo en una carpeta del teléfono o envíalo a Google Drive, a tu correo o a otra persona.'**
  String get respaldoCompartirAyuda;

  /// No description provided for @respaldoGuardado.
  ///
  /// In es, this message translates to:
  /// **'Respaldo guardado'**
  String get respaldoGuardado;

  /// No description provided for @respaldoAsunto.
  ///
  /// In es, this message translates to:
  /// **'Respaldo de Mi Balance'**
  String get respaldoAsunto;

  /// No description provided for @respaldoRestaurarTitulo.
  ///
  /// In es, this message translates to:
  /// **'Restaurar'**
  String get respaldoRestaurarTitulo;

  /// No description provided for @respaldoRestaurarAyuda.
  ///
  /// In es, this message translates to:
  /// **'Recupera tus datos desde un archivo de respaldo. Reemplaza todo lo que hay ahora en este teléfono.'**
  String get respaldoRestaurarAyuda;

  /// No description provided for @respaldoRestaurar.
  ///
  /// In es, this message translates to:
  /// **'Restaurar desde un archivo'**
  String get respaldoRestaurar;

  /// No description provided for @respaldoConfirmarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Restaurar este respaldo?'**
  String get respaldoConfirmarTitulo;

  /// No description provided for @respaldoConfirmarMensaje.
  ///
  /// In es, this message translates to:
  /// **'Respaldo del {fecha}: {movimientos, plural, =1{1 movimiento} other{{movimientos} movimientos}} en {cuentas, plural, =1{1 cuenta} other{{cuentas} cuentas}}.\n\nSe reemplazarán todos los datos actuales de este teléfono. Esto no se puede deshacer.'**
  String respaldoConfirmarMensaje(String fecha, int movimientos, int cuentas);

  /// No description provided for @respaldoRestaurarAccion.
  ///
  /// In es, this message translates to:
  /// **'Restaurar'**
  String get respaldoRestaurarAccion;

  /// No description provided for @respaldoRestaurado.
  ///
  /// In es, this message translates to:
  /// **'Datos restaurados'**
  String get respaldoRestaurado;

  /// No description provided for @respaldoErrorNoEs.
  ///
  /// In es, this message translates to:
  /// **'Ese archivo no es un respaldo de Mi Balance.'**
  String get respaldoErrorNoEs;

  /// No description provided for @respaldoErrorVersion.
  ///
  /// In es, this message translates to:
  /// **'Ese respaldo es de una versión más nueva de la app. Actualízala e inténtalo de nuevo.'**
  String get respaldoErrorVersion;

  /// No description provided for @respaldoErrorDanado.
  ///
  /// In es, this message translates to:
  /// **'El respaldo está dañado o incompleto. No se cambió nada.'**
  String get respaldoErrorDanado;

  /// No description provided for @respaldoErrorArchivo.
  ///
  /// In es, this message translates to:
  /// **'No se pudo leer o guardar el archivo.'**
  String get respaldoErrorArchivo;

  /// No description provided for @recordatorioRespaldoTitulo.
  ///
  /// In es, this message translates to:
  /// **'Haz un respaldo'**
  String get recordatorioRespaldoTitulo;

  /// No description provided for @recordatorioRespaldoNunca.
  ///
  /// In es, this message translates to:
  /// **'Aún no tienes ningún respaldo de tus datos.'**
  String get recordatorioRespaldoNunca;

  /// No description provided for @recordatorioRespaldoDias.
  ///
  /// In es, this message translates to:
  /// **'{dias, plural, =1{Tu último respaldo fue hace 1 día.} other{Tu último respaldo fue hace {dias} días.}}'**
  String recordatorioRespaldoDias(int dias);

  /// No description provided for @recordatorioRespaldar.
  ///
  /// In es, this message translates to:
  /// **'Respaldar'**
  String get recordatorioRespaldar;

  /// No description provided for @recordatorioMasTarde.
  ///
  /// In es, this message translates to:
  /// **'Más tarde'**
  String get recordatorioMasTarde;

  /// No description provided for @aceptar.
  ///
  /// In es, this message translates to:
  /// **'Aceptar'**
  String get aceptar;

  /// No description provided for @errMontoDemasiadoGrande.
  ///
  /// In es, this message translates to:
  /// **'El monto es demasiado grande.'**
  String get errMontoDemasiadoGrande;

  /// No description provided for @teclaEntre.
  ///
  /// In es, this message translates to:
  /// **'entre'**
  String get teclaEntre;

  /// No description provided for @teclaPor.
  ///
  /// In es, this message translates to:
  /// **'por'**
  String get teclaPor;

  /// No description provided for @teclaMenos.
  ///
  /// In es, this message translates to:
  /// **'menos'**
  String get teclaMenos;

  /// No description provided for @teclaMas.
  ///
  /// In es, this message translates to:
  /// **'más'**
  String get teclaMas;

  /// No description provided for @teclaBorrar.
  ///
  /// In es, this message translates to:
  /// **'Borrar'**
  String get teclaBorrar;

  /// No description provided for @teclaBorrarTodo.
  ///
  /// In es, this message translates to:
  /// **'Borrar todo'**
  String get teclaBorrarTodo;

  /// No description provided for @teclaDecimal.
  ///
  /// In es, this message translates to:
  /// **'coma decimal'**
  String get teclaDecimal;

  /// No description provided for @teclaOcultar.
  ///
  /// In es, this message translates to:
  /// **'Ocultar teclado'**
  String get teclaOcultar;

  /// No description provided for @movQuitarParte.
  ///
  /// In es, this message translates to:
  /// **'Quitar parte'**
  String get movQuitarParte;

  /// No description provided for @ajustesMonedas.
  ///
  /// In es, this message translates to:
  /// **'Monedas'**
  String get ajustesMonedas;

  /// No description provided for @monedaNueva.
  ///
  /// In es, this message translates to:
  /// **'Nueva moneda'**
  String get monedaNueva;

  /// No description provided for @monedaEditar.
  ///
  /// In es, this message translates to:
  /// **'Editar moneda'**
  String get monedaEditar;

  /// No description provided for @monedasAyuda.
  ///
  /// In es, this message translates to:
  /// **'Cada cuenta usa una moneda. Los saldos de monedas distintas se muestran por separado y no se convierten.'**
  String get monedasAyuda;

  /// No description provided for @monedaPrincipal.
  ///
  /// In es, this message translates to:
  /// **'Principal'**
  String get monedaPrincipal;

  /// No description provided for @monedaRepetida.
  ///
  /// In es, this message translates to:
  /// **'Ya existe una moneda con el código {codigo}.'**
  String monedaRepetida(String codigo);

  /// No description provided for @monedaAhoraPrincipal.
  ///
  /// In es, this message translates to:
  /// **'{codigo} es ahora la moneda principal.'**
  String monedaAhoraPrincipal(String codigo);

  /// No description provided for @monedaEliminarTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Eliminar moneda?'**
  String get monedaEliminarTitulo;

  /// No description provided for @monedaEliminarMensaje.
  ///
  /// In es, this message translates to:
  /// **'La moneda dejará de aparecer en la lista.'**
  String get monedaEliminarMensaje;

  /// No description provided for @monedaEliminada.
  ///
  /// In es, this message translates to:
  /// **'Moneda eliminada'**
  String get monedaEliminada;

  /// No description provided for @monedaEnUsoNoEliminar.
  ///
  /// In es, this message translates to:
  /// **'No se puede eliminar: es la moneda principal o alguna cuenta la usa.'**
  String get monedaEnUsoNoEliminar;

  /// No description provided for @monedaUsarPrincipal.
  ///
  /// In es, this message translates to:
  /// **'Usar como principal'**
  String get monedaUsarPrincipal;

  /// No description provided for @monedaPrincipalAyuda.
  ///
  /// In es, this message translates to:
  /// **'Es la moneda principal: la de las cuentas nuevas y la que se muestra primero. Cambiar su formato no convierte tus montos.'**
  String get monedaPrincipalAyuda;

  /// No description provided for @monedaAgregar.
  ///
  /// In es, this message translates to:
  /// **'Agregar moneda'**
  String get monedaAgregar;

  /// No description provided for @cuentaMoneda.
  ///
  /// In es, this message translates to:
  /// **'Moneda'**
  String get cuentaMoneda;

  /// No description provided for @cuentaMonedaAyuda.
  ///
  /// In es, this message translates to:
  /// **'Los saldos de monedas distintas no se suman.'**
  String get cuentaMonedaAyuda;

  /// No description provided for @errTransferenciaOtraMoneda.
  ///
  /// In es, this message translates to:
  /// **'Solo puedes transferir entre cuentas de la misma moneda.'**
  String get errTransferenciaOtraMoneda;

  /// No description provided for @movSinCuentaDestinoMoneda.
  ///
  /// In es, this message translates to:
  /// **'No hay otra cuenta en {codigo}. Por ahora solo se transfiere entre cuentas de la misma moneda.'**
  String movSinCuentaDestinoMoneda(String codigo);

  /// No description provided for @cuentaMonedaConTransferencias.
  ///
  /// In es, this message translates to:
  /// **'La moneda no se puede cambiar porque la cuenta tiene transferencias con otras cuentas.'**
  String get cuentaMonedaConTransferencias;

  /// No description provided for @cuentaCambioMonedaTitulo.
  ///
  /// In es, this message translates to:
  /// **'¿Cambiar la moneda?'**
  String get cuentaCambioMonedaTitulo;

  /// No description provided for @cuentaCambioMonedaAviso.
  ///
  /// In es, this message translates to:
  /// **'Solo cambia la moneda de la cuenta: no se aplica ninguna tasa de cambio. El saldo y los movimientos conservan los mismos números (100 {origen} pasan a ser 100 {destino}).'**
  String cuentaCambioMonedaAviso(String origen, String destino);

  /// No description provided for @cuentaCambioMonedaRedondeo.
  ///
  /// In es, this message translates to:
  /// **'Como {destino} usa menos decimales, los céntimos se redondearán.'**
  String cuentaCambioMonedaRedondeo(String destino);

  /// No description provided for @cuentaCambiarMoneda.
  ///
  /// In es, this message translates to:
  /// **'Cambiar moneda'**
  String get cuentaCambiarMoneda;

  /// No description provided for @errMontoMenorQueUnidad.
  ///
  /// In es, this message translates to:
  /// **'No se puede: algún monto quedaría en cero con los decimales de la nueva moneda.'**
  String get errMontoMenorQueUnidad;

  /// No description provided for @cambiar.
  ///
  /// In es, this message translates to:
  /// **'Cambiar'**
  String get cambiar;

  /// No description provided for @monedaElegirPrincipal.
  ///
  /// In es, this message translates to:
  /// **'Moneda principal'**
  String get monedaElegirPrincipal;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
