import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../core/router/app_router.dart';
import '../../core/theme/app_theme.dart';
import '../../core/utils/dinero.dart';
import '../../core/widgets/icono_circular.dart';
import '../../data/local/app_database.dart';
import '../../data/repositories/libros_repository.dart';
import '../../domain/enums.dart';
import '../../l10n/app_localizations.dart';
import 'movimientos_providers.dart';

/// "Hoy", "Ayer" o la fecha larga ("jueves, 11 de diciembre").
String etiquetaDia(DateTime dia, AppLocalizations t, String locale) {
  final hoy = DateUtils.dateOnly(DateTime.now());
  final d = DateUtils.dateOnly(dia);
  if (d == hoy) return t.movHoy;
  if (d == hoy.subtract(const Duration(days: 1))) return t.movAyer;
  final formato = d.year == hoy.year
      ? DateFormat.MMMMEEEEd(locale)
      : DateFormat.yMMMMEEEEd(locale);
  return formato.format(d);
}

/// Agrupa movimientos (ya ordenados) por día local.
List<(DateTime, List<Movimiento>)> agruparPorDia(List<Movimiento> movs) {
  final grupos = <(DateTime, List<Movimiento>)>[];
  for (final m in movs) {
    final dia = DateUtils.dateOnly(
      DateTime.fromMillisecondsSinceEpoch(m.fecha),
    );
    if (grupos.isEmpty || grupos.last.$1 != dia) {
      grupos.add((dia, [m]));
    } else {
      grupos.last.$2.add(m);
    }
  }
  return grupos;
}

class EncabezadoDia extends StatelessWidget {
  const EncabezadoDia(this.dia, {super.key});

  final DateTime dia;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final texto =
        etiquetaDia(dia, t, Localizations.localeOf(context).toString());
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
      child: Text(
        texto[0].toUpperCase() + texto.substring(1),
        style: theme.textTheme.labelLarge
            ?.copyWith(color: theme.colorScheme.primary),
      ),
    );
  }
}

class FilaMovimiento extends StatelessWidget {
  const FilaMovimiento({
    super.key,
    required this.movimiento,
    required this.catalogo,
    required this.formato,
  });

  final Movimiento movimiento;
  final Catalogo catalogo;

  /// Si la moneda de la cuenta no está en el catálogo (no debería pasar).
  final FormatoMoneda formato;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final m = movimiento;
    final categoria = catalogo.categorias[m.categoriaId];
    final cuenta = catalogo.cuentas[m.cuentaId];
    final destino = catalogo.cuentas[m.cuentaDestinoId];

    final (String titulo, String? icono, int? color) = switch (m.tipo) {
      TipoMovimiento.transferencia => (
          t.movTransferencia,
          'transferencia',
          null
        ),
      TipoMovimiento.ajuste => (t.movAjuste, 'ajuste', null),
      _ when m.dividido => (t.movDividido, 'dividido', null),
      _ => (categoria?.nombre ?? '—', categoria?.icono, categoria?.color),
    };
    final padre = catalogo.categorias[categoria?.padreId];

    final detalles = [
      if (padre != null) padre.nombre,
      if (m.tipo == TipoMovimiento.transferencia)
        '${cuenta?.nombre ?? '—'} → ${destino?.nombre ?? '—'}'
      else
        cuenta?.nombre ?? '—',
      if (m.nota != null && m.nota!.isNotEmpty) m.nota!,
    ];

    final (String signo, Color? colorMonto) = switch (m.tipo) {
      TipoMovimiento.ingreso => ('+', AppTheme.ingreso),
      TipoMovimiento.gasto => ('−', AppTheme.gasto),
      // El ajuste lleva signo propio: se muestra como entrada o salida.
      TipoMovimiento.ajuste when m.monto > 0 => ('+', AppTheme.ingreso),
      TipoMovimiento.ajuste => ('−', AppTheme.gasto),
      _ => ('', null),
    };

    final moneda = catalogo.monedaDe(m.cuentaId);
    final formatoMonto = moneda?.formato ?? formato;
    final monto = Text(
      '$signo${formatearMonto(m.monto.abs(), formatoMonto)}',
      style: theme.textTheme.titleMedium?.copyWith(color: colorMonto),
    );
    return ListTile(
      leading: IconoCircular(icono: icono, color: color),
      title: Text(titulo, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        detalles.join(' · '),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      // Con varias monedas, el código debajo del monto ("$" puede ser USD o
      // CUP).
      trailing: catalogo.variasMonedas && moneda != null
          ? Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                monto,
                Text(
                  moneda.codigo,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            )
          : monto,
      onTap: () => context.push(Rutas.movimiento(m.id)),
    );
  }
}
