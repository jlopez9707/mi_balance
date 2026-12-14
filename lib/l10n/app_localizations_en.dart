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
  String get nuevoMovimiento => 'New transaction';

  @override
  String get proximamente => 'Coming in the next stage';

  @override
  String get inicioVacioTitulo => 'No transactions yet';

  @override
  String get inicioVacioMensaje =>
      'Tap the + button to record your first income or expense.';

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
  String get monedaElegir => 'Currency';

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
  String get monedaGuardar => 'Save';

  @override
  String get monedaGuardada => 'Currency updated';

  @override
  String get monedaAvisoSinConversion =>
      'Changing the currency or its format doesn\'t convert your amounts: it only changes how they\'re displayed.';

  @override
  String get monedaDecimalesFijos =>
      'Decimals can\'t be changed because accounts use this currency.';

  @override
  String get errorGuardar => 'Couldn\'t save. Please try again.';

  @override
  String get guardar => 'Save';

  @override
  String get cancelar => 'Cancel';

  @override
  String get eliminar => 'Delete';

  @override
  String get archivar => 'Archive';

  @override
  String get desarchivar => 'Restore';

  @override
  String get icono => 'Icon';

  @override
  String get color => 'Color';

  @override
  String get elegirIcono => 'Choose an icon';

  @override
  String get ajustesCuentas => 'Accounts';

  @override
  String get ajustesCategorias => 'Categories';

  @override
  String get ajustesSeccionOrganizacion => 'Organization';

  @override
  String get ajustesSeccionApariencia => 'Appearance';

  @override
  String get ajustesSeccionAyuda => 'Help';

  @override
  String archivadas(int cantidad) {
    return 'Archived ($cantidad)';
  }

  @override
  String get cuentasNueva => 'New account';

  @override
  String get cuentasEditar => 'Edit account';

  @override
  String get cuentasTotal => 'Total balance';

  @override
  String get cuentaFueraDelTotal => 'Not in total';

  @override
  String get cuentaArchivadaEtiqueta => 'Archived';

  @override
  String get cuentaIncluirEnTotal => 'Include in total balance';

  @override
  String get cuentaIncluirEnTotalAyuda =>
      'Turn it off for accounts you don\'t want to add up, like long-term savings.';

  @override
  String get cuentaSaldoEditarAyuda =>
      'If you change it, a balance adjustment for the difference will be recorded.';

  @override
  String cuentaAjustePrevio(String monto) {
    return 'A $monto adjustment will be recorded.';
  }

  @override
  String get cuentaEliminarTitulo => 'Delete account?';

  @override
  String get cuentaEliminarMensaje =>
      'If it has transactions, it will be archived instead of deleted so you don\'t lose your history.';

  @override
  String get cuentaEliminada => 'Account deleted';

  @override
  String get cuentaArchivadaPorUso =>
      'The account has transactions: it was archived instead of deleted.';

  @override
  String get cuentaArchivada => 'Account archived';

  @override
  String get cuentaRestaurada => 'Account restored';

  @override
  String get categoriaNueva => 'New category';

  @override
  String get subcategoriaNueva => 'New subcategory';

  @override
  String get categoriaEditar => 'Edit category';

  @override
  String get categoriaNombre => 'Name';

  @override
  String get categoriaPadre => 'Parent category';

  @override
  String get categoriaPadreNinguna => 'None (it\'s a main category)';

  @override
  String get categoriaAgregarSub => 'Add subcategory';

  @override
  String subcategoriaDe(String nombre) {
    return 'Subcategory of $nombre';
  }

  @override
  String get categoriaEliminarTitulo => 'Delete category?';

  @override
  String get categoriaEliminarMensaje =>
      'If it has transactions or subcategories, it will be archived instead of deleted.';

  @override
  String get categoriaEliminada => 'Category deleted';

  @override
  String get categoriaArchivadaPorUso =>
      'The category is in use: it was archived instead of deleted.';

  @override
  String get categoriaArchivada => 'Category archived';

  @override
  String get categoriaRestaurada => 'Category restored';

  @override
  String get categoriasVaciasTitulo => 'No categories';

  @override
  String get categoriasVaciasMensaje =>
      'Tap “New category” to create the first one.';

  @override
  String get movNuevo => 'New transaction';

  @override
  String get movEditar => 'Edit transaction';

  @override
  String get movGasto => 'Expense';

  @override
  String get movIngreso => 'Income';

  @override
  String get movTransferencia => 'Transfer';

  @override
  String get movAjuste => 'Balance adjustment';

  @override
  String get movDividido => 'Split';

  @override
  String movDivididoEn(int cantidad) {
    return 'Split into $cantidad categories';
  }

  @override
  String get movCuenta => 'Account';

  @override
  String get movDesde => 'From';

  @override
  String get movHacia => 'To';

  @override
  String get movCategoria => 'Category';

  @override
  String get movFecha => 'Date';

  @override
  String get movNota => 'Note (optional)';

  @override
  String get movHoy => 'Today';

  @override
  String get movAyer => 'Yesterday';

  @override
  String get movDividir => 'Split into several categories';

  @override
  String get movAgregarParte => 'Add part';

  @override
  String get movParteMonto => 'Amount';

  @override
  String movFaltaAsignar(String monto) {
    return '$monto left to assign';
  }

  @override
  String movSobraAsignar(String monto) {
    return '$monto over';
  }

  @override
  String get movTodoAsignado => 'All assigned';

  @override
  String get movGuardado => 'Transaction saved';

  @override
  String get movEliminarTitulo => 'Delete transaction?';

  @override
  String get movEliminarMensaje => 'This can\'t be undone.';

  @override
  String get movEliminado => 'Transaction deleted';

  @override
  String get movSinCuentaDestino => 'Create another account to make transfers.';

  @override
  String get movVerTodos => 'See all';

  @override
  String get movRecientes => 'Recent transactions';

  @override
  String get errMontoNoPositivo => 'Enter an amount greater than zero.';

  @override
  String get errFaltaCategoria => 'Choose a category.';

  @override
  String get errFaltaCuentaDestino => 'Choose the destination account.';

  @override
  String get errMismaCuenta =>
      'Source and destination accounts must be different.';

  @override
  String get errPartesNoSuman => 'The parts must add up to the total amount.';

  @override
  String get errDivisionConUnaParte => 'Split into at least 2 parts.';

  @override
  String get errParteNoPositiva =>
      'Each part needs an amount greater than zero and a category.';

  @override
  String get errCalculo => 'Check the operation: it can\'t be calculated.';

  @override
  String get inicioAdministrar => 'Manage';

  @override
  String get movBuscar => 'Search notes and categories';

  @override
  String get movFiltrar => 'Filter';

  @override
  String get movCerrarBusqueda => 'Close search';

  @override
  String get filtrosTitulo => 'Filters';

  @override
  String get filtroPeriodo => 'Period';

  @override
  String get filtroTodo => 'All time';

  @override
  String get filtroEsteMes => 'This month';

  @override
  String get filtroMesAnterior => 'Last month';

  @override
  String get filtroEsteAnio => 'This year';

  @override
  String get filtroElegirFechas => 'Pick dates';

  @override
  String get filtroTipo => 'Type';

  @override
  String get filtroGastos => 'Expenses';

  @override
  String get filtroIngresos => 'Income';

  @override
  String get filtroTransferencias => 'Transfers';

  @override
  String get filtroAjustes => 'Balance adjustments';

  @override
  String get filtroMoneda => 'Currency';

  @override
  String get filtroCuenta => 'Account';

  @override
  String get filtroCategoria => 'Category';

  @override
  String get filtroTodas => 'All';

  @override
  String get filtroLimpiar => 'Clear';

  @override
  String get filtroVerResultados => 'Show results';

  @override
  String get filtroQuitar => 'Remove filter';

  @override
  String get filtroSinResultadosTitulo => 'No results';

  @override
  String get filtroSinResultadosMensaje =>
      'No transactions match your search or filters.';

  @override
  String filtroCantidad(int cantidad) {
    String _temp0 = intl.Intl.pluralLogic(
      cantidad,
      locale: localeName,
      other: '$cantidad transactions',
      one: '1 transaction',
    );
    return '$_temp0';
  }

  @override
  String get periodoAnterior => 'Previous period';

  @override
  String get periodoSiguiente => 'Next period';

  @override
  String get resumenIngresos => 'Income';

  @override
  String get resumenGastos => 'Expenses';

  @override
  String get resumenGanancia => 'Net profit';

  @override
  String guiaPaso(int actual, int total) {
    return 'Step $actual of $total';
  }

  @override
  String get guiaOmitir => 'Skip guide';

  @override
  String get guiaSiguiente => 'Next';

  @override
  String get guiaListo => 'Done!';

  @override
  String get guiaProbar => 'Try it';

  @override
  String get guiaBotonTitulo => 'Record your first transaction';

  @override
  String get guiaBotonTexto =>
      'Use this button to record an expense, an income or a transfer. We\'ll show you how, step by step.';

  @override
  String get guiaTipoTitulo => 'Choose the type';

  @override
  String get guiaTipoTexto =>
      'Did you spend, receive money or move it between your accounts?';

  @override
  String get guiaMontoTitulo => 'Enter the amount';

  @override
  String get guiaMontoTexto =>
      'Use the keypad below. It also does math: type 12+3 and 15 is saved.';

  @override
  String get guiaCuentaTitulo => 'Choose the account';

  @override
  String get guiaCuentaTexto =>
      'Where the money comes from (or goes to). Next time, the last one you used will be selected.';

  @override
  String get guiaCategoriaTitulo => 'Choose the category';

  @override
  String get guiaCategoriaTexto =>
      'This shows where your money goes. If a category has subcategories, they appear below when you tap it.';

  @override
  String get guiaGuardarTitulo => 'Save';

  @override
  String get guiaGuardarTexto =>
      'The account balance updates by itself. You can edit or delete the transaction from the history.';

  @override
  String get salirPresionaOtraVez => 'Press back again to exit';

  @override
  String get reportesMes => 'Month';

  @override
  String get reportesAnio => 'Year';

  @override
  String get reportesPorCategoria => 'By category';

  @override
  String get reportesIngresosVsGastos => 'Income vs. expenses';

  @override
  String get reportesSinGastos => 'No expenses in this period.';

  @override
  String get reportesSinIngresos => 'No income in this period.';

  @override
  String get reportesSinDatosMeses => 'No income or expenses in these months.';

  @override
  String get reportesTotal => 'Total';

  @override
  String reportesPorcentaje(String valor) {
    return '$valor%';
  }

  @override
  String get reportesAyudaCategoria =>
      'Tap a category to see its transactions.';

  @override
  String get ajustesSeccionDatos => 'Data';

  @override
  String get ajustesRespaldo => 'Backup and restore';

  @override
  String get ajustesTamanoLetra => 'Text size';

  @override
  String get tamanoPequena => 'Small';

  @override
  String get tamanoNormal => 'Normal';

  @override
  String get tamanoGrande => 'Large';

  @override
  String get tamanoMuyGrande => 'Extra large';

  @override
  String get tamanoVistaPrevia => 'This is how the app\'s text will look.';

  @override
  String get respaldoIntro =>
      'Your data is only on this phone. If you lose it, it breaks or you uninstall the app, the data is lost. Keep a backup in Google Drive, your email or your computer.';

  @override
  String get respaldoModo => 'Storage mode';

  @override
  String get respaldoModoLocal => 'This phone only';

  @override
  String get respaldoModoLocalAyuda =>
      'No reminders. Back up whenever you want.';

  @override
  String get respaldoModoConRespaldo => 'Phone + backup';

  @override
  String get respaldoModoConRespaldoAyuda =>
      'We\'ll remind you to back up every week.';

  @override
  String get respaldoCrear => 'Make a backup';

  @override
  String respaldoUltimo(String fecha) {
    return 'Last backup: $fecha';
  }

  @override
  String get respaldoNunca => 'You haven\'t made any backup yet.';

  @override
  String get respaldoGuardar => 'Save to phone';

  @override
  String get respaldoCompartir => 'Send or share';

  @override
  String get respaldoCompartirAyuda =>
      'Save it to a folder on your phone or send it to Google Drive, your email or someone else.';

  @override
  String get respaldoGuardado => 'Backup saved';

  @override
  String get respaldoAsunto => 'Mi Balance backup';

  @override
  String get respaldoRestaurarTitulo => 'Restore';

  @override
  String get respaldoRestaurarAyuda =>
      'Recover your data from a backup file. It replaces everything currently on this phone.';

  @override
  String get respaldoRestaurar => 'Restore from a file';

  @override
  String get respaldoConfirmarTitulo => 'Restore this backup?';

  @override
  String respaldoConfirmarMensaje(String fecha, int movimientos, int cuentas) {
    String _temp0 = intl.Intl.pluralLogic(
      movimientos,
      locale: localeName,
      other: '$movimientos transactions',
      one: '1 transaction',
    );
    String _temp1 = intl.Intl.pluralLogic(
      cuentas,
      locale: localeName,
      other: '$cuentas accounts',
      one: '1 account',
    );
    return 'Backup from $fecha: $_temp0 in $_temp1.\n\nAll current data on this phone will be replaced. This can\'t be undone.';
  }

  @override
  String get respaldoRestaurarAccion => 'Restore';

  @override
  String get respaldoRestaurado => 'Data restored';

  @override
  String get respaldoErrorNoEs => 'That file isn\'t a Mi Balance backup.';

  @override
  String get respaldoErrorVersion =>
      'That backup is from a newer version of the app. Update it and try again.';

  @override
  String get respaldoErrorDanado =>
      'The backup is damaged or incomplete. Nothing was changed.';

  @override
  String get respaldoErrorArchivo => 'The file couldn\'t be read or saved.';

  @override
  String get recordatorioRespaldoTitulo => 'Make a backup';

  @override
  String get recordatorioRespaldoNunca =>
      'You don\'t have any backup of your data yet.';

  @override
  String recordatorioRespaldoDias(int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: 'Your last backup was $dias days ago.',
      one: 'Your last backup was 1 day ago.',
    );
    return '$_temp0';
  }

  @override
  String get recordatorioRespaldar => 'Back up';

  @override
  String get recordatorioMasTarde => 'Later';

  @override
  String get aceptar => 'OK';

  @override
  String get errMontoDemasiadoGrande => 'The amount is too large.';

  @override
  String get teclaEntre => 'divided by';

  @override
  String get teclaPor => 'times';

  @override
  String get teclaMenos => 'minus';

  @override
  String get teclaMas => 'plus';

  @override
  String get teclaBorrar => 'Delete';

  @override
  String get teclaBorrarTodo => 'Clear all';

  @override
  String get teclaDecimal => 'decimal point';

  @override
  String get teclaOcultar => 'Hide keypad';

  @override
  String get movQuitarParte => 'Remove part';

  @override
  String get ajustesMonedas => 'Currencies';

  @override
  String get monedaNueva => 'New currency';

  @override
  String get monedaEditar => 'Edit currency';

  @override
  String get monedasAyuda =>
      'Each account uses one currency. Balances in different currencies are shown separately and are not converted.';

  @override
  String get monedaPrincipal => 'Main';

  @override
  String monedaRepetida(String codigo) {
    return 'A currency with code $codigo already exists.';
  }

  @override
  String monedaAhoraPrincipal(String codigo) {
    return '$codigo is now the main currency.';
  }

  @override
  String get monedaEliminarTitulo => 'Delete currency?';

  @override
  String get monedaEliminarMensaje =>
      'The currency will no longer appear in the list.';

  @override
  String get monedaEliminada => 'Currency deleted';

  @override
  String get monedaEnUsoNoEliminar =>
      'It can\'t be deleted: it\'s the main currency or an account uses it.';

  @override
  String get monedaUsarPrincipal => 'Use as main';

  @override
  String get monedaPrincipalAyuda =>
      'This is the main currency: used for new accounts and shown first. Changing its format doesn\'t convert your amounts.';

  @override
  String get monedaAgregar => 'Add currency';

  @override
  String get cuentaMoneda => 'Currency';

  @override
  String get cuentaMonedaAyuda =>
      'Balances in different currencies are not added together.';

  @override
  String get errTransferenciaOtraMoneda =>
      'You can only transfer between accounts in the same currency.';

  @override
  String movSinCuentaDestinoMoneda(String codigo) {
    return 'There\'s no other account in $codigo. For now, transfers are only between accounts in the same currency.';
  }

  @override
  String get cuentaMonedaConTransferencias =>
      'The currency can\'t be changed because the account has transfers with other accounts.';

  @override
  String get cuentaCambioMonedaTitulo => 'Change currency?';

  @override
  String cuentaCambioMonedaAviso(String origen, String destino) {
    return 'Only the account\'s currency changes: no exchange rate is applied. The balance and transactions keep the same numbers (100 $origen become 100 $destino).';
  }

  @override
  String cuentaCambioMonedaRedondeo(String destino) {
    return 'Since $destino uses fewer decimals, cents will be rounded.';
  }

  @override
  String get cuentaCambiarMoneda => 'Change currency';

  @override
  String get errMontoMenorQueUnidad =>
      'Not possible: some amount would become zero with the new currency\'s decimals.';

  @override
  String get cambiar => 'Change';

  @override
  String get monedaElegirPrincipal => 'Main currency';
}
