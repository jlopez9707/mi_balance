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
}
