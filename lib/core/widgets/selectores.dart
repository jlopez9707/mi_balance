import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import 'colores.dart';
import 'icono_circular.dart';
import 'iconos.dart';

/// Fila "Icono" que abre una cuadrícula para elegir.
class SelectorIcono extends StatelessWidget {
  const SelectorIcono({
    super.key,
    required this.icono,
    required this.color,
    required this.onChanged,
  });

  final String? icono;
  final int? color;
  final ValueChanged<String> onChanged;

  Future<void> _abrir(BuildContext context) async {
    final t = AppLocalizations.of(context);
    final elegido = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.6,
          child: Column(
            children: [
              Text(
                t.elegirIcono,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 8),
              Expanded(
                child: GridView.extent(
                  maxCrossAxisExtent: 64,
                  padding: const EdgeInsets.all(16),
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  children: [
                    for (final clave in Iconos.catalogo.keys)
                      InkResponse(
                        onTap: () => Navigator.pop(context, clave),
                        child: clave == icono
                            ? IconoCircular(icono: clave, color: color)
                            : Icon(Iconos.de(clave)),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (elegido != null) onChanged(elegido);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: IconoCircular(icono: icono, color: color),
      title: Text(t.icono),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => _abrir(context),
    );
  }
}

/// Círculos de color para elegir.
class SelectorColor extends StatelessWidget {
  const SelectorColor({
    super.key,
    required this.color,
    required this.onChanged,
  });

  final int? color;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final borde = Theme.of(context).colorScheme.onSurface;
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final c in paletaColores)
          GestureDetector(
            onTap: () => onChanged(c),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Color(c),
                shape: BoxShape.circle,
                border: c == color ? Border.all(color: borde, width: 3) : null,
              ),
              child: c == color
                  ? const Icon(Icons.check, size: 18, color: Colors.white)
                  : null,
            ),
          ),
      ],
    );
  }
}
