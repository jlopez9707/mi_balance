import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../data/repositories/ajustes_repository.dart';

/// Tamaño de letra de la app (RF-20). Se multiplica por el del sistema.
/// Se guarda por `name`: no renombrar.
enum TamanoFuente {
  pequena(0.9),
  normal(1),
  grande(1.15),
  muyGrande(1.3);

  const TamanoFuente(this.factor);

  final double factor;
}

/// Tamaño leído de `ajustes` antes de arrancar (ver `main.dart`).
final tamanoInicialProvider =
    Provider<TamanoFuente>((ref) => TamanoFuente.normal);

final tamanoFuenteProvider =
    NotifierProvider<TamanoFuenteNotifier, TamanoFuente>(
  TamanoFuenteNotifier.new,
);

class TamanoFuenteNotifier extends Notifier<TamanoFuente> {
  @override
  TamanoFuente build() => ref.watch(tamanoInicialProvider);

  Future<void> set(TamanoFuente tamano) async {
    state = tamano;
    await ref
        .read(ajustesRepositoryProvider)
        .guardar(ClavesAjustes.tamanoFuente, tamano.name);
  }

  /// Tras restaurar un respaldo.
  Future<void> recargar() async =>
      state = await cargarTamanoGuardado(ref.read(ajustesRepositoryProvider));
}

Future<TamanoFuente> cargarTamanoGuardado(AjustesRepository ajustes) async =>
    TamanoFuente.values
        .asNameMap()[await ajustes.leer(ClavesAjustes.tamanoFuente)] ??
    TamanoFuente.normal;
