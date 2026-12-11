import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/settings/libro_activo.dart';
import '../../data/local/app_database.dart';
import '../../data/providers.dart';
import '../../domain/enums.dart';

/// Todas las categorías de un tipo en el libro activo (archivadas incluidas).
final categoriasProvider =
    StreamProvider.family<List<Categoria>, TipoCategoria>(
  (ref, tipo) => ref.watch(categoriasRepositoryProvider).observar(
        ref.watch(libroActivoIdProvider),
        tipo: tipo,
        incluirArchivadas: true,
      ),
);

/// Categorías principales activas, cada una con sus subcategorías activas.
List<(Categoria, List<Categoria>)> agruparActivas(List<Categoria> todas) {
  final activas = todas.where((c) => !c.archivada).toList();
  return [
    for (final padre in activas.where((c) => c.padreId == null))
      (padre, activas.where((c) => c.padreId == padre.id).toList()),
  ];
}
