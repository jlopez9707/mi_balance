import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/settings/sesion_provider.dart';
import '../../core/utils/dinero.dart';
import '../../core/utils/dinero_entrada.dart';
import '../../core/widgets/iconos.dart';
import '../../data/providers.dart';
import '../../data/repositories/configuracion_repository.dart';
import '../../domain/enums.dart';
import '../../l10n/app_localizations.dart';
import '../cuentas/tipo_cuenta_ui.dart';
import '../moneda/editor_moneda.dart';
import '../moneda/monedas_sugeridas.dart';
import 'catalogos.dart';

/// Asistente inicial (RF-25): moneda → primera cuenta → categorías.
/// Todo viene con valores por defecto para terminar en pocos toques.
class ConfiguracionScreen extends ConsumerStatefulWidget {
  const ConfiguracionScreen({super.key});

  @override
  ConsumerState<ConfiguracionScreen> createState() =>
      _ConfiguracionScreenState();
}

class _ConfiguracionScreenState extends ConsumerState<ConfiguracionScreen> {
  static const _totalPasos = 3;

  final _paginas = PageController();
  int _paso = 0;
  bool _guardando = false;
  bool _inicializado = false;

  // Paso 1: moneda
  final _editorMoneda = GlobalKey<EditorMonedaState>();
  late ValoresMoneda _moneda;

  // Paso 2: cuenta
  final _formCuenta = GlobalKey<FormState>();
  final _nombreCuenta = TextEditingController();
  bool _nombreCuentaEditado = false;
  TipoCuenta _tipoCuenta = TipoCuenta.efectivo;
  final _saldo = TextEditingController();

  // Paso 3: categorías
  final Set<String> _categorias =
      categoriasSugeridas.map((c) => c.clave).toSet();
  bool _mostrarErrorCategorias = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_inicializado) return;
    _inicializado = true;
    final t = AppLocalizations.of(context);
    _moneda = ValoresMoneda.desdeSugerida(monedasSugeridas.first, t);
    _nombreCuenta.text = _tipoCuenta.etiqueta(t);
  }

  @override
  void dispose() {
    _paginas.dispose();
    _nombreCuenta.dispose();
    _saldo.dispose();
    super.dispose();
  }

  void _irA(int paso) {
    setState(() => _paso = paso);
    _paginas.animateToPage(
      paso,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  void _siguiente() {
    FocusScope.of(context).unfocus();
    switch (_paso) {
      case 0:
        if (_editorMoneda.currentState!.validar()) _irA(1);
      case 1:
        if (_formCuenta.currentState!.validate()) _irA(2);
      case 2:
        _guardar();
    }
  }

  bool get _categoriasValidas =>
      categoriasSugeridas.any(
        (c) => c.tipo == TipoCategoria.gasto && _categorias.contains(c.clave),
      ) &&
      categoriasSugeridas.any(
        (c) => c.tipo == TipoCategoria.ingreso && _categorias.contains(c.clave),
      );

  Future<void> _guardar() async {
    if (!_categoriasValidas) {
      setState(() => _mostrarErrorCategorias = true);
      return;
    }
    final t = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _guardando = true);
    try {
      final libroId = await ref.read(configuracionRepositoryProvider).completar(
            DatosConfiguracionInicial(
              codigoMoneda: _moneda.codigo.trim().toUpperCase(),
              nombreMoneda: _moneda.nombre.trim(),
              simbolo: _moneda.simbolo.trim(),
              decimales: _moneda.decimales,
              posicionSimbolo: _moneda.posicion,
              separadorMiles: _moneda.formatoNumero.miles,
              separadorDecimal: _moneda.formatoNumero.decimal,
              nombreLibro: t.libroPersonal,
              nombreCuenta: _nombreCuenta.text.trim(),
              tipoCuenta: _tipoCuenta,
              iconoCuenta: _tipoCuenta.claveIcono,
              saldoInicial:
                  parsearMontoEscrito(_saldo.text, _moneda.decimales) ?? 0,
              categorias: [
                for (final c in categoriasSugeridas)
                  if (_categorias.contains(c.clave))
                    CategoriaInicial(
                      tipo: c.tipo,
                      nombre: c.nombre(t),
                      icono: c.clave,
                      color: c.color,
                    ),
              ],
            ),
          );
      // El router redirige a Inicio al cambiar la sesión.
      ref.read(sesionProvider.notifier).configuracionCompletada(libroId);
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(t.configError)));
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return PopScope(
      canPop: _paso == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _irA(_paso - 1);
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(t.configTitulo),
          automaticallyImplyLeading: false,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(4),
            child: LinearProgressIndicator(
              value: (_paso + 1) / _totalPasos,
            ),
          ),
        ),
        body: PageView(
          controller: _paginas,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            _pasoMoneda(t),
            _pasoCuenta(t),
            _pasoCategorias(t),
          ],
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Row(
              children: [
                if (_paso > 0)
                  TextButton(
                    onPressed: _guardando ? null : () => _irA(_paso - 1),
                    child: Text(t.configAtras),
                  ),
                const Spacer(),
                FilledButton(
                  onPressed: _guardando ? null : _siguiente,
                  child: _guardando
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          _paso == _totalPasos - 1
                              ? t.configListo
                              : t.configSiguiente,
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _encabezado(AppLocalizations t, String titulo, String ayuda) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          t.configPasoDe(_paso + 1, _totalPasos),
          style: theme.textTheme.labelLarge
              ?.copyWith(color: theme.colorScheme.primary),
        ),
        const SizedBox(height: 4),
        Text(titulo, style: theme.textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text(
          ayuda,
          style: theme.textTheme.bodyMedium
              ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _etiqueta(String texto) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 8),
        child: Text(texto, style: Theme.of(context).textTheme.titleSmall),
      );

  String? _obligatorio(String? v, AppLocalizations t) =>
      (v == null || v.trim().isEmpty) ? t.campoObligatorio : null;

  Widget _pasoMoneda(AppLocalizations t) => ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _encabezado(t, t.monedaTitulo, t.monedaAyuda),
          EditorMoneda(
            key: _editorMoneda,
            valores: _moneda,
            onChanged: (v) => setState(() => _moneda = v),
          ),
        ],
      );

  Widget _pasoCuenta(AppLocalizations t) {
    final simbolo = _moneda.simbolo.trim();
    final posicion = _moneda.posicion;
    return Form(
      key: _formCuenta,
      child: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _encabezado(t, t.cuentaTitulo, t.cuentaAyuda),
          TextFormField(
            controller: _nombreCuenta,
            decoration: InputDecoration(labelText: t.cuentaNombre),
            textCapitalization: TextCapitalization.sentences,
            onChanged: (_) => _nombreCuentaEditado = true,
            validator: (v) => _obligatorio(v, t),
          ),
          _etiqueta(t.cuentaTipo),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tipo in TipoCuenta.values)
                ChoiceChip(
                  avatar: Icon(tipo.icono, size: 18),
                  label: Text(tipo.etiqueta(t)),
                  selected: _tipoCuenta == tipo,
                  showCheckmark: false,
                  onSelected: (_) => setState(() {
                    _tipoCuenta = tipo;
                    if (!_nombreCuentaEditado) {
                      _nombreCuenta.text = tipo.etiqueta(t);
                    }
                  }),
                ),
            ],
          ),
          const SizedBox(height: 20),
          TextFormField(
            controller: _saldo,
            decoration: InputDecoration(
              labelText: t.cuentaSaldoInicial,
              helperText: t.cuentaSaldoAyuda,
              hintText: formatearMonto(0, _moneda.formato, conSimbolo: false),
              prefixText:
                  posicion == PosicionSimbolo.antes && simbolo.isNotEmpty
                      ? '$simbolo '
                      : null,
              suffixText:
                  posicion == PosicionSimbolo.despues && simbolo.isNotEmpty
                      ? ' $simbolo'
                      : null,
            ),
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
              signed: true,
            ),
            validator: (v) => (v == null || v.trim().isEmpty) ||
                    parsearMontoEscrito(v, _moneda.decimales) != null
                ? null
                : t.montoInvalido,
          ),
        ],
      ),
    );
  }

  Widget _pasoCategorias(AppLocalizations t) {
    final theme = Theme.of(context);
    Widget seccion(String titulo, TipoCategoria tipo) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _etiqueta(titulo),
            for (final c in categoriasSugeridas.where((c) => c.tipo == tipo))
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                secondary: CircleAvatar(
                  backgroundColor: Color(c.color).withValues(alpha: 0.18),
                  child: Icon(Iconos.de(c.clave), color: Color(c.color)),
                ),
                title: Text(c.nombre(t)),
                value: _categorias.contains(c.clave),
                onChanged: (v) => setState(() {
                  v == true
                      ? _categorias.add(c.clave)
                      : _categorias.remove(c.clave);
                  if (_categoriasValidas) _mostrarErrorCategorias = false;
                }),
              ),
          ],
        );

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        _encabezado(t, t.categoriasTitulo, t.categoriasAyuda),
        if (_mostrarErrorCategorias)
          Text(
            t.categoriasMinimo,
            style: TextStyle(color: theme.colorScheme.error),
          ),
        seccion(t.categoriasGastos, TipoCategoria.gasto),
        seccion(t.categoriasIngresos, TipoCategoria.ingreso),
      ],
    );
  }
}
