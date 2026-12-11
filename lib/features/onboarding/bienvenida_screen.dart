import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/settings/sesion_provider.dart';
import '../../l10n/app_localizations.dart';

/// Bienvenida de 3 pantallas, saltable (RF-26). Con [esTutorial] se abre
/// desde Ajustes y al terminar vuelve atrás.
class BienvenidaScreen extends ConsumerStatefulWidget {
  const BienvenidaScreen({super.key, this.esTutorial = false});

  final bool esTutorial;

  @override
  ConsumerState<BienvenidaScreen> createState() => _BienvenidaScreenState();
}

class _BienvenidaScreenState extends ConsumerState<BienvenidaScreen> {
  final _paginas = PageController();
  int _actual = 0;

  @override
  void dispose() {
    _paginas.dispose();
    super.dispose();
  }

  Future<void> _terminar() async {
    if (widget.esTutorial) {
      // Tras la bienvenida, la guía del primer movimiento empieza en Inicio.
      await ref.read(sesionProvider.notifier).reactivarGuia();
      if (mounted) context.go(Rutas.inicio);
      return;
    }
    await ref.read(sesionProvider.notifier).marcarBienvenidaVista();
    if (mounted) context.go(Rutas.configuracion);
  }

  void _siguiente(int total) {
    if (_actual == total - 1) {
      _terminar();
    } else {
      _paginas.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final paginas = [
      (Icons.bolt, t.bienvenida1Titulo, t.bienvenida1Texto),
      (Icons.lock_outline, t.bienvenida2Titulo, t.bienvenida2Texto),
      (Icons.insights, t.bienvenida3Titulo, t.bienvenida3Texto),
    ];
    final esUltima = _actual == paginas.length - 1;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Visibility(
                  visible: !esUltima,
                  maintainSize: true,
                  maintainAnimation: true,
                  maintainState: true,
                  child: TextButton(
                    onPressed: _terminar,
                    child: Text(t.bienvenidaSaltar),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView(
                controller: _paginas,
                onPageChanged: (i) => setState(() => _actual = i),
                children: [
                  for (final (icono, titulo, texto) in paginas)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 64,
                            backgroundColor: theme.colorScheme.primaryContainer,
                            child: Icon(
                              icono,
                              size: 64,
                              color: theme.colorScheme.onPrimaryContainer,
                            ),
                          ),
                          const SizedBox(height: 40),
                          Text(
                            titulo,
                            style: theme.textTheme.headlineSmall,
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          Text(
                            texto,
                            style: theme.textTheme.bodyLarge?.copyWith(
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < paginas.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.all(4),
                    width: i == _actual ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == _actual
                          ? theme.colorScheme.primary
                          : theme.colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () => _siguiente(paginas.length),
                  child: Text(
                    esUltima ? t.bienvenidaEmpezar : t.bienvenidaSiguiente,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
