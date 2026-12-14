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
  String get nuevoMovimiento => 'Nuevo movimiento';

  @override
  String get proximamente => 'Disponible en la próxima etapa';

  @override
  String get inicioVacioTitulo => 'Aún no hay movimientos';

  @override
  String get inicioVacioMensaje =>
      'Toca el botón + para registrar tu primer ingreso o gasto.';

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
  String get monedaElegir => 'Moneda';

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
  String get monedaGuardar => 'Guardar';

  @override
  String get monedaGuardada => 'Moneda actualizada';

  @override
  String get monedaAvisoSinConversion =>
      'Cambiar la moneda o su formato no convierte tus montos: solo cambia cómo se muestran.';

  @override
  String get monedaDecimalesFijos =>
      'Los decimales no se pueden cambiar porque hay cuentas en esta moneda.';

  @override
  String get errorGuardar => 'No se pudo guardar. Intenta de nuevo.';

  @override
  String get guardar => 'Guardar';

  @override
  String get cancelar => 'Cancelar';

  @override
  String get eliminar => 'Eliminar';

  @override
  String get archivar => 'Archivar';

  @override
  String get desarchivar => 'Restaurar';

  @override
  String get icono => 'Icono';

  @override
  String get color => 'Color';

  @override
  String get elegirIcono => 'Elige un icono';

  @override
  String get ajustesCuentas => 'Cuentas';

  @override
  String get ajustesCategorias => 'Categorías';

  @override
  String get ajustesSeccionOrganizacion => 'Organización';

  @override
  String get ajustesSeccionApariencia => 'Apariencia';

  @override
  String get ajustesSeccionAyuda => 'Ayuda';

  @override
  String archivadas(int cantidad) {
    return 'Archivadas ($cantidad)';
  }

  @override
  String get cuentasNueva => 'Nueva cuenta';

  @override
  String get cuentasEditar => 'Editar cuenta';

  @override
  String get cuentasTotal => 'Saldo total';

  @override
  String get cuentaFueraDelTotal => 'Fuera del total';

  @override
  String get cuentaArchivadaEtiqueta => 'Archivada';

  @override
  String get cuentaIncluirEnTotal => 'Incluir en el saldo total';

  @override
  String get cuentaIncluirEnTotalAyuda =>
      'Desactívalo para cuentas que no quieres sumar, como ahorros a largo plazo.';

  @override
  String get cuentaSaldoEditarAyuda =>
      'Si lo cambias, se registrará un ajuste de saldo por la diferencia.';

  @override
  String cuentaAjustePrevio(String monto) {
    return 'Se registrará un ajuste de $monto.';
  }

  @override
  String get cuentaEliminarTitulo => '¿Eliminar la cuenta?';

  @override
  String get cuentaEliminarMensaje =>
      'Si tiene movimientos, se archivará en lugar de eliminarse para no perder tu historial.';

  @override
  String get cuentaEliminada => 'Cuenta eliminada';

  @override
  String get cuentaArchivadaPorUso =>
      'La cuenta tiene movimientos: se archivó en lugar de eliminarse.';

  @override
  String get cuentaArchivada => 'Cuenta archivada';

  @override
  String get cuentaRestaurada => 'Cuenta restaurada';

  @override
  String get categoriaNueva => 'Nueva categoría';

  @override
  String get subcategoriaNueva => 'Nueva subcategoría';

  @override
  String get categoriaEditar => 'Editar categoría';

  @override
  String get categoriaNombre => 'Nombre';

  @override
  String get categoriaPadre => 'Categoría principal';

  @override
  String get categoriaPadreNinguna => 'Ninguna (es una categoría principal)';

  @override
  String get categoriaAgregarSub => 'Agregar subcategoría';

  @override
  String subcategoriaDe(String nombre) {
    return 'Subcategoría de $nombre';
  }

  @override
  String get categoriaEliminarTitulo => '¿Eliminar la categoría?';

  @override
  String get categoriaEliminarMensaje =>
      'Si tiene movimientos o subcategorías, se archivará en lugar de eliminarse.';

  @override
  String get categoriaEliminada => 'Categoría eliminada';

  @override
  String get categoriaArchivadaPorUso =>
      'La categoría está en uso: se archivó en lugar de eliminarse.';

  @override
  String get categoriaArchivada => 'Categoría archivada';

  @override
  String get categoriaRestaurada => 'Categoría restaurada';

  @override
  String get categoriasVaciasTitulo => 'No hay categorías';

  @override
  String get categoriasVaciasMensaje =>
      'Toca «Nueva categoría» para crear la primera.';

  @override
  String get movNuevo => 'Nuevo movimiento';

  @override
  String get movEditar => 'Editar movimiento';

  @override
  String get movGasto => 'Gasto';

  @override
  String get movIngreso => 'Ingreso';

  @override
  String get movTransferencia => 'Transferencia';

  @override
  String get movAjuste => 'Ajuste de saldo';

  @override
  String get movDividido => 'Dividido';

  @override
  String movDivididoEn(int cantidad) {
    return 'Dividido en $cantidad categorías';
  }

  @override
  String get movCuenta => 'Cuenta';

  @override
  String get movDesde => 'Desde';

  @override
  String get movHacia => 'Hacia';

  @override
  String get movCategoria => 'Categoría';

  @override
  String get movFecha => 'Fecha';

  @override
  String get movNota => 'Nota (opcional)';

  @override
  String get movHoy => 'Hoy';

  @override
  String get movAyer => 'Ayer';

  @override
  String get movDividir => 'Dividir en varias categorías';

  @override
  String get movAgregarParte => 'Agregar parte';

  @override
  String get movParteMonto => 'Monto';

  @override
  String movFaltaAsignar(String monto) {
    return 'Falta asignar $monto';
  }

  @override
  String movSobraAsignar(String monto) {
    return 'Sobra $monto';
  }

  @override
  String get movTodoAsignado => 'Todo asignado';

  @override
  String get movGuardado => 'Movimiento guardado';

  @override
  String get movEliminarTitulo => '¿Eliminar el movimiento?';

  @override
  String get movEliminarMensaje => 'Esta acción no se puede deshacer.';

  @override
  String get movEliminado => 'Movimiento eliminado';

  @override
  String get movSinCuentaDestino =>
      'Crea otra cuenta para poder hacer transferencias.';

  @override
  String get movVerTodos => 'Ver todos';

  @override
  String get movRecientes => 'Últimos movimientos';

  @override
  String get errMontoNoPositivo => 'Escribe un monto mayor que cero.';

  @override
  String get errFaltaCategoria => 'Elige una categoría.';

  @override
  String get errFaltaCuentaDestino => 'Elige la cuenta de destino.';

  @override
  String get errMismaCuenta =>
      'La cuenta de origen y la de destino deben ser distintas.';

  @override
  String get errPartesNoSuman => 'Las partes deben sumar el monto total.';

  @override
  String get errDivisionConUnaParte => 'Divide en al menos 2 partes.';

  @override
  String get errParteNoPositiva =>
      'Cada parte debe tener un monto mayor que cero y una categoría.';

  @override
  String get errCalculo => 'Revisa la operación: no se puede calcular.';

  @override
  String get inicioAdministrar => 'Administrar';

  @override
  String get movBuscar => 'Buscar en notas y categorías';

  @override
  String get movFiltrar => 'Filtrar';

  @override
  String get movCerrarBusqueda => 'Cerrar búsqueda';

  @override
  String get filtrosTitulo => 'Filtros';

  @override
  String get filtroPeriodo => 'Período';

  @override
  String get filtroTodo => 'Todo';

  @override
  String get filtroEsteMes => 'Este mes';

  @override
  String get filtroMesAnterior => 'Mes anterior';

  @override
  String get filtroEsteAnio => 'Este año';

  @override
  String get filtroElegirFechas => 'Elegir fechas';

  @override
  String get filtroTipo => 'Tipo';

  @override
  String get filtroGastos => 'Gastos';

  @override
  String get filtroIngresos => 'Ingresos';

  @override
  String get filtroTransferencias => 'Transferencias';

  @override
  String get filtroAjustes => 'Ajustes de saldo';

  @override
  String get filtroMoneda => 'Moneda';

  @override
  String get filtroCuenta => 'Cuenta';

  @override
  String get filtroCategoria => 'Categoría';

  @override
  String get filtroTodas => 'Todas';

  @override
  String get filtroLimpiar => 'Limpiar';

  @override
  String get filtroVerResultados => 'Ver resultados';

  @override
  String get filtroQuitar => 'Quitar filtro';

  @override
  String get filtroSinResultadosTitulo => 'Sin resultados';

  @override
  String get filtroSinResultadosMensaje =>
      'Ningún movimiento coincide con la búsqueda o los filtros.';

  @override
  String filtroCantidad(int cantidad) {
    String _temp0 = intl.Intl.pluralLogic(
      cantidad,
      locale: localeName,
      other: '$cantidad movimientos',
      one: '1 movimiento',
    );
    return '$_temp0';
  }

  @override
  String get periodoAnterior => 'Período anterior';

  @override
  String get periodoSiguiente => 'Período siguiente';

  @override
  String get resumenIngresos => 'Ingresos';

  @override
  String get resumenGastos => 'Gastos';

  @override
  String get resumenGanancia => 'Ganancia neta';

  @override
  String guiaPaso(int actual, int total) {
    return 'Paso $actual de $total';
  }

  @override
  String get guiaOmitir => 'Omitir guía';

  @override
  String get guiaSiguiente => 'Siguiente';

  @override
  String get guiaListo => '¡Listo!';

  @override
  String get guiaProbar => 'Probar';

  @override
  String get guiaBotonTitulo => 'Registra tu primer movimiento';

  @override
  String get guiaBotonTexto =>
      'Con este botón anotas un gasto, un ingreso o una transferencia. Te mostramos cómo, paso a paso.';

  @override
  String get guiaTipoTitulo => 'Elige el tipo';

  @override
  String get guiaTipoTexto =>
      '¿Gastaste, recibiste dinero o lo moviste entre tus cuentas?';

  @override
  String get guiaMontoTitulo => 'Escribe el monto';

  @override
  String get guiaMontoTexto =>
      'Usa el teclado de abajo. También hace cuentas: si escribes 12+3, se guarda 15.';

  @override
  String get guiaCuentaTitulo => 'Elige la cuenta';

  @override
  String get guiaCuentaTexto =>
      'De dónde sale el dinero (o adónde llega). La próxima vez aparecerá elegida la última que usaste.';

  @override
  String get guiaCategoriaTitulo => 'Elige la categoría';

  @override
  String get guiaCategoriaTexto =>
      'Así sabrás en qué se va tu dinero. Si una categoría tiene subcategorías, aparecen debajo al tocarla.';

  @override
  String get guiaGuardarTitulo => 'Guarda';

  @override
  String get guiaGuardarTexto =>
      'El saldo de la cuenta se actualiza solo. Puedes editar o borrar el movimiento desde el historial.';

  @override
  String get salirPresionaOtraVez => 'Presiona atrás otra vez para salir';

  @override
  String get reportesMes => 'Mes';

  @override
  String get reportesAnio => 'Año';

  @override
  String get reportesPorCategoria => 'Por categoría';

  @override
  String get reportesIngresosVsGastos => 'Ingresos vs. gastos';

  @override
  String get reportesSinGastos => 'No hay gastos en este período.';

  @override
  String get reportesSinIngresos => 'No hay ingresos en este período.';

  @override
  String get reportesSinDatosMeses =>
      'No hay ingresos ni gastos en estos meses.';

  @override
  String get reportesTotal => 'Total';

  @override
  String reportesPorcentaje(String valor) {
    return '$valor %';
  }

  @override
  String get reportesAyudaCategoria =>
      'Toca una categoría para ver sus movimientos.';

  @override
  String get ajustesSeccionDatos => 'Datos';

  @override
  String get ajustesRespaldo => 'Respaldo y restauración';

  @override
  String get ajustesTamanoLetra => 'Tamaño de letra';

  @override
  String get tamanoPequena => 'Pequeña';

  @override
  String get tamanoNormal => 'Normal';

  @override
  String get tamanoGrande => 'Grande';

  @override
  String get tamanoMuyGrande => 'Muy grande';

  @override
  String get tamanoVistaPrevia => 'Así se verán los textos de la app.';

  @override
  String get respaldoIntro =>
      'Tus datos están solo en este teléfono. Si lo pierdes, se daña o desinstalas la app, se pierden. Guarda un respaldo en Google Drive, en tu correo o en tu computadora.';

  @override
  String get respaldoModo => 'Modo de almacenamiento';

  @override
  String get respaldoModoLocal => 'Solo en este teléfono';

  @override
  String get respaldoModoLocalAyuda =>
      'Sin recordatorios. Haz un respaldo cuando quieras.';

  @override
  String get respaldoModoConRespaldo => 'Teléfono + respaldo';

  @override
  String get respaldoModoConRespaldoAyuda =>
      'Te recordaremos hacer un respaldo cada semana.';

  @override
  String get respaldoCrear => 'Hacer un respaldo';

  @override
  String respaldoUltimo(String fecha) {
    return 'Último respaldo: $fecha';
  }

  @override
  String get respaldoNunca => 'Aún no has hecho ningún respaldo.';

  @override
  String get respaldoGuardar => 'Guardar en el teléfono';

  @override
  String get respaldoCompartir => 'Enviar o compartir';

  @override
  String get respaldoCompartirAyuda =>
      'Guárdalo en una carpeta del teléfono o envíalo a Google Drive, a tu correo o a otra persona.';

  @override
  String get respaldoGuardado => 'Respaldo guardado';

  @override
  String get respaldoAsunto => 'Respaldo de Mi Balance';

  @override
  String get respaldoRestaurarTitulo => 'Restaurar';

  @override
  String get respaldoRestaurarAyuda =>
      'Recupera tus datos desde un archivo de respaldo. Reemplaza todo lo que hay ahora en este teléfono.';

  @override
  String get respaldoRestaurar => 'Restaurar desde un archivo';

  @override
  String get respaldoConfirmarTitulo => '¿Restaurar este respaldo?';

  @override
  String respaldoConfirmarMensaje(String fecha, int movimientos, int cuentas) {
    String _temp0 = intl.Intl.pluralLogic(
      movimientos,
      locale: localeName,
      other: '$movimientos movimientos',
      one: '1 movimiento',
    );
    String _temp1 = intl.Intl.pluralLogic(
      cuentas,
      locale: localeName,
      other: '$cuentas cuentas',
      one: '1 cuenta',
    );
    return 'Respaldo del $fecha: $_temp0 en $_temp1.\n\nSe reemplazarán todos los datos actuales de este teléfono. Esto no se puede deshacer.';
  }

  @override
  String get respaldoRestaurarAccion => 'Restaurar';

  @override
  String get respaldoRestaurado => 'Datos restaurados';

  @override
  String get respaldoErrorNoEs =>
      'Ese archivo no es un respaldo de Mi Balance.';

  @override
  String get respaldoErrorVersion =>
      'Ese respaldo es de una versión más nueva de la app. Actualízala e inténtalo de nuevo.';

  @override
  String get respaldoErrorDanado =>
      'El respaldo está dañado o incompleto. No se cambió nada.';

  @override
  String get respaldoErrorArchivo => 'No se pudo leer o guardar el archivo.';

  @override
  String get recordatorioRespaldoTitulo => 'Haz un respaldo';

  @override
  String get recordatorioRespaldoNunca =>
      'Aún no tienes ningún respaldo de tus datos.';

  @override
  String recordatorioRespaldoDias(int dias) {
    String _temp0 = intl.Intl.pluralLogic(
      dias,
      locale: localeName,
      other: 'Tu último respaldo fue hace $dias días.',
      one: 'Tu último respaldo fue hace 1 día.',
    );
    return '$_temp0';
  }

  @override
  String get recordatorioRespaldar => 'Respaldar';

  @override
  String get recordatorioMasTarde => 'Más tarde';

  @override
  String get aceptar => 'Aceptar';

  @override
  String get errMontoDemasiadoGrande => 'El monto es demasiado grande.';

  @override
  String get teclaEntre => 'entre';

  @override
  String get teclaPor => 'por';

  @override
  String get teclaMenos => 'menos';

  @override
  String get teclaMas => 'más';

  @override
  String get teclaBorrar => 'Borrar';

  @override
  String get teclaBorrarTodo => 'Borrar todo';

  @override
  String get teclaDecimal => 'coma decimal';

  @override
  String get teclaOcultar => 'Ocultar teclado';

  @override
  String get movQuitarParte => 'Quitar parte';

  @override
  String get ajustesMonedas => 'Monedas';

  @override
  String get monedaNueva => 'Nueva moneda';

  @override
  String get monedaEditar => 'Editar moneda';

  @override
  String get monedasAyuda =>
      'Cada cuenta usa una moneda. Los saldos de monedas distintas se muestran por separado y no se convierten.';

  @override
  String get monedaPrincipal => 'Principal';

  @override
  String monedaRepetida(String codigo) {
    return 'Ya existe una moneda con el código $codigo.';
  }

  @override
  String monedaAhoraPrincipal(String codigo) {
    return '$codigo es ahora la moneda principal.';
  }

  @override
  String get monedaEliminarTitulo => '¿Eliminar moneda?';

  @override
  String get monedaEliminarMensaje =>
      'La moneda dejará de aparecer en la lista.';

  @override
  String get monedaEliminada => 'Moneda eliminada';

  @override
  String get monedaEnUsoNoEliminar =>
      'No se puede eliminar: es la moneda principal o alguna cuenta la usa.';

  @override
  String get monedaUsarPrincipal => 'Usar como principal';

  @override
  String get monedaPrincipalAyuda =>
      'Es la moneda principal: la de las cuentas nuevas y la que se muestra primero. Cambiar su formato no convierte tus montos.';

  @override
  String get monedaAgregar => 'Agregar moneda';

  @override
  String get cuentaMoneda => 'Moneda';

  @override
  String get cuentaMonedaAyuda =>
      'Los saldos de monedas distintas no se suman.';

  @override
  String get errTransferenciaOtraMoneda =>
      'Solo puedes transferir entre cuentas de la misma moneda.';

  @override
  String movSinCuentaDestinoMoneda(String codigo) {
    return 'No hay otra cuenta en $codigo. Por ahora solo se transfiere entre cuentas de la misma moneda.';
  }

  @override
  String get cuentaMonedaConTransferencias =>
      'La moneda no se puede cambiar porque la cuenta tiene transferencias con otras cuentas.';

  @override
  String get cuentaCambioMonedaTitulo => '¿Cambiar la moneda?';

  @override
  String cuentaCambioMonedaAviso(String origen, String destino) {
    return 'Solo cambia la moneda de la cuenta: no se aplica ninguna tasa de cambio. El saldo y los movimientos conservan los mismos números (100 $origen pasan a ser 100 $destino).';
  }

  @override
  String cuentaCambioMonedaRedondeo(String destino) {
    return 'Como $destino usa menos decimales, los céntimos se redondearán.';
  }

  @override
  String get cuentaCambiarMoneda => 'Cambiar moneda';

  @override
  String get errMontoMenorQueUnidad =>
      'No se puede: algún monto quedaría en cero con los decimales de la nueva moneda.';

  @override
  String get cambiar => 'Cambiar';

  @override
  String get monedaElegirPrincipal => 'Moneda principal';
}
