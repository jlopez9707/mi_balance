import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../data/repositories/ajustes_repository.dart';
import '../../domain/recordatorio_respaldo.dart';

/// Modo de almacenamiento, último respaldo y "más tarde" (RF-16).
final estadoRespaldoProvider = StreamProvider<EstadoRespaldo>(
  (ref) => ref.watch(ajustesRepositoryProvider).observarVarias({
    ClavesAjustes.modoAlmacenamiento,
    ClavesAjustes.ultimoRespaldo,
    ClavesAjustes.respaldoPospuestoHasta,
  }).map(
    (v) => EstadoRespaldo(
      modo: ModoAlmacenamiento.values
              .asNameMap()[v[ClavesAjustes.modoAlmacenamiento]] ??
          ModoAlmacenamiento.soloLocal,
      ultimo: _fecha(v[ClavesAjustes.ultimoRespaldo]),
      pospuestoHasta: _fecha(v[ClavesAjustes.respaldoPospuestoHasta]),
    ),
  ),
);

DateTime? _fecha(String? ms) {
  final n = int.tryParse(ms ?? '');
  return n == null ? null : DateTime.fromMillisecondsSinceEpoch(n);
}
