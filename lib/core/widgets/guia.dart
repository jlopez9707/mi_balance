import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';

/// Un paso de la guía interactiva: resalta el widget de [objetivo].
class PasoGuia {
  const PasoGuia({
    required this.objetivo,
    required this.titulo,
    required this.texto,
  });

  final GlobalKey objetivo;
  final String titulo;
  final String texto;
}

enum ResultadoGuia { completada, omitida }

/// Muestra [pasos] uno tras otro sobre la pantalla actual: oscurece todo
/// salvo el elemento del paso y explica qué hace (RF-26).
///
/// [primerNumero] y [totalPasos] numeran los pasos cuando una guía continúa
/// en otra pantalla ("Paso 2 de 6"). [textoFinal] reemplaza "¡Listo!" en el
/// botón del último paso. Atrás u "Omitir guía" → [ResultadoGuia.omitida].
Future<ResultadoGuia> mostrarGuia(
  BuildContext context,
  List<PasoGuia> pasos, {
  int primerNumero = 1,
  int? totalPasos,
  String? textoFinal,
}) async {
  final resultado = await Navigator.of(context, rootNavigator: true).push(
    PageRouteBuilder<ResultadoGuia>(
      opaque: false,
      transitionDuration: const Duration(milliseconds: 200),
      reverseTransitionDuration: const Duration(milliseconds: 150),
      pageBuilder: (context, animacion, _) => FadeTransition(
        opacity: animacion,
        child: _CapaGuia(
          pasos: pasos,
          primerNumero: primerNumero,
          totalPasos: totalPasos ?? primerNumero + pasos.length - 1,
          textoFinal: textoFinal,
        ),
      ),
    ),
  );
  return resultado ?? ResultadoGuia.omitida;
}

class _CapaGuia extends StatefulWidget {
  const _CapaGuia({
    required this.pasos,
    required this.primerNumero,
    required this.totalPasos,
    this.textoFinal,
  });

  final List<PasoGuia> pasos;
  final int primerNumero;
  final int totalPasos;
  final String? textoFinal;

  @override
  State<_CapaGuia> createState() => _CapaGuiaState();
}

class _CapaGuiaState extends State<_CapaGuia> {
  int _indice = 0;

  PasoGuia get _paso => widget.pasos[_indice];
  bool get _esUltimo => _indice == widget.pasos.length - 1;

  @override
  void initState() {
    super.initState();
    _asegurarVisible();
  }

  /// Desplaza la pantalla de abajo para que el elemento del paso se vea.
  Future<void> _asegurarVisible() async {
    final contexto = _paso.objetivo.currentContext;
    if (contexto == null || Scrollable.maybeOf(contexto) == null) return;
    await Scrollable.ensureVisible(
      contexto,
      alignment: 0.4,
      duration: const Duration(milliseconds: 200),
    );
    if (mounted) setState(() {});
  }

  void _siguiente() {
    if (_esUltimo) {
      Navigator.pop(context, ResultadoGuia.completada);
      return;
    }
    setState(() => _indice++);
    _asegurarVisible();
  }

  /// Rectángulo del elemento en pantalla, o `null` si no está montado.
  Rect? _hueco() {
    final caja = _paso.objetivo.currentContext?.findRenderObject();
    if (caja is! RenderBox || !caja.hasSize || !caja.attached) return null;
    return (caja.localToGlobal(Offset.zero) & caja.size).inflate(6);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final tamano = MediaQuery.sizeOf(context);
    final hueco = _hueco();
    final margen = MediaQuery.paddingOf(context);

    final tarjeta = Card(
      key: const Key('guia_tarjeta'),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 12, 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              t.guiaPaso(widget.primerNumero + _indice, widget.totalPasos),
              style: theme.textTheme.labelMedium?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: 4),
            Text(_paso.titulo, style: theme.textTheme.titleMedium),
            const SizedBox(height: 6),
            Text(_paso.texto, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 8),
            // Con letra grande los botones se apilan en vez de desbordarse.
            OverflowBar(
              alignment: MainAxisAlignment.spaceBetween,
              overflowAlignment: OverflowBarAlignment.end,
              children: [
                TextButton(
                  onPressed: () =>
                      Navigator.pop(context, ResultadoGuia.omitida),
                  child: Text(t.guiaOmitir),
                ),
                FilledButton(
                  key: const Key('guia_siguiente'),
                  onPressed: _siguiente,
                  child: Text(
                    _esUltimo
                        ? (widget.textoFinal ?? t.guiaListo)
                        : t.guiaSiguiente,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    // La tarjeta va del lado con más espacio respecto del elemento.
    final arriba = hueco != null && hueco.center.dy > tamano.height / 2;
    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              // Bloquea los toques a la pantalla de abajo.
              onTap: () {},
              child: CustomPaint(
                painter: _PintorHueco(
                  hueco: hueco,
                  color: Colors.black.withValues(alpha: 0.6),
                ),
              ),
            ),
          ),
          if (hueco == null)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: tarjeta,
              ),
            )
          else
            Positioned(
              left: 16,
              right: 16,
              top: arriba ? null : hueco.bottom + 12,
              bottom: arriba ? tamano.height - hueco.top + 12 : null,
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: (arriba
                          ? hueco.top - margen.top
                          : tamano.height - hueco.bottom - margen.bottom) -
                      24,
                ),
                child: SingleChildScrollView(child: tarjeta),
              ),
            ),
        ],
      ),
    );
  }
}

class _PintorHueco extends CustomPainter {
  const _PintorHueco({required this.hueco, required this.color});

  final Rect? hueco;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final fondo = Path()..addRect(Offset.zero & size);
    final h = hueco;
    final path = h == null
        ? fondo
        : Path.combine(
            PathOperation.difference,
            fondo,
            Path()
              ..addRRect(RRect.fromRectAndRadius(h, const Radius.circular(16))),
          );
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_PintorHueco anterior) =>
      anterior.hueco != hueco || anterior.color != color;
}
