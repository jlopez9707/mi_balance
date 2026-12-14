import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/settings/libro_activo.dart';
import '../../core/settings/moneda_activa_provider.dart';
import '../../core/utils/dinero.dart';
import '../../data/providers.dart';
import '../../data/repositories/libros_repository.dart';
import '../../l10n/app_localizations.dart';

/// Ajustes → Monedas: la principal y las demás que usan las cuentas.
class MonedasScreen extends ConsumerWidget {
  const MonedasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final monedas = ref.watch(monedasProvider).value;
    final principal = ref.watch(monedaActivaProvider).value;

    return Scaffold(
      appBar: AppBar(title: Text(t.ajustesMonedas)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push(Rutas.monedaNueva),
        icon: const Icon(Icons.add),
        label: Text(t.monedaNueva),
      ),
      body: monedas == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.only(bottom: 96),
              children: [
                if (principal != null)
                  Card(
                    margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                    color: theme.colorScheme.primaryContainer,
                    child: ListTile(
                      key: const Key('tarjeta_moneda_principal'),
                      leading: const Icon(Icons.star_outline),
                      title: Text(t.monedaPrincipal),
                      subtitle:
                          Text('${principal.codigo} · ${principal.nombre}'),
                      trailing: monedas.length > 1
                          ? TextButton(
                              onPressed: () =>
                                  elegirMonedaPrincipal(context, ref),
                              child: Text(t.cambiar),
                            )
                          : null,
                    ),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Text(
                    t.monedasAyuda,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                for (final m in monedas)
                  ListTile(
                    leading: CircleAvatar(
                      child: Text(
                        m.simbolo,
                        maxLines: 1,
                        overflow: TextOverflow.clip,
                      ),
                    ),
                    title: Text('${m.codigo} · ${m.nombre}'),
                    subtitle: Text(
                      [
                        formatearMonto(123456, m.formato),
                        if (m.id == principal?.id) t.monedaPrincipal,
                      ].join(' · '),
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => context.push(Rutas.moneda(m.id)),
                  ),
              ],
            ),
    );
  }
}

/// Diálogo para elegir la moneda principal entre las existentes. No
/// convierte montos.
Future<void> elegirMonedaPrincipal(BuildContext context, WidgetRef ref) =>
    showDialog<void>(
      context: context,
      builder: (context) => Consumer(
        builder: (context, ref, _) {
          final t = AppLocalizations.of(context);
          final monedas = ref.watch(monedasProvider).value ?? const [];
          final principal = ref.watch(monedaActivaProvider).value;
          return AlertDialog(
            title: Text(t.monedaElegirPrincipal),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(t.monedaPrincipalAyuda),
                  const SizedBox(height: 8),
                  RadioGroup<String>(
                    groupValue: principal?.id,
                    onChanged: (id) async {
                      if (id == null) return;
                      await ref
                          .read(librosRepositoryProvider)
                          .fijarMonedaPrincipal(
                            ref.read(libroActivoIdProvider),
                            id,
                          );
                      if (context.mounted) Navigator.pop(context);
                    },
                    child: Column(
                      children: [
                        for (final m in monedas)
                          RadioListTile(
                            value: m.id,
                            title: Text('${m.codigo} · ${m.nombre}'),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text(t.cancelar),
              ),
            ],
          );
        },
      ),
    );
