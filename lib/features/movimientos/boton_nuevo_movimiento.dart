import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../l10n/app_localizations.dart';

/// Botón flotante "+" para registrar un movimiento. Hay uno solo, en `HomeShell`: se queda fijo
/// mientras las pestañas se deslizan. Ajustes no lo lleva: sus pantallas
/// tienen su propio botón (uno por pantalla).
class BotonNuevoMovimiento extends StatelessWidget {
  const BotonNuevoMovimiento({super.key});

  @override
  Widget build(BuildContext context) => FloatingActionButton(
        key: const Key('boton_nuevo_movimiento'),
        // Solo "+": con texto parecía crear una cuenta (Inicio) o un reporte.
        // El texto queda como descripción (pulsación larga y TalkBack).
        tooltip: AppLocalizations.of(context).nuevoMovimiento,
        onPressed: () => context.push(Rutas.movimientoNuevo()),
        child: const Icon(Icons.add),
      );
}
