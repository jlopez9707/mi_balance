import 'package:flutter/material.dart';

import '../../core/utils/dinero.dart';
import '../../domain/enums.dart';
import '../../l10n/app_localizations.dart';
import 'monedas_sugeridas.dart';

/// Valores del formulario de moneda.
class ValoresMoneda {
  const ValoresMoneda({
    required this.codigo,
    required this.nombre,
    required this.simbolo,
    this.decimales = 2,
    this.posicion = PosicionSimbolo.antes,
    this.formatoNumero = FormatoNumero.puntoComa,
  });

  factory ValoresMoneda.desdeSugerida(MonedaSugerida m, AppLocalizations t) =>
      ValoresMoneda(
        codigo: m.codigo,
        nombre: m.nombre(t),
        simbolo: m.simbolo,
        decimales: m.decimales,
      );

  final String codigo;
  final String nombre;
  final String simbolo;
  final int decimales;
  final PosicionSimbolo posicion;
  final FormatoNumero formatoNumero;

  FormatoMoneda get formato => FormatoMoneda(
        simbolo: simbolo.trim(),
        decimales: decimales,
        posicionSimbolo: posicion,
        separadorMiles: formatoNumero.miles,
        separadorDecimal: formatoNumero.decimal,
      );

  ValoresMoneda copyWith({
    String? codigo,
    String? nombre,
    String? simbolo,
    int? decimales,
    PosicionSimbolo? posicion,
    FormatoNumero? formatoNumero,
  }) =>
      ValoresMoneda(
        codigo: codigo ?? this.codigo,
        nombre: nombre ?? this.nombre,
        simbolo: simbolo ?? this.simbolo,
        decimales: decimales ?? this.decimales,
        posicion: posicion ?? this.posicion,
        formatoNumero: formatoNumero ?? this.formatoNumero,
      );
}

/// Formulario de moneda: sugeridas, código, nombre, símbolo, decimales,
/// formato y posición del símbolo, con vista previa.
///
/// El estado vive en el padre ([valores] + [onChanged]) para que sobreviva si
/// el widget se reconstruye (p. ej. al cambiar de página en el asistente).
/// Con [decimalesEditables] en `false` los decimales quedan fijos: cambiarlos
/// después de configurar cambiaría el valor de los montos guardados.
class EditorMoneda extends StatefulWidget {
  const EditorMoneda({
    super.key,
    required this.valores,
    required this.onChanged,
    this.decimalesEditables = true,
  });

  final ValoresMoneda valores;
  final ValueChanged<ValoresMoneda> onChanged;
  final bool decimalesEditables;

  @override
  State<EditorMoneda> createState() => EditorMonedaState();
}

class EditorMonedaState extends State<EditorMoneda> {
  final _form = GlobalKey<FormState>();
  late final _codigo = TextEditingController(text: widget.valores.codigo);
  late final _nombre = TextEditingController(text: widget.valores.nombre);
  late final _simbolo = TextEditingController(text: widget.valores.simbolo);

  bool validar() => _form.currentState!.validate();

  @override
  void dispose() {
    _codigo.dispose();
    _nombre.dispose();
    _simbolo.dispose();
    super.dispose();
  }

  ValoresMoneda get _v => widget.valores;

  void _cambiar(ValoresMoneda nuevos) => widget.onChanged(nuevos);

  void _aplicarSugerida(MonedaSugerida m, AppLocalizations t) {
    var nuevos = _v.copyWith(
      codigo: m.codigo,
      nombre: m.nombre(t),
      simbolo: m.simbolo,
    );
    if (widget.decimalesEditables) {
      nuevos = nuevos.copyWith(decimales: m.decimales);
    }
    _codigo.text = nuevos.codigo;
    _nombre.text = nuevos.nombre;
    _simbolo.text = nuevos.simbolo;
    _cambiar(nuevos);
  }

  void _elegirOtra() {
    _codigo.clear();
    _nombre.clear();
    _simbolo.clear();
    _cambiar(_v.copyWith(codigo: '', nombre: '', simbolo: ''));
  }

  String? _obligatorio(String? v, AppLocalizations t) =>
      (v == null || v.trim().isEmpty) ? t.campoObligatorio : null;

  Widget _etiqueta(String texto) => Padding(
        padding: const EdgeInsets.only(top: 20, bottom: 8),
        child: Text(texto, style: Theme.of(context).textTheme.titleSmall),
      );

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final sugeridaActual = monedasSugeridas
        .where((m) => m.codigo == _v.codigo.trim().toUpperCase())
        .firstOrNull;
    final simbolo = _v.simbolo.trim().isEmpty ? '¤' : _v.simbolo.trim();

    return Form(
      key: _form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DropdownButtonFormField<String>(
            // La clave fuerza a mostrar la moneda que coincide con el código
            // escrito a mano (o "Otra" si no coincide ninguna).
            key: ValueKey(sugeridaActual?.codigo ?? ''),
            initialValue: sugeridaActual?.codigo ?? '',
            isExpanded: true,
            decoration: InputDecoration(labelText: t.monedaElegir),
            items: [
              for (final m in monedasSugeridas)
                DropdownMenuItem(
                  value: m.codigo,
                  child: Text(
                    '${m.codigo} · ${m.nombre(t)} (${m.simbolo})',
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              DropdownMenuItem(
                value: '',
                child: Text(t.monedaPersonalizada),
              ),
            ],
            onChanged: (codigo) {
              final m =
                  monedasSugeridas.where((m) => m.codigo == codigo).firstOrNull;
              m == null ? _elegirOtra() : _aplicarSugerida(m, t);
            },
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: TextFormField(
                  controller: _codigo,
                  decoration: InputDecoration(labelText: t.monedaCodigo),
                  textCapitalization: TextCapitalization.characters,
                  maxLength: 10,
                  onChanged: (v) => _cambiar(_v.copyWith(codigo: v)),
                  validator: (v) => _obligatorio(v, t),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextFormField(
                  controller: _simbolo,
                  decoration: InputDecoration(labelText: t.monedaSimbolo),
                  maxLength: 6,
                  onChanged: (v) => _cambiar(_v.copyWith(simbolo: v)),
                  validator: (v) => _obligatorio(v, t),
                ),
              ),
            ],
          ),
          TextFormField(
            controller: _nombre,
            decoration: InputDecoration(labelText: t.monedaNombre),
            textCapitalization: TextCapitalization.sentences,
            onChanged: (v) => _cambiar(_v.copyWith(nombre: v)),
            validator: (v) => _obligatorio(v, t),
          ),
          _etiqueta(t.monedaDecimales),
          SegmentedButton<int>(
            segments: [
              for (final d in {0, 1, 2, 3, _v.decimales}.toList()..sort())
                ButtonSegment(value: d, label: Text('$d')),
            ],
            selected: {_v.decimales},
            onSelectionChanged: widget.decimalesEditables
                ? (s) => _cambiar(_v.copyWith(decimales: s.first))
                : null,
          ),
          if (!widget.decimalesEditables)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                t.monedaDecimalesFijos,
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
          _etiqueta(t.monedaFormato),
          SegmentedButton<FormatoNumero>(
            segments: [
              for (final f in FormatoNumero.values)
                ButtonSegment(
                  value: f,
                  label: Text('1${f.miles}234${f.decimal}56'),
                ),
            ],
            selected: {_v.formatoNumero},
            onSelectionChanged: (s) =>
                _cambiar(_v.copyWith(formatoNumero: s.first)),
          ),
          _etiqueta(t.monedaPosicion),
          SegmentedButton<PosicionSimbolo>(
            segments: [
              ButtonSegment(
                value: PosicionSimbolo.antes,
                label: Text('$simbolo 100'),
              ),
              ButtonSegment(
                value: PosicionSimbolo.despues,
                label: Text('100 $simbolo'),
              ),
            ],
            selected: {_v.posicion},
            onSelectionChanged: (s) => _cambiar(_v.copyWith(posicion: s.first)),
          ),
          const SizedBox(height: 24),
          Card(
            child: ListTile(
              leading: const Icon(Icons.visibility_outlined),
              title: Text(t.monedaVistaPrevia),
              subtitle: Text(
                formatearMonto(123456, _v.formato),
                style: theme.textTheme.titleLarge,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
