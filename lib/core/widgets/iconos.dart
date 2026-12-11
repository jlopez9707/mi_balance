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
    // Generales (para categorías personalizadas)
    'mercado': Icons.shopping_cart,
    'compras': Icons.shopping_bag,
    'cafe': Icons.local_cafe,
    'bar': Icons.local_bar,
    'gasolina': Icons.local_gas_station,
    'taxi': Icons.local_taxi,
    'auto': Icons.directions_car,
    'moto': Icons.two_wheeler,
    'avion': Icons.flight,
    'hotel': Icons.hotel,
    'alquiler': Icons.key,
    'luz': Icons.lightbulb,
    'agua': Icons.water_drop,
    'gas': Icons.local_fire_department,
    'internet': Icons.wifi,
    'reparaciones': Icons.build,
    'tecnologia': Icons.devices,
    'medico': Icons.medical_services,
    'gimnasio': Icons.fitness_center,
    'belleza': Icons.spa,
    'mascota': Icons.pets,
    'bebe': Icons.child_friendly,
    'cine': Icons.movie,
    'musica': Icons.music_note,
    'juegos': Icons.sports_esports,
    'deporte': Icons.sports_soccer,
    'libros': Icons.menu_book,
    'impuestos': Icons.gavel,
    'seguro': Icons.shield,
    'donaciones': Icons.favorite,
    'prestamo': Icons.handshake,
    'inversion': Icons.trending_up,
    'premio': Icons.emoji_events,
    'trabajo': Icons.business_center,
    'etiqueta': Icons.label,
    // Tipos de movimiento sin categoría
    'transferencia': Icons.swap_horiz,
    'dividido': Icons.call_split,
    'ajuste': Icons.tune,
  };

  static IconData de(String? clave) => catalogo[clave] ?? Icons.label_outline;
}
