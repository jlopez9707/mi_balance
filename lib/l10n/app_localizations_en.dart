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
}
