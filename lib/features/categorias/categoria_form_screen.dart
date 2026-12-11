import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/settings/libro_activo.dart';
import '../../core/widgets/colores.dart';
import '../../core/widgets/dialogos.dart';
import '../../core/widgets/selectores.dart';
import '../../data/local/app_database.dart';
import '../../data/providers.dart';
import '../../data/repositories/resultado_borrado.dart';
import '../../domain/enums.dart';
import '../../l10n/app_localizations.dart';
import 'categorias_providers.dart';

/// Crear (con [tipo] y opcionalmente [padreId]) o editar ([categoriaId]).
class CategoriaFormScreen extends ConsumerStatefulWidget {
  const CategoriaFormScreen({
    super.key,
    this.categoriaId,
    this.tipo = TipoCategoria.gasto,
    this.padreId,
  });

  final String? categoriaId;
  final TipoCategoria tipo;
  final String? padreId;

  @override
  ConsumerState<CategoriaFormScreen> createState() =>
      _CategoriaFormScreenState();
}

class _CategoriaFormScreenState extends ConsumerState<CategoriaFormScreen> {
  final _form = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  late TipoCategoria _tipo = widget.tipo;
  late String? _padreId = widget.padreId;
  String? _icono;
  int? _color;
  Categoria? _categoria;
  bool _cargando = true;
  bool _guardando = false;

  bool get _esNueva => widget.categoriaId == null;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    if (_esNueva) {
      // Una subcategoría hereda el color de su categoría principal.
      final padre = widget.padreId == null
          ? null
          : await ref.read(categoriasRepositoryProvider).porId(widget.padreId!);
      setState(() {
        _icono = padre?.icono ?? 'etiqueta';
        _color = padre?.color ?? paletaColores.first;
        _cargando = false;
      });
      return;
    }
    final c =
        await ref.read(categoriasRepositoryProvider).porId(widget.categoriaId!);
    if (!mounted) return;
    if (c == null) {
      context.pop();
      return;
    }
    setState(() {
      _categoria = c;
      _nombre.text = c.nombre;
      _tipo = c.tipo;
      _padreId = c.padreId;
      _icono = c.icono;
      _color = c.color;
      _cargando = false;
    });
  }

  @override
  void dispose() {
    _nombre.dispose();
    super.dispose();
  }

  Future<void> _ejecutar(Future<void> Function() accion) async {
    final t = AppLocalizations.of(context);
    setState(() => _guardando = true);
    try {
      await accion();
    } catch (_) {
      if (mounted) avisar(context, t.errorGuardar);
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  Future<void> _guardar() async {
    if (!_form.currentState!.validate()) return;
    final repo = ref.read(categoriasRepositoryProvider);
    await _ejecutar(() async {
      if (_esNueva) {
        await repo.crear(
          libroId: ref.read(libroActivoIdProvider),
          tipo: _tipo,
          nombre: _nombre.text.trim(),
          padreId: _padreId,
          icono: _icono,
          color: _color,
        );
      } else {
        await repo.editar(
          _categoria!.id,
          nombre: _nombre.text.trim(),
          icono: Value(_icono),
          color: Value(_color),
        );
      }
      if (mounted) context.pop();
    });
  }

  Future<void> _alternarArchivo() async {
    final t = AppLocalizations.of(context);
    final archivar = !_categoria!.archivada;
    await _ejecutar(() async {
      await ref
          .read(categoriasRepositoryProvider)
          .archivar(_categoria!.id, archivada: archivar);
      if (!mounted) return;
      avisar(context, archivar ? t.categoriaArchivada : t.categoriaRestaurada);
      context.pop();
    });
  }

  Future<void> _eliminar() async {
    final t = AppLocalizations.of(context);
    final ok = await confirmar(
      context,
      titulo: t.categoriaEliminarTitulo,
      mensaje: t.categoriaEliminarMensaje,
      accion: t.eliminar,
    );
    if (!ok || !mounted) return;
    await _ejecutar(() async {
      final resultado =
          await ref.read(categoriasRepositoryProvider).eliminar(_categoria!.id);
      if (!mounted) return;
      avisar(
        context,
        resultado == ResultadoBorrado.eliminado
            ? t.categoriaEliminada
            : t.categoriaArchivadaPorUso,
      );
      context.pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final categoria = _categoria;
    final todas = ref.watch(categoriasProvider(_tipo)).value ?? const [];
    final principales = agruparActivas(todas)
        .map((g) => g.$1)
        .where((c) => c.id != categoria?.id)
        .toList();
    final nombrePadre =
        todas.where((c) => c.id == _padreId).firstOrNull?.nombre;

    final titulo = !_esNueva
        ? t.categoriaEditar
        : (_padreId == null ? t.categoriaNueva : t.subcategoriaNueva);

    return Scaffold(
      appBar: AppBar(
        title: Text(titulo),
        actions: [
          if (categoria != null)
            PopupMenuButton<String>(
              enabled: !_guardando,
              onSelected: (accion) =>
                  accion == 'archivar' ? _alternarArchivo() : _eliminar(),
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'archivar',
                  child: Text(categoria.archivada ? t.desarchivar : t.archivar),
                ),
                PopupMenuItem(value: 'eliminar', child: Text(t.eliminar)),
              ],
            ),
        ],
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _form,
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  Text(
                    _tipo == TipoCategoria.gasto
                        ? t.categoriasGastos
                        : t.categoriasIngresos,
                    style: theme.textTheme.labelLarge
                        ?.copyWith(color: theme.colorScheme.primary),
                  ),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _nombre,
                    autofocus: _esNueva,
                    decoration: InputDecoration(labelText: t.categoriaNombre),
                    textCapitalization: TextCapitalization.sentences,
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? t.campoObligatorio
                        : null,
                  ),
                  const SizedBox(height: 20),
                  // La categoría principal solo se elige al crear.
                  if (_esNueva)
                    DropdownButtonFormField<String?>(
                      initialValue: _padreId,
                      isExpanded: true,
                      decoration: InputDecoration(labelText: t.categoriaPadre),
                      items: [
                        DropdownMenuItem(
                          value: null,
                          child: Text(
                            t.categoriaPadreNinguna,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        for (final c in principales)
                          DropdownMenuItem(
                            value: c.id,
                            child: Text(
                              c.nombre,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                      ],
                      onChanged: (v) => setState(() => _padreId = v),
                    )
                  else if (nombrePadre != null)
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.subdirectory_arrow_right),
                      title: Text(t.subcategoriaDe(nombrePadre)),
                    ),
                  const SizedBox(height: 12),
                  SelectorIcono(
                    icono: _icono,
                    color: _color,
                    onChanged: (v) => setState(() => _icono = v),
                  ),
                  const SizedBox(height: 12),
                  Text(t.color, style: theme.textTheme.titleSmall),
                  const SizedBox(height: 12),
                  SelectorColor(
                    color: _color,
                    onChanged: (v) => setState(() => _color = v),
                  ),
                ],
              ),
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
          child: FilledButton(
            onPressed: _guardando || _cargando ? null : _guardar,
            child: Text(t.guardar),
          ),
        ),
      ),
    );
  }
}
