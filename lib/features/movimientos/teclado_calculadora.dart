import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Teclado numérico con operaciones para el monto (RF-19).
/// Envía teclas: dígitos, '.', '+', '−', '×', '÷', '⌫', 'C'.
class TecladoCalculadora extends StatelessWidget {
  const TecladoCalculadora({
    super.key,
    required this.separadorDecimal,
    required this.permitirDecimales,
    required this.onTecla,
    required this.onOcultar,
  });

  final String separadorDecimal;
  final bool permitirDecimales;
  final ValueChanged<String> onTecla;
  final VoidCallback onOcultar;

  static const _filas = [
    ['7', '8', '9', '÷'],
    ['4', '5', '6', '×'],
    ['1', '2', '3', '−'],
    ['.', '0', '⌫', '+'],
  ];

  /// Lo que lee TalkBack en las teclas que son símbolos.
  static String? descripcion(String tecla, AppLocalizations t) =>
      switch (tecla) {
        '÷' => t.teclaEntre,
        '×' => t.teclaPor,
        '−' => t.teclaMenos,
        '+' => t.teclaMas,
        '⌫' => t.teclaBorrar,
        '.' => t.teclaDecimal,
        _ => null,
      };

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final esquema = Theme.of(context).colorScheme;
    return Material(
      color: esquema.surfaceContainerHigh,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 0, 8, 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Semantics(
                  label: t.teclaBorrarTodo,
                  button: true,
                  excludeSemantics: true,
                  child: TextButton(
                    key: const Key('tecla_C'),
                    onPressed: () => onTecla('C'),
                    child: const Text('C'),
                  ),
                ),
                const Spacer(),
                IconButton(
                  key: const Key('tecla_ocultar'),
                  tooltip: t.teclaOcultar,
                  icon: const Icon(Icons.keyboard_arrow_down),
                  onPressed: onOcultar,
                ),
              ],
            ),
            for (final fila in _filas)
              Row(
                children: [
                  for (final tecla in fila)
                    Expanded(
                      child: _Tecla(
                        tecla: tecla,
                        etiqueta: tecla == '.' ? separadorDecimal : tecla,
                        descripcion: descripcion(tecla, t),
                        habilitada: tecla != '.' || permitirDecimales,
                        esOperador: '÷×−+'.contains(tecla),
                        onTap: () => onTecla(tecla),
                        onLongPress: tecla == '⌫' ? () => onTecla('C') : null,
                      ),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _Tecla extends StatelessWidget {
  const _Tecla({
    required this.tecla,
    required this.etiqueta,
    required this.habilitada,
    required this.esOperador,
    required this.onTap,
    this.descripcion,
    this.onLongPress,
  });

  final String tecla;
  final String etiqueta;
  final String? descripcion;
  final bool habilitada;
  final bool esOperador;
  final VoidCallback onTap;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color =
        esOperador ? theme.colorScheme.primary : theme.colorScheme.onSurface;
    final boton = Padding(
      padding: const EdgeInsets.all(3),
      child: Material(
        color: esOperador
            ? theme.colorScheme.primaryContainer
            : theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          key: Key('tecla_$tecla'),
          borderRadius: BorderRadius.circular(12),
          onTap: habilitada ? onTap : null,
          onLongPress: onLongPress,
          child: SizedBox(
            height: 50,
            child: Center(
              child: tecla == '⌫'
                  ? Icon(Icons.backspace_outlined, color: color)
                  : Text(
                      etiqueta,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: habilitada ? color : theme.disabledColor,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
    if (descripcion == null) return boton;
    return Semantics(
      label: descripcion,
      button: true,
      enabled: habilitada,
      excludeSemantics: true,
      child: boton,
    );
  }
}
