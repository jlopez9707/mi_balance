import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../domain/recordatorio_respaldo.dart';
import '../../l10n/app_localizations.dart';
import 'respaldo_acciones.dart';
import 'respaldo_providers.dart';

typedef _Accion = Future<void> Function(AccionesRespaldo acciones);

/// Ajustes → Respaldo y restauración (RF-09, RF-16).
class RespaldoScreen extends ConsumerStatefulWidget {
  const RespaldoScreen({super.key});

  @override
  ConsumerState<RespaldoScreen> createState() => _RespaldoScreenState();
}

class _RespaldoScreenState extends ConsumerState<RespaldoScreen> {
  bool _ocupado = false;

  Future<void> _ejecutar(_Accion accion) async {
    setState(() => _ocupado = true);
    try {
      await accion(AccionesRespaldo(context, ref));
    } finally {
      if (mounted) setState(() => _ocupado = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final estado = ref.watch(estadoRespaldoProvider).value;
    final locale = Localizations.localeOf(context).toString();
    final ultimo = estado?.ultimo;

    Widget titulo(String texto) => Padding(
          padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
          child: Text(
            texto,
            style: theme.textTheme.labelLarge
                ?.copyWith(color: theme.colorScheme.primary),
          ),
        );

    return Scaffold(
      appBar: AppBar(title: Text(t.ajustesRespaldo)),
      body: estado == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.only(bottom: 32),
              children: [
                Card(
                  margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  color: theme.colorScheme.secondaryContainer,
                  child: ListTile(
                    leading: Icon(
                      Icons.info_outline,
                      color: theme.colorScheme.onSecondaryContainer,
                    ),
                    title: Text(
                      t.respaldoIntro,
                      style: TextStyle(
                        color: theme.colorScheme.onSecondaryContainer,
                      ),
                    ),
                  ),
                ),
                titulo(t.respaldoModo),
                RadioGroup<ModoAlmacenamiento>(
                  groupValue: estado.modo,
                  onChanged: (modo) {
                    if (modo != null) {
                      AccionesRespaldo(context, ref).cambiarModo(modo);
                    }
                  },
                  child: Column(
                    children: [
                      RadioListTile(
                        value: ModoAlmacenamiento.soloLocal,
                        title: Text(t.respaldoModoLocal),
                        subtitle: Text(t.respaldoModoLocalAyuda),
                      ),
                      RadioListTile(
                        value: ModoAlmacenamiento.conRespaldo,
                        title: Text(t.respaldoModoConRespaldo),
                        subtitle: Text(t.respaldoModoConRespaldoAyuda),
                      ),
                    ],
                  ),
                ),
                titulo(t.respaldoCrear),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        ultimo == null
                            ? t.respaldoNunca
                            : t.respaldoUltimo(
                                DateFormat.yMMMd(locale)
                                    .add_Hm()
                                    .format(ultimo),
                              ),
                        key: const Key('ultimo_respaldo'),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        t.respaldoCompartirAyuda,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        key: const Key('respaldo_guardar'),
                        onPressed: _ocupado
                            ? null
                            : () => _ejecutar((a) => a.guardarEnTelefono()),
                        icon: const Icon(Icons.save_alt),
                        label: Text(t.respaldoGuardar),
                      ),
                      const SizedBox(height: 8),
                      OutlinedButton.icon(
                        key: const Key('respaldo_compartir'),
                        onPressed: _ocupado
                            ? null
                            : () => _ejecutar((a) => a.compartir()),
                        icon: const Icon(Icons.share_outlined),
                        label: Text(t.respaldoCompartir),
                      ),
                    ],
                  ),
                ),
                titulo(t.respaldoRestaurarTitulo),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(t.respaldoRestaurarAyuda),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        key: const Key('respaldo_restaurar'),
                        onPressed: _ocupado
                            ? null
                            : () => _ejecutar((a) => a.restaurar()),
                        icon: const Icon(Icons.settings_backup_restore),
                        label: Text(t.respaldoRestaurar),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
