import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/widgets/empty_state.dart';
import '../../core/widgets/icono_circular.dart';
import '../../data/local/app_database.dart';
import '../../domain/enums.dart';
import '../../l10n/app_localizations.dart';
import 'categorias_providers.dart';

class CategoriasScreen extends StatelessWidget {
  const CategoriasScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return DefaultTabController(
      length: 2,
      child: Builder(
        builder: (context) => Scaffold(
          appBar: AppBar(
            title: Text(t.ajustesCategorias),
            bottom: TabBar(
              tabs: [
                Tab(text: t.categoriasGastos),
                Tab(text: t.categoriasIngresos),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              final tipo = DefaultTabController.of(context).index == 0
                  ? TipoCategoria.gasto
                  : TipoCategoria.ingreso;
              context.go(Rutas.categoriaNueva(tipo));
            },
            icon: const Icon(Icons.add),
            label: Text(t.categoriaNueva),
          ),
          body: const TabBarView(
            children: [
              _ListaCategorias(tipo: TipoCategoria.gasto),
              _ListaCategorias(tipo: TipoCategoria.ingreso),
            ],
          ),
        ),
      ),
    );
  }
}

class _ListaCategorias extends ConsumerWidget {
  const _ListaCategorias({required this.tipo});

  final TipoCategoria tipo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context);
    final categorias = ref.watch(categoriasProvider(tipo));

    return switch (categorias) {
      AsyncData(value: final todas) => () {
          final grupos = agruparActivas(todas);
          final archivadas = todas.where((c) => c.archivada).toList();
          final nombres = {for (final c in todas) c.id: c.nombre};
          if (grupos.isEmpty && archivadas.isEmpty) {
            return EmptyState(
              icon: Icons.category_outlined,
              title: t.categoriasVaciasTitulo,
              message: t.categoriasVaciasMensaje,
            );
          }
          return ListView(
            padding: const EdgeInsets.only(bottom: 96),
            children: [
              for (final (padre, hijas) in grupos) ...[
                ListTile(
                  leading:
                      IconoCircular(icono: padre.icono, color: padre.color),
                  title: Text(padre.nombre),
                  trailing: IconButton(
                    tooltip: t.categoriaAgregarSub,
                    icon: const Icon(Icons.add),
                    onPressed: () => context.go(
                      Rutas.categoriaNueva(tipo, padreId: padre.id),
                    ),
                  ),
                  onTap: () => context.go(Rutas.categoria(padre.id)),
                ),
                for (final hija in hijas)
                  ListTile(
                    contentPadding: const EdgeInsets.only(left: 56, right: 16),
                    leading: IconoCircular(
                      icono: hija.icono,
                      color: hija.color,
                      radio: 16,
                    ),
                    title: Text(hija.nombre),
                    onTap: () => context.go(Rutas.categoria(hija.id)),
                  ),
              ],
              if (archivadas.isNotEmpty)
                ExpansionTile(
                  title: Text(t.archivadas(archivadas.length)),
                  children: [
                    for (final c in archivadas)
                      _FilaArchivada(
                        categoria: c,
                        nombrePadre: nombres[c.padreId],
                      ),
                  ],
                ),
            ],
          );
        }(),
      AsyncError() => Center(child: Text(t.errorGuardar)),
      _ => const Center(child: CircularProgressIndicator()),
    };
  }
}

class _FilaArchivada extends StatelessWidget {
  const _FilaArchivada({required this.categoria, this.nombrePadre});

  final Categoria categoria;
  final String? nombrePadre;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    return ListTile(
      leading: IconoCircular(icono: categoria.icono, color: categoria.color),
      title: Text(categoria.nombre),
      subtitle:
          nombrePadre == null ? null : Text(t.subcategoriaDe(nombrePadre!)),
      onTap: () => context.go(Rutas.categoria(categoria.id)),
    );
  }
}
