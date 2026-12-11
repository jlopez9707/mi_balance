import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/local/app_database.dart';
import '../../data/providers.dart';
import 'sesion_provider.dart';

/// Moneda principal del libro activo; se actualiza al editarla.
final monedaActivaProvider = StreamProvider<Moneda?>((ref) async* {
  final libroId = ref.watch(sesionProvider.select((s) => s.libroActivoId));
  if (libroId == null) {
    yield null;
    return;
  }
  final libros = ref.watch(librosRepositoryProvider);
  final libro = await libros.libro(libroId);
  if (libro == null) {
    yield null;
    return;
  }
  yield* libros.observarMoneda(libro.monedaPrincipalId);
});
