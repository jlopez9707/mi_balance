import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/settings/moneda_activa_provider.dart';
import '../../core/utils/dinero.dart';
import '../../data/repositories/libros_repository.dart';

import '../../core/settings/theme_mode_provider.dart';
import '../../l10n/app_localizations.dart';

class AjustesScreen extends ConsumerWidget {
  const AjustesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final mode = ref.watch(themeModeProvider);
    final moneda = ref.watch(monedaActivaProvider).value;

    return Scaffold(
      appBar: AppBar(title: Text(t.navAjustes)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(t.ajustesTema, style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 12),
          SegmentedButton<ThemeMode>(
            segments: [
              ButtonSegment(
                value: ThemeMode.system,
                icon: const Icon(Icons.brightness_auto),
                label: Text(t.temaSistema),
              ),
              ButtonSegment(
                value: ThemeMode.light,
                icon: const Icon(Icons.light_mode),
                label: Text(t.temaClaro),
              ),
              ButtonSegment(
                value: ThemeMode.dark,
                icon: const Icon(Icons.dark_mode),
                label: Text(t.temaOscuro),
              ),
            ],
            selected: {mode},
            onSelectionChanged: (s) =>
                ref.read(themeModeProvider.notifier).set(s.first),
          ),
          const SizedBox(height: 24),
          const Divider(),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.payments_outlined),
            title: Text(t.ajustesMoneda),
            subtitle: moneda == null
                ? null
                : Text(
                    '${moneda.codigo} · ${formatearMonto(123456, moneda.formato)}',
                  ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go(Rutas.ajustesMoneda),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.school_outlined),
            title: Text(t.ajustesTutorial),
            onTap: () => context.push(Rutas.tutorial),
          ),
        ],
      ),
    );
  }
}
