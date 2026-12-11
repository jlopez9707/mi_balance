import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/settings/moneda_activa_provider.dart';
import '../../data/local/app_database.dart';
import '../../data/providers.dart';
import '../../l10n/app_localizations.dart';
import 'editor_moneda.dart';
import 'monedas_sugeridas.dart';

/// Ajustes → Moneda: editar símbolo, nombre, código y formato.
/// No convierte montos y no permite cambiar los decimales.
class MonedaScreen extends ConsumerWidget {
  const MonedaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final moneda = ref.watch(monedaActivaProvider);
    return Scaffold(
      appBar: AppBar(title: Text(t.ajustesMoneda)),
      body: switch (moneda) {
        AsyncData(value: final m?) => _Formulario(moneda: m),
        AsyncError() => Center(child: Text(t.errorGuardar)),
        _ => const Center(child: CircularProgressIndicator()),
      },
    );
  }
}

class _Formulario extends ConsumerStatefulWidget {
  const _Formulario({required this.moneda});

  final Moneda moneda;

  @override
  ConsumerState<_Formulario> createState() => _FormularioState();
}

class _FormularioState extends ConsumerState<_Formulario> {
  final _editor = GlobalKey<EditorMonedaState>();
  late ValoresMoneda _valores = ValoresMoneda(
    codigo: widget.moneda.codigo,
    nombre: widget.moneda.nombre,
    simbolo: widget.moneda.simbolo,
    decimales: widget.moneda.decimales,
    posicion: widget.moneda.posicionSimbolo,
    formatoNumero: FormatoNumero.desde(widget.moneda.separadorDecimal),
  );
  bool _guardando = false;

  Future<void> _guardar() async {
    if (!_editor.currentState!.validar()) return;
    final t = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    setState(() => _guardando = true);
    try {
      await ref.read(librosRepositoryProvider).editarMoneda(
            widget.moneda.id,
            codigo: _valores.codigo.trim().toUpperCase(),
            nombre: _valores.nombre.trim(),
            simbolo: _valores.simbolo.trim(),
            posicionSimbolo: _valores.posicion,
            separadorMiles: _valores.formatoNumero.miles,
            separadorDecimal: _valores.formatoNumero.decimal,
          );
      messenger.showSnackBar(SnackBar(content: Text(t.monedaGuardada)));
      if (mounted) context.pop();
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(t.errorGuardar)));
      if (mounted) setState(() => _guardando = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Card(
                color: theme.colorScheme.secondaryContainer,
                child: ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: Text(t.monedaAvisoSinConversion),
                ),
              ),
              const SizedBox(height: 20),
              EditorMoneda(
                key: _editor,
                valores: _valores,
                decimalesEditables: false,
                onChanged: (v) => setState(() => _valores = v),
              ),
            ],
          ),
        ),
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _guardando ? null : _guardar,
                child: Text(t.monedaGuardar),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
