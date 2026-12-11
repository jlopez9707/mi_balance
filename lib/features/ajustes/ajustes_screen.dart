import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/settings/moneda_activa_provider.dart';
import '../../core/settings/theme_mode_provider.dart';
import '../../core/utils/dinero.dart';
import '../../data/repositories/libros_repository.dart';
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
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          _Seccion(t.ajustesSeccionOrganizacion),
          ListTile(
            leading: const Icon(Icons.account_balance_wallet_outlined),
            title: Text(t.ajustesCuentas),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go(Rutas.cuentas),
          ),
          ListTile(
            leading: const Icon(Icons.category_outlined),
            title: Text(t.ajustesCategorias),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go(Rutas.categorias),
          ),
          ListTile(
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
          const Divider(),
          _Seccion(t.ajustesSeccionApariencia),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.ajustesTema),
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
              ],
            ),
          ),
          const Divider(),
          _Seccion(t.ajustesSeccionAyuda),
          ListTile(
            leading: const Icon(Icons.school_outlined),
            title: Text(t.ajustesTutorial),
            onTap: () => context.push(Rutas.tutorial),
          ),
        ],
      ),
    );
  }
}

class _Seccion extends StatelessWidget {
  const _Seccion(this.titulo);

  final String titulo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        titulo,
        style: theme.textTheme.labelLarge
            ?.copyWith(color: theme.colorScheme.primary),
      ),
    );
  }
}
