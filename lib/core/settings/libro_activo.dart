import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'sesion_provider.dart';

/// Id del libro activo. Solo usar en pantallas posteriores a la
/// configuración inicial (el router garantiza que existe).
final libroActivoIdProvider = Provider<String>(
  (ref) => ref.watch(sesionProvider.select((s) => s.libroActivoId))!,
);
