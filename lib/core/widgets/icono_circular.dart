import 'package:flutter/material.dart';

import 'iconos.dart';

/// Icono de cuenta/categoría sobre un círculo de su color.
class IconoCircular extends StatelessWidget {
  const IconoCircular({super.key, this.icono, this.color, this.radio = 20});

  final String? icono;
  final int? color;
  final double radio;

  @override
  Widget build(BuildContext context) {
    final c =
        color == null ? Theme.of(context).colorScheme.primary : Color(color!);
    return CircleAvatar(
      radius: radio,
      backgroundColor: c.withValues(alpha: 0.18),
      child: Icon(Iconos.de(icono), color: c, size: radio),
    );
  }
}
