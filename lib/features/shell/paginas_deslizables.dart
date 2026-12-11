import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Contenedor de las pestañas principales: permite cambiar de pestaña
/// deslizando hacia los lados y se mantiene sincronizado con la barra
/// inferior. Cada pestaña conserva su estado (navegador propio).
///
/// El gesto solo está activo en la pantalla raíz de cada pestaña; dentro de
/// pantallas internas (p. ej. Ajustes → Moneda) se desactiva.
class PaginasDeslizables extends StatefulWidget {
  const PaginasDeslizables({
    super.key,
    required this.shell,
    required this.children,
    required this.rutasRaiz,
  });

  final StatefulNavigationShell shell;
  final List<Widget> children;

  /// Ruta raíz de cada pestaña, en el mismo orden que [children].
  final List<String> rutasRaiz;

  @override
  State<PaginasDeslizables> createState() => _PaginasDeslizablesState();
}

class _PaginasDeslizablesState extends State<PaginasDeslizables> {
  late final _paginas = PageController(initialPage: widget.shell.currentIndex);

  /// Evita que la animación provocada por la barra vuelva a cambiar de rama.
  bool _moviendoPorCodigo = false;

  @override
  void didUpdateWidget(PaginasDeslizables anterior) {
    super.didUpdateWidget(anterior);
    final destino = widget.shell.currentIndex;
    if (_paginas.hasClients && _paginas.page?.round() != destino) {
      _irA(destino);
    }
  }

  @override
  void dispose() {
    _paginas.dispose();
    super.dispose();
  }

  Future<void> _irA(int indice) async {
    _moviendoPorCodigo = true;
    final actual = _paginas.page?.round() ?? indice;
    if ((actual - indice).abs() == 1) {
      await _paginas.animateToPage(
        indice,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    } else {
      _paginas.jumpToPage(indice);
    }
    _moviendoPorCodigo = false;
  }

  void _alCambiarPagina(int indice) {
    if (_moviendoPorCodigo || indice == widget.shell.currentIndex) return;
    widget.shell.goBranch(indice);
  }

  @override
  Widget build(BuildContext context) {
    final ruta =
        GoRouter.of(context).routerDelegate.currentConfiguration.uri.path;
    final enRaiz = widget.rutasRaiz.contains(ruta);

    return PageView(
      controller: _paginas,
      physics: enRaiz
          ? const PageScrollPhysics()
          : const NeverScrollableScrollPhysics(),
      onPageChanged: _alCambiarPagina,
      children: [
        for (final hijo in widget.children) _MantenerViva(child: hijo),
      ],
    );
  }
}

/// Evita que el PageView destruya las pestañas que salen de la pantalla.
class _MantenerViva extends StatefulWidget {
  const _MantenerViva({required this.child});

  final Widget child;

  @override
  State<_MantenerViva> createState() => _MantenerVivaState();
}

class _MantenerVivaState extends State<_MantenerViva>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
