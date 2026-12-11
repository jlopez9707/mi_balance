// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'Mi Balance';

  @override
  String get navInicio => 'Inicio';

  @override
  String get navMovimientos => 'Movimientos';

  @override
  String get navReportes => 'Reportes';

  @override
  String get navAjustes => 'Ajustes';

  @override
  String get nuevoMovimiento => 'Nuevo';

  @override
  String get proximamente => 'Disponible en la próxima etapa';

  @override
  String get inicioVacioTitulo => 'Aún no hay movimientos';

  @override
  String get inicioVacioMensaje =>
      'Toca «Nuevo» para registrar tu primer ingreso o gasto.';

  @override
  String get movimientosVacioTitulo => 'Tu historial está vacío';

  @override
  String get movimientosVacioMensaje =>
      'Aquí verás todos tus ingresos, gastos y transferencias.';

  @override
  String get reportesVacioTitulo => 'Sin datos todavía';

  @override
  String get reportesVacioMensaje =>
      'Registra algunos gastos y aquí verás en qué se va tu dinero.';

  @override
  String get ajustesTema => 'Tema';

  @override
  String get temaSistema => 'Sistema';

  @override
  String get temaClaro => 'Claro';

  @override
  String get temaOscuro => 'Oscuro';

  @override
  String get bienvenidaSaltar => 'Saltar';

  @override
  String get bienvenidaSiguiente => 'Siguiente';

  @override
  String get bienvenidaEmpezar => 'Empezar';

  @override
  String get bienvenida1Titulo => 'Registra en segundos';

  @override
  String get bienvenida1Texto =>
      'Anota cada ingreso o gasto con pocos toques, sin depender del banco ni de internet.';

  @override
  String get bienvenida2Titulo => 'Tus datos son tuyos';

  @override
  String get bienvenida2Texto =>
      'Todo se guarda en tu teléfono. Nada sale de él sin que tú lo decidas, y puedes respaldarlo en un archivo.';

  @override
  String get bienvenida3Titulo => 'Mira a dónde va tu dinero';

  @override
  String get bienvenida3Texto =>
      'Saldo de cada cuenta, ganancia del mes y gráficos claros para decidir mejor.';

  @override
  String get configTitulo => 'Configuración inicial';

  @override
  String configPasoDe(int actual, int total) {
    return 'Paso $actual de $total';
  }

  @override
  String get configAtras => 'Atrás';

  @override
  String get configSiguiente => 'Siguiente';

  @override
  String get configListo => 'Listo';

  @override
  String get configError =>
      'No se pudo guardar la configuración. Intenta de nuevo.';

  @override
  String get campoObligatorio => 'Campo obligatorio';

  @override
  String get montoInvalido => 'Monto no válido';

  @override
  String get monedaTitulo => '¿Con qué moneda vas a trabajar?';

  @override
  String get monedaAyuda =>
      'Podrás cambiar el símbolo y el formato más adelante.';

  @override
  String get monedaPersonalizada => 'Otra';

  @override
  String get monedaCodigo => 'Código';

  @override
  String get monedaNombre => 'Nombre';

  @override
  String get monedaSimbolo => 'Símbolo';

  @override
  String get monedaDecimales => 'Decimales';

  @override
  String get monedaFormato => 'Formato de números';

  @override
  String get monedaPosicion => 'Posición del símbolo';

  @override
  String get monedaVistaPrevia => 'Así se verán tus montos';

  @override
  String get monedaVES => 'Bolívar';

  @override
  String get monedaUSD => 'Dólar estadounidense';

  @override
  String get monedaEUR => 'Euro';

  @override
  String get monedaCOP => 'Peso colombiano';

  @override
  String get cuentaTitulo => 'Tu primera cuenta';

  @override
  String get cuentaAyuda =>
      'Una cuenta es donde tienes dinero: efectivo, un banco, una billetera digital…';

  @override
  String get cuentaNombre => 'Nombre de la cuenta';

  @override
  String get cuentaTipo => 'Tipo';

  @override
  String get cuentaSaldoInicial => 'Saldo actual';

  @override
  String get cuentaSaldoAyuda =>
      '¿Cuánto tienes hoy en esta cuenta? Puede ser 0.';

  @override
  String get tipoCuentaEfectivo => 'Efectivo';

  @override
  String get tipoCuentaBanco => 'Banco';

  @override
  String get tipoCuentaBilleteraDigital => 'Billetera digital';

  @override
  String get tipoCuentaTarjeta => 'Tarjeta';

  @override
  String get tipoCuentaCripto => 'Cripto';

  @override
  String get tipoCuentaOtro => 'Otro';

  @override
  String get categoriasTitulo => 'Elige tus categorías';

  @override
  String get categoriasAyuda =>
      'Desmarca las que no uses. Podrás editarlas o crear más después.';

  @override
  String get categoriasGastos => 'Gastos';

  @override
  String get categoriasIngresos => 'Ingresos';

  @override
  String get categoriasMinimo =>
      'Elige al menos una categoría de gastos y una de ingresos.';

  @override
  String get catComida => 'Comida y mercado';

  @override
  String get catTransporte => 'Transporte';

  @override
  String get catCasa => 'Casa y servicios';

  @override
  String get catSalud => 'Salud y farmacia';

  @override
  String get catEducacion => 'Educación';

  @override
  String get catRopa => 'Ropa y cuidado personal';

  @override
  String get catOcio => 'Ocio y salidas';

  @override
  String get catTelefono => 'Teléfono y suscripciones';

  @override
  String get catFamilia => 'Regalos y familia';

  @override
  String get catComisiones => 'Comisiones bancarias';

  @override
  String get catOtrosGastos => 'Otros gastos';

  @override
  String get catSueldo => 'Sueldo';

  @override
  String get catExtras => 'Trabajos extra y freelance';

  @override
  String get catVentas => 'Ventas';

  @override
  String get catRemesas => 'Regalos y remesas';

  @override
  String get catIntereses => 'Intereses y rendimientos';

  @override
  String get catOtrosIngresos => 'Otros ingresos';

  @override
  String get libroPersonal => 'Personal';

  @override
  String get ajustesTutorial => 'Ver tutorial de nuevo';

  @override
  String get monedaUSDT => 'Tether (USDT)';

  @override
  String get monedaBRL => 'Real brasileño';

  @override
  String get monedaCUP => 'Peso cubano';

  @override
  String get monedaMXN => 'Peso mexicano';

  @override
  String get monedaARS => 'Peso argentino';

  @override
  String get monedaCLP => 'Peso chileno';

  @override
  String get monedaPEN => 'Sol peruano';

  @override
  String get ajustesMoneda => 'Moneda';

  @override
  String get monedaGuardar => 'Guardar';

  @override
  String get monedaGuardada => 'Moneda actualizada';

  @override
  String get monedaAvisoSinConversion =>
      'Cambiar la moneda o su formato no convierte tus montos: solo cambia cómo se muestran.';

  @override
  String get monedaDecimalesFijos =>
      'Los decimales no se pueden cambiar después de la configuración inicial.';

  @override
  String get errorGuardar => 'No se pudo guardar. Intenta de nuevo.';
}
