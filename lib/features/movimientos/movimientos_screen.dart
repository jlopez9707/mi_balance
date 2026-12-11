import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/settings/moneda_activa_provider.dart';
import '../../core/widgets/empty_state.dart';
import '../../data/local/app_database.dart';
import '../../data/repositories/libros_repository.dart';
import '../../l10n/app_localizations.dart';
import 'fila_movimiento.dart';
import 'movimientos_providers.dart';

/// Historial agrupado por día, de [movimientosPorPagina] en
/// [movimientosPorPagina]: al acercarse al final se cargan más solos.
/// (Filtros y búsqueda: Etapa 5.)
class MovimientosScreen extends ConsumerWidget {
  const MovimientosScreen({super.key});

  /// Distancia al final (px) a la que se piden más movimientos.
  static const _margenCarga = 600.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final pagina = ref.watch(movimientosProvider);
    final catalogo = ref.watch(catalogoProvider);
    final formato = ref.watch(monedaActivaProvider).value?.formato;
    final datos = pagina.value;

    Widget cuerpo;
    if (datos == null || catalogo == null || formato == null) {
      cuerpo = const Center(child: CircularProgressIndicator());
    } else if (datos.movimientos.isEmpty) {
      cuerpo = EmptyState(
        icon: Icons.receipt_long_outlined,
        title: t.movimientosVacioTitulo,
        message: t.movimientosVacioMensaje,
      );
    } else {
      // Lista plana: encabezados de día y movimientos.
      final filas = <Object>[
        for (final (dia, movs) in agruparPorDia(datos.movimientos)) ...[
          dia,
          ...movs,
        ],
      ];
      cuerpo = NotificationListener<ScrollNotification>(
        onNotification: (n) {
          if (datos.hayMas &&
              !pagina.isLoading &&
              n.metrics.extentAfter < _margenCarga) {
            ref.read(limiteMovimientosProvider.notifier).cargarMas();
          }
          return false;
        },
        child: ListView.builder(
          padding: const EdgeInsets.only(bottom: 96),
          itemCount: filas.length + (datos.hayMas ? 1 : 0),
          itemBuilder: (context, i) {
            if (i == filas.length) {
              return const Padding(
                padding: EdgeInsets.all(24),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            final fila = filas[i];
            return fila is DateTime
                ? EncabezadoDia(fila)
                : FilaMovimiento(
                    movimiento: fila as Movimiento,
                    catalogo: catalogo,
                    formato: formato,
                  );
          },
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(t.navMovimientos)),
      body: cuerpo,
    );
  }
}
