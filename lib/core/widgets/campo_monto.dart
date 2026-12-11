import 'package:flutter/material.dart';

import '../../domain/enums.dart';
import '../../domain/reglas.dart';
import '../../l10n/app_localizations.dart';
import '../utils/dinero.dart';
import '../utils/dinero_entrada.dart';

/// Campo para escribir un monto en la moneda indicada.
/// Acepta "," o "." como decimal (ver `parsearMontoEscrito`).
class CampoMonto extends StatelessWidget {
  const CampoMonto({
    super.key,
    required this.controller,
    required this.formato,
    required this.etiqueta,
    this.ayuda,
    this.permitirVacio = true,
    this.permitirNegativo = true,
  });

  final TextEditingController controller;
  final FormatoMoneda formato;
  final String etiqueta;
  final String? ayuda;
  final bool permitirVacio;
  final bool permitirNegativo;

  /// Texto inicial para editar un monto guardado (sin miles: "1234,56").
  static String textoInicial(int monto, FormatoMoneda formato) => monto == 0
      ? ''
      : formatearMonto(
          monto,
          FormatoMoneda(
            simbolo: '',
            decimales: formato.decimales,
            separadorMiles: '',
            separadorDecimal: formato.separadorDecimal,
          ),
          conSimbolo: false,
        );

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final simbolo = formato.simbolo;
    final antes = formato.posicionSimbolo == PosicionSimbolo.antes;
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: etiqueta,
        helperText: ayuda,
        helperMaxLines: 3,
        hintText: formatearMonto(0, formato, conSimbolo: false),
        prefixText: antes && simbolo.isNotEmpty ? '$simbolo ' : null,
        suffixText: !antes && simbolo.isNotEmpty ? ' $simbolo' : null,
      ),
      keyboardType: TextInputType.numberWithOptions(
        decimal: formato.decimales > 0,
        signed: permitirNegativo,
      ),
      validator: (v) {
        if (v == null || v.trim().isEmpty) {
          return permitirVacio ? null : t.montoInvalido;
        }
        final monto = parsearMontoEscrito(v, formato.decimales);
        if (monto == null || (!permitirNegativo && monto < 0)) {
          return t.montoInvalido;
        }
        if (monto.abs() > montoMaximo) return t.errMontoDemasiadoGrande;
        return null;
      },
    );
  }
}
