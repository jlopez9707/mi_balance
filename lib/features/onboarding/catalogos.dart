import '../../domain/enums.dart';
import '../../l10n/app_localizations.dart';

/// Categorías que se ofrecen al configurar la app (acordadas el 11/12/2026).
/// [clave] sirve también como clave de icono.
class CategoriaSugerida {
  const CategoriaSugerida(this.clave, this.tipo, this.color);

  final String clave;
  final TipoCategoria tipo;
  final int color;

  String nombre(AppLocalizations t) => switch (clave) {
        'comida' => t.catComida,
        'transporte' => t.catTransporte,
        'casa' => t.catCasa,
        'salud' => t.catSalud,
        'educacion' => t.catEducacion,
        'ropa' => t.catRopa,
        'ocio' => t.catOcio,
        'telefono' => t.catTelefono,
        'familia' => t.catFamilia,
        'comisiones' => t.catComisiones,
        'otros_gastos' => t.catOtrosGastos,
        'sueldo' => t.catSueldo,
        'extras' => t.catExtras,
        'ventas' => t.catVentas,
        'remesas' => t.catRemesas,
        'intereses' => t.catIntereses,
        'otros_ingresos' => t.catOtrosIngresos,
        _ => clave,
      };
}

const categoriasSugeridas = [
  CategoriaSugerida('comida', TipoCategoria.gasto, 0xFFE57373),
  CategoriaSugerida('transporte', TipoCategoria.gasto, 0xFF64B5F6),
  CategoriaSugerida('casa', TipoCategoria.gasto, 0xFFA1887F),
  CategoriaSugerida('salud', TipoCategoria.gasto, 0xFFF06292),
  CategoriaSugerida('educacion', TipoCategoria.gasto, 0xFF7986CB),
  CategoriaSugerida('ropa', TipoCategoria.gasto, 0xFFBA68C8),
  CategoriaSugerida('ocio', TipoCategoria.gasto, 0xFFFFB74D),
  CategoriaSugerida('telefono', TipoCategoria.gasto, 0xFF4DD0E1),
  CategoriaSugerida('familia', TipoCategoria.gasto, 0xFFFF8A65),
  CategoriaSugerida('comisiones', TipoCategoria.gasto, 0xFF90A4AE),
  CategoriaSugerida('otros_gastos', TipoCategoria.gasto, 0xFFBDBDBD),
  CategoriaSugerida('sueldo', TipoCategoria.ingreso, 0xFF66BB6A),
  CategoriaSugerida('extras', TipoCategoria.ingreso, 0xFF26A69A),
  CategoriaSugerida('ventas', TipoCategoria.ingreso, 0xFF9CCC65),
  CategoriaSugerida('remesas', TipoCategoria.ingreso, 0xFF42A5F5),
  CategoriaSugerida('intereses', TipoCategoria.ingreso, 0xFFFFCA28),
  CategoriaSugerida('otros_ingresos', TipoCategoria.ingreso, 0xFFBDBDBD),
];
