import 'package:flutter/material.dart';

import '../../core/widgets/iconos.dart';
import '../../domain/enums.dart';
import '../../l10n/app_localizations.dart';

extension TipoCuentaUi on TipoCuenta {
  /// Clave del catálogo de [Iconos].
  String get claveIcono => switch (this) {
        TipoCuenta.efectivo => 'efectivo',
        TipoCuenta.banco => 'banco',
        TipoCuenta.billeteraDigital => 'billetera_digital',
        TipoCuenta.tarjeta => 'tarjeta',
        TipoCuenta.cripto => 'cripto',
        TipoCuenta.otro => 'otro',
      };

  IconData get icono => Iconos.de(claveIcono);

  String etiqueta(AppLocalizations t) => switch (this) {
        TipoCuenta.efectivo => t.tipoCuentaEfectivo,
        TipoCuenta.banco => t.tipoCuentaBanco,
        TipoCuenta.billeteraDigital => t.tipoCuentaBilleteraDigital,
        TipoCuenta.tarjeta => t.tipoCuentaTarjeta,
        TipoCuenta.cripto => t.tipoCuentaCripto,
        TipoCuenta.otro => t.tipoCuentaOtro,
      };
}
