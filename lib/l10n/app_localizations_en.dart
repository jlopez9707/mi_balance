// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Mi Balance';

  @override
  String get navInicio => 'Home';

  @override
  String get navMovimientos => 'Transactions';

  @override
  String get navReportes => 'Reports';

  @override
  String get navAjustes => 'Settings';

  @override
  String get nuevoMovimiento => 'New';

  @override
  String get proximamente => 'Coming in the next stage';

  @override
  String get inicioVacioTitulo => 'No transactions yet';

  @override
  String get inicioVacioMensaje =>
      'Tap “New” to record your first income or expense.';

  @override
  String get movimientosVacioTitulo => 'Your history is empty';

  @override
  String get movimientosVacioMensaje =>
      'All your income, expenses and transfers will show up here.';

  @override
  String get reportesVacioTitulo => 'No data yet';

  @override
  String get reportesVacioMensaje =>
      'Record a few expenses and you\'ll see where your money goes.';

  @override
  String get ajustesTema => 'Theme';

  @override
  String get temaSistema => 'System';

  @override
  String get temaClaro => 'Light';

  @override
  String get temaOscuro => 'Dark';

  @override
  String get bienvenidaSaltar => 'Skip';

  @override
  String get bienvenidaSiguiente => 'Next';

  @override
  String get bienvenidaEmpezar => 'Get started';

  @override
  String get bienvenida1Titulo => 'Record in seconds';

  @override
  String get bienvenida1Texto =>
      'Log every income or expense in a few taps, without relying on your bank or the internet.';

  @override
  String get bienvenida2Titulo => 'Your data is yours';

  @override
  String get bienvenida2Texto =>
      'Everything stays on your phone. Nothing leaves it unless you decide, and you can back it up to a file.';

  @override
  String get bienvenida3Titulo => 'See where your money goes';

  @override
  String get bienvenida3Texto =>
      'Balance per account, monthly profit and clear charts to make better decisions.';

  @override
  String get configTitulo => 'Initial setup';

  @override
  String configPasoDe(int actual, int total) {
    return 'Step $actual of $total';
  }

  @override
  String get configAtras => 'Back';

  @override
  String get configSiguiente => 'Next';

  @override
  String get configListo => 'Done';

  @override
  String get configError => 'The setup couldn\'t be saved. Please try again.';

  @override
  String get campoObligatorio => 'Required field';

  @override
  String get montoInvalido => 'Invalid amount';

  @override
  String get monedaTitulo => 'Which currency will you use?';

  @override
  String get monedaAyuda => 'You can change the symbol and format later.';

  @override
  String get monedaPersonalizada => 'Other';

  @override
  String get monedaCodigo => 'Code';

  @override
  String get monedaNombre => 'Name';

  @override
  String get monedaSimbolo => 'Symbol';

  @override
  String get monedaDecimales => 'Decimals';

  @override
  String get monedaFormato => 'Number format';

  @override
  String get monedaPosicion => 'Symbol position';

  @override
  String get monedaVistaPrevia => 'This is how your amounts will look';

  @override
  String get monedaVES => 'Venezuelan bolívar';

  @override
  String get monedaUSD => 'US dollar';

  @override
  String get monedaEUR => 'Euro';

  @override
  String get monedaCOP => 'Colombian peso';

  @override
  String get cuentaTitulo => 'Your first account';

  @override
  String get cuentaAyuda =>
      'An account is where you keep money: cash, a bank, a digital wallet…';

  @override
  String get cuentaNombre => 'Account name';

  @override
  String get cuentaTipo => 'Type';

  @override
  String get cuentaSaldoInicial => 'Current balance';

  @override
  String get cuentaSaldoAyuda =>
      'How much do you have in this account today? It can be 0.';

  @override
  String get tipoCuentaEfectivo => 'Cash';

  @override
  String get tipoCuentaBanco => 'Bank';

  @override
  String get tipoCuentaBilleteraDigital => 'Digital wallet';

  @override
  String get tipoCuentaTarjeta => 'Card';

  @override
  String get tipoCuentaCripto => 'Crypto';

  @override
  String get tipoCuentaOtro => 'Other';

  @override
  String get categoriasTitulo => 'Choose your categories';

  @override
  String get categoriasAyuda =>
      'Uncheck the ones you don\'t use. You can edit them or add more later.';

  @override
  String get categoriasGastos => 'Expenses';

  @override
  String get categoriasIngresos => 'Income';

  @override
  String get categoriasMinimo =>
      'Choose at least one expense category and one income category.';

  @override
  String get catComida => 'Food and groceries';

  @override
  String get catTransporte => 'Transport';

  @override
  String get catCasa => 'Home and utilities';

  @override
  String get catSalud => 'Health and pharmacy';

  @override
  String get catEducacion => 'Education';

  @override
  String get catRopa => 'Clothing and personal care';

  @override
  String get catOcio => 'Leisure and outings';

  @override
  String get catTelefono => 'Phone and subscriptions';

  @override
  String get catFamilia => 'Gifts and family';

  @override
  String get catComisiones => 'Bank fees';

  @override
  String get catOtrosGastos => 'Other expenses';

  @override
  String get catSueldo => 'Salary';

  @override
  String get catExtras => 'Side jobs and freelance';

  @override
  String get catVentas => 'Sales';

  @override
  String get catRemesas => 'Gifts and remittances';

  @override
  String get catIntereses => 'Interest and returns';

  @override
  String get catOtrosIngresos => 'Other income';

  @override
  String get libroPersonal => 'Personal';

  @override
  String get ajustesTutorial => 'Show tutorial again';

  @override
  String get monedaUSDT => 'Tether (USDT)';

  @override
  String get monedaBRL => 'Brazilian real';

  @override
  String get monedaCUP => 'Cuban peso';

  @override
  String get monedaMXN => 'Mexican peso';

  @override
  String get monedaARS => 'Argentine peso';

  @override
  String get monedaCLP => 'Chilean peso';

  @override
  String get monedaPEN => 'Peruvian sol';

  @override
  String get ajustesMoneda => 'Currency';

  @override
  String get monedaGuardar => 'Save';

  @override
  String get monedaGuardada => 'Currency updated';

  @override
  String get monedaAvisoSinConversion =>
      'Changing the currency or its format doesn\'t convert your amounts: it only changes how they\'re displayed.';

  @override
  String get monedaDecimalesFijos =>
      'Decimals can\'t be changed after the initial setup.';

  @override
  String get errorGuardar => 'Couldn\'t save. Please try again.';
}
