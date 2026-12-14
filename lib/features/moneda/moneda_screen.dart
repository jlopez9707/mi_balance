import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/settings/libro_activo.dart';
import '../../core/settings/moneda_activa_provider.dart';
import '../../core/widgets/dialogos.dart';
import '../../data/local/app_database.dart';
import '../../data/providers.dart';
import '../../domain/reglas.dart';
import '../../l10n/app_localizations.dart';
import 'editor_moneda.dart';
import 'monedas_sugeridas.dart';

/// Crear (sin [monedaId]) o editar una moneda: símbolo, nombre, código y
/// formato. No convierte montos; los decimales solo se eligen mientras
/// ninguna cuenta la use. Al crear, devuelve el id de la moneda nueva.
class MonedaScreen extends ConsumerStatefulWidget {
  const MonedaScreen({super.key, this.monedaId});

  final String? monedaId;

  @override
  ConsumerState<MonedaScreen> createState() => _MonedaScreenState();
}

class _MonedaScreenState extends ConsumerState<MonedaScreen> {
  final _editor = GlobalKey<EditorMonedaState>();
  ValoresMoneda? _valores;
  Moneda? _moneda;
  bool _enUso = false;
  bool _guardando = false;

  bool get _esNueva => widget.monedaId == null;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final repo = ref.read(librosRepositoryProvider);
    if (_esNueva) {
      // La primera sugerida que aún no exista.
      final existentes = {
        for (final m in await ref.read(monedasProvider.future)) m.codigo,
      };
      if (!mounted) return;
      final t = AppLocalizations.of(context);
      final sugerida = monedasSugeridas
              .where((m) => !existentes.contains(m.codigo))
              .firstOrNull ??
          monedasSugeridas.first;
      setState(() => _valores = ValoresMoneda.desdeSugerida(sugerida, t));
      return;
    }
    final moneda = await repo.moneda(widget.monedaId!);
    final enUso = moneda != null && await repo.monedaEnUso(moneda.id);
    if (!mounted) return;
    if (moneda == null) {
      context.pop();
      return;
    }
    setState(() {
      _moneda = moneda;
      _enUso = enUso;
      _valores = ValoresMoneda(
        codigo: moneda.codigo,
        nombre: moneda.nombre,
        simbolo: moneda.simbolo,
        decimales: moneda.decimales,
        posicion: moneda.posicionSimbolo,
        formatoNumero: FormatoNumero.desde(moneda.separadorDecimal),
      );
    });
  }

  Future<void> _guardar() async {
    if (!_editor.currentState!.validar()) return;
    final t = AppLocalizations.of(context);
    final v = _valores!;
    final codigo = v.codigo.trim().toUpperCase();
    final repetida = (await ref.read(monedasProvider.future))
        .any((m) => m.codigo == codigo && m.id != _moneda?.id);
    if (!mounted) return;
    if (repetida) {
      avisar(context, t.monedaRepetida(codigo));
      return;
    }
    setState(() => _guardando = true);
    try {
      final repo = ref.read(librosRepositoryProvider);
      String? creada;
      if (_esNueva) {
        creada = await repo.crearMoneda(
          codigo: codigo,
          nombre: v.nombre.trim(),
          simbolo: v.simbolo.trim(),
          decimales: v.decimales,
          posicionSimbolo: v.posicion,
          separadorMiles: v.formatoNumero.miles,
          separadorDecimal: v.formatoNumero.decimal,
        );
      } else {
        await repo.editarMoneda(
          _moneda!.id,
          codigo: codigo,
          nombre: v.nombre.trim(),
          simbolo: v.simbolo.trim(),
          decimales: _enUso ? null : v.decimales,
          posicionSimbolo: v.posicion,
          separadorMiles: v.formatoNumero.miles,
          separadorDecimal: v.formatoNumero.decimal,
        );
      }
      if (!mounted) return;
      avisar(context, t.monedaGuardada);
      context.pop(creada);
    } catch (_) {
      if (!mounted) return;
      avisar(context, t.errorGuardar);
      setState(() => _guardando = false);
    }
  }

  Future<void> _usarComoPrincipal() async {
    final t = AppLocalizations.of(context);
    await ref
        .read(librosRepositoryProvider)
        .fijarMonedaPrincipal(ref.read(libroActivoIdProvider), _moneda!.id);
    if (!mounted) return;
    avisar(context, t.monedaAhoraPrincipal(_moneda!.codigo));
  }

  Future<void> _eliminar() async {
    final t = AppLocalizations.of(context);
    final ok = await confirmar(
      context,
      titulo: t.monedaEliminarTitulo,
      mensaje: t.monedaEliminarMensaje,
      accion: t.eliminar,
    );
    if (!ok || !mounted) return;
    try {
      await ref.read(librosRepositoryProvider).eliminarMoneda(_moneda!.id);
      if (!mounted) return;
      avisar(context, t.monedaEliminada);
      context.pop();
    } on ReglaIncumplida {
      if (mounted) avisar(context, t.monedaEnUsoNoEliminar);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final principal = ref.watch(monedaActivaProvider).value;
    final esPrincipal = _moneda != null && _moneda!.id == principal?.id;
    final valores = _valores;

    return Scaffold(
      appBar: AppBar(
        title: Text(_esNueva ? t.monedaNueva : t.monedaEditar),
        actions: [
          if (_moneda != null)
            PopupMenuButton<String>(
              key: const Key('menu_moneda'),
              enabled: !_guardando,
              onSelected: (accion) =>
                  accion == 'principal' ? _usarComoPrincipal() : _eliminar(),
              itemBuilder: (context) => [
                if (!esPrincipal)
                  PopupMenuItem(
                    value: 'principal',
                    child: Text(t.monedaUsarPrincipal),
                  ),
                PopupMenuItem(value: 'eliminar', child: Text(t.eliminar)),
              ],
            ),
        ],
      ),
      body: valores == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(24),
              children: [
                Card(
                  color: theme.colorScheme.secondaryContainer,
                  child: ListTile(
                    leading: const Icon(Icons.info_outline),
                    title: Text(
                      esPrincipal
                          ? t.monedaPrincipalAyuda
                          : t.monedaAvisoSinConversion,
                    ),
                  ),
                ),
                if (_moneda != null && !esPrincipal)
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: OutlinedButton.icon(
                      key: const Key('usar_como_principal'),
                      onPressed: _guardando ? null : _usarComoPrincipal,
                      icon: const Icon(Icons.star_outline),
                      label: Text(t.monedaUsarPrincipal),
                    ),
                  ),
                const SizedBox(height: 20),
                EditorMoneda(
                  key: _editor,
                  valores: valores,
                  decimalesEditables: !_enUso,
                  onChanged: (v) => setState(() => _valores = v),
                ),
              ],
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
          child: FilledButton(
            onPressed: _guardando || valores == null ? null : _guardar,
            child: Text(t.monedaGuardar),
          ),
        ),
      ),
    );
  }
}
