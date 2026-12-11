import 'package:flutter/material.dart';

/// Catálogo de iconos para cuentas y categorías. En la base se guarda la
/// **clave** (texto), nunca el código del icono, para poder cambiar iconos
/// sin migrar datos. No renombrar claves existentes.
abstract final class Iconos {
  static const Map<String, IconData> catalogo = {
    // Categorías de gasto
    'comida': Icons.restaurant,
    'transporte': Icons.directions_bus,
    'casa': Icons.home,
    'salud': Icons.local_pharmacy,
    'educacion': Icons.school,
    'ropa': Icons.checkroom,
    'ocio': Icons.celebration,
    'telefono': Icons.smartphone,
    'familia': Icons.card_giftcard,
    'comisiones': Icons.receipt_long,
    'otros_gastos': Icons.more_horiz,
    // Categorías de ingreso
    'sueldo': Icons.work,
    'extras': Icons.laptop_mac,
    'ventas': Icons.storefront,
    'remesas': Icons.volunteer_activism,
    'intereses': Icons.savings,
    'otros_ingresos': Icons.add_card,
    // Cuentas
    'efectivo': Icons.payments,
    'banco': Icons.account_balance,
    'billetera_digital': Icons.account_balance_wallet,
    'tarjeta': Icons.credit_card,
    'cripto': Icons.currency_bitcoin,
    'otro': Icons.wallet,
  };

  static IconData de(String? clave) => catalogo[clave] ?? Icons.label_outline;
}
