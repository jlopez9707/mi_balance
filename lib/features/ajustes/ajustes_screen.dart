import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/router/app_router.dart';
import '../../core/settings/moneda_activa_provider.dart';
import '../../core/settings/tamano_fuente_provider.dart';
import '../../core/settings/theme_mode_provider.dart';
import '../../core/utils/dinero.dart';
import '../../data/repositories/libros_repository.dart';
import '../../l10n/app_localizations.dart';
import '../respaldo/respaldo_providers.dart';

class AjustesScreen extends ConsumerWidget {
  const AjustesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final mode = ref.watch(themeModeProvider);
    final moneda = ref.watch(monedaActivaProvider).value;
    final tamano = ref.watch(tamanoFuenteProvider);
    final ultimoRespaldo = ref.watch(estadoRespaldoProvider).value?.ultimo;
    final locale = Localizations.localeOf(context).toString();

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
          _Seccion(t.ajustesSeccionDatos),
          ListTile(
            leading: const Icon(Icons.backup_outlined),
            title: Text(t.ajustesRespaldo),
            subtitle: Text(
              ultimoRespaldo == null
                  ? t.respaldoNunca
                  : t.respaldoUltimo(
                      DateFormat.yMMMd(locale).format(ultimoRespaldo),
                    ),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => context.go(Rutas.respaldo),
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
          ListTile(
            leading: const Icon(Icons.format_size),
            title: Text(t.ajustesTamanoLetra),
            subtitle: Text(etiquetaTamano(tamano, t)),
            onTap: () => _elegirTamano(context),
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

String etiquetaTamano(TamanoFuente tamano, AppLocalizations t) =>
    switch (tamano) {
      TamanoFuente.pequena => t.tamanoPequena,
      TamanoFuente.normal => t.tamanoNormal,
      TamanoFuente.grande => t.tamanoGrande,
      TamanoFuente.muyGrande => t.tamanoMuyGrande,
    };

/// Diálogo con las opciones; cada una se muestra en su tamaño y se aplica al
/// tocarla, así se ve el efecto antes de cerrar.
Future<void> _elegirTamano(BuildContext context) => showDialog<void>(
      context: context,
      builder: (context) => Consumer(
        builder: (context, ref, _) {
          final t = AppLocalizations.of(context);
          final tamano = ref.watch(tamanoFuenteProvider);
          return AlertDialog(
            title: Text(t.ajustesTamanoLetra),
            contentPadding: const EdgeInsets.only(top: 16, bottom: 8),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Text(t.tamanoVistaPrevia),
                  ),
                  const SizedBox(height: 8),
                  RadioGroup<TamanoFuente>(
                    groupValue: tamano,
                    onChanged: (v) {
                      if (v != null) {
                        ref.read(tamanoFuenteProvider.notifier).set(v);
                      }
                    },
                    child: Column(
                      children: [
                        for (final opcion in TamanoFuente.values)
                          RadioListTile(
                            value: opcion,
                            title: Text(etiquetaTamano(opcion, t)),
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
                child: Text(t.aceptar),
              ),
            ],
          );
        },
      ),
    );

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
