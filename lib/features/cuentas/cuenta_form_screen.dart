import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/router/app_router.dart';
import '../../core/settings/libro_activo.dart';
import '../../core/settings/moneda_activa_provider.dart';
import '../../core/utils/dinero.dart';
import '../../core/utils/dinero_entrada.dart';
import '../../core/widgets/campo_monto.dart';
import '../../core/widgets/dialogos.dart';
import '../../core/widgets/selectores.dart';
import '../../data/local/app_database.dart';
import '../../data/providers.dart';
import '../../data/repositories/libros_repository.dart';
import '../../data/repositories/resultado_borrado.dart';
import '../../domain/cambio_moneda.dart';
import '../../domain/enums.dart';
import '../../domain/reglas.dart';
import '../../l10n/app_localizations.dart';
import '../movimientos/mensajes.dart';
import 'tipo_cuenta_ui.dart';

/// Crear (sin [cuentaId]) o editar una cuenta.
class CuentaFormScreen extends ConsumerStatefulWidget {
  const CuentaFormScreen({super.key, this.cuentaId});

  final String? cuentaId;

  @override
  ConsumerState<CuentaFormScreen> createState() => _CuentaFormScreenState();
}

class _CuentaFormScreenState extends ConsumerState<CuentaFormScreen> {
  final _form = GlobalKey<FormState>();
  final _nombre = TextEditingController();
  final _saldo = TextEditingController();
  TipoCuenta _tipo = TipoCuenta.efectivo;
  bool _nombreEditado = false;
  bool _incluirEnTotal = true;
  String? _icono;
  int? _color;
  Cuenta? _cuenta;
  String? _monedaId;

  /// Con movimientos, cambiar la moneda pide confirmación: los números se
  /// conservan, sin tasas.
  bool _tieneMovimientos = false;

  /// Con transferencias la moneda no se cambia (quedarían entre monedas).
  bool _tieneTransferencias = false;

  /// Texto del saldo sin cambios del usuario (para saber si lo editó).
  String _saldoSinEditar = '';

  /// Saldo calculado al abrir la cuenta para editarla.
  int _saldoActual = 0;
  bool _cargando = true;
  bool _guardando = false;

  bool get _esNueva => widget.cuentaId == null;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final principal = await ref.read(monedaActivaProvider.future);
    if (_esNueva) {
      if (!mounted) return;
      _nombre.text = _tipo.etiqueta(AppLocalizations.of(context));
      setState(() {
        _monedaId = principal?.id;
        _cargando = false;
      });
      return;
    }
    final repo = ref.read(cuentasRepositoryProvider);
    final cuenta = await repo.porId(widget.cuentaId!);
    if (!mounted) return;
    if (cuenta == null) {
      context.pop();
      return;
    }
    final saldos = await repo.saldos(cuenta.libroId);
    final tieneMovimientos = await repo.tieneMovimientos(cuenta.id);
    final tieneTransferencias = await repo.tieneTransferencias(cuenta.id);
    final moneda =
        await ref.read(librosRepositoryProvider).moneda(cuenta.monedaId);
    if (!mounted) return;
    setState(() {
      _cuenta = cuenta;
      _monedaId = cuenta.monedaId;
      _tieneMovimientos = tieneMovimientos;
      _tieneTransferencias = tieneTransferencias;
      _nombre.text = cuenta.nombre;
      _nombreEditado = true;
      _tipo = cuenta.tipo;
      _incluirEnTotal = cuenta.incluirEnTotal;
      _icono = cuenta.icono;
      _color = cuenta.color;
      _saldoActual = saldos.saldoDe(cuenta.id);
      if (moneda != null) {
        _saldo.text = CampoMonto.textoInicial(_saldoActual, moneda.formato);
        _saldoSinEditar = _saldo.text;
      }
      _cargando = false;
    });
  }

  @override
  void dispose() {
    _nombre.dispose();
    _saldo.dispose();
    super.dispose();
  }

  Future<void> _ejecutar(Future<void> Function() accion) async {
    final t = AppLocalizations.of(context);
    setState(() => _guardando = true);
    try {
      await accion();
    } on ReglaIncumplida catch (e) {
      if (mounted) avisar(context, mensajeRegla(e.motivo, t));
    } catch (_) {
      if (mounted) avisar(context, t.errorGuardar);
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  Future<void> _guardar(FormatoMoneda formato) async {
    if (!_form.currentState!.validate()) return;
    final repo = ref.read(cuentasRepositoryProvider);
    final saldo = parsearMontoEscrito(_saldo.text, formato.decimales) ?? 0;
    await _ejecutar(() async {
      if (_esNueva) {
        await repo.crear(
          libroId: ref.read(libroActivoIdProvider),
          monedaId: _monedaId!,
          nombre: _nombre.text.trim(),
          tipo: _tipo,
          saldoInicial: saldo,
          incluirEnTotal: _incluirEnTotal,
          icono: _icono,
          color: _color,
        );
      } else {
        final cuenta = _cuenta!;
        final cambio = _cambioMoneda;
        if (cambio && _tieneMovimientos && !await _confirmarCambioMoneda()) {
          return;
        }
        if (cambio) await repo.cambiarMoneda(cuenta.id, _monedaId!);
        await repo.editar(
          cuenta.id,
          nombre: _nombre.text.trim(),
          tipo: _tipo,
          incluirEnTotal: _incluirEnTotal,
          icono: Value(_icono),
          color: Value(_color),
          // Sin movimientos, el saldo actual es el inicial: se reemplaza.
          saldoInicial: cambio && !_tieneMovimientos ? saldo : null,
        );
        // El saldo inicial no se edita: si cambia el saldo actual, se
        // registra un ajuste por la diferencia (queda en el historial). Al
        // cambiar de moneda, solo si el usuario escribió otro saldo.
        if (!cambio || (_tieneMovimientos && _saldo.text != _saldoSinEditar)) {
          await ref.read(movimientosRepositoryProvider).ajustarSaldo(
                libroId: cuenta.libroId,
                cuentaId: cuenta.id,
                saldoNuevo: saldo,
              );
        }
      }
      if (mounted) context.pop();
    });
  }

  Future<void> _alternarArchivo() async {
    final t = AppLocalizations.of(context);
    final archivar = !_cuenta!.archivada;
    await _ejecutar(() async {
      await ref
          .read(cuentasRepositoryProvider)
          .archivar(_cuenta!.id, archivada: archivar);
      if (!mounted) return;
      avisar(context, archivar ? t.cuentaArchivada : t.cuentaRestaurada);
      context.pop();
    });
  }

  Future<void> _eliminar() async {
    final t = AppLocalizations.of(context);
    final ok = await confirmar(
      context,
      titulo: t.cuentaEliminarTitulo,
      mensaje: t.cuentaEliminarMensaje,
      accion: t.eliminar,
    );
    if (!ok || !mounted) return;
    await _ejecutar(() async {
      final resultado =
          await ref.read(cuentasRepositoryProvider).eliminar(_cuenta!.id);
      if (!mounted) return;
      avisar(
        context,
        resultado == ResultadoBorrado.eliminado
            ? t.cuentaEliminada
            : t.cuentaArchivadaPorUso,
      );
      context.pop();
    });
  }

  bool get _cambioMoneda => !_esNueva && _monedaId != _cuenta?.monedaId;

  Moneda? _moneda(String? id) =>
      ref.read(monedasProvider).value?.where((m) => m.id == id).firstOrNull;

  /// Elige otra moneda. El número escrito en el saldo se conserva (si la
  /// nueva tiene menos decimales, se redondea).
  void _elegirMoneda(String? id) {
    final antes = _moneda(_monedaId);
    final despues = _moneda(id);
    setState(() {
      _monedaId = id;
      if (antes == null || despues == null) return;
      String convertir(String texto) {
        final monto = parsearMontoEscrito(texto, antes.decimales);
        if (monto == null) return texto;
        return CampoMonto.textoInicial(
          reescalarMonto(monto, antes.decimales, despues.decimales),
          despues.formato,
        );
      }

      final editado = _saldo.text != _saldoSinEditar;
      _saldo.text = convertir(_saldo.text);
      _saldoSinEditar = editado ? convertir(_saldoSinEditar) : _saldo.text;
    });
  }

  /// Texto de la advertencia al cambiar la moneda de una cuenta con
  /// movimientos (sin tasas: solo cambia la etiqueta).
  String? _avisoCambioMoneda(AppLocalizations t) {
    if (!_cambioMoneda || !_tieneMovimientos) return null;
    final antes = _moneda(_cuenta!.monedaId);
    final despues = _moneda(_monedaId);
    if (antes == null || despues == null) return null;
    return [
      t.cuentaCambioMonedaAviso(antes.codigo, despues.codigo),
      if (despues.decimales < antes.decimales)
        t.cuentaCambioMonedaRedondeo(despues.codigo),
    ].join(' ');
  }

  Future<bool> _confirmarCambioMoneda() async {
    final t = AppLocalizations.of(context);
    return confirmar(
      context,
      titulo: t.cuentaCambioMonedaTitulo,
      mensaje: _avisoCambioMoneda(t) ?? '',
      accion: t.cuentaCambiarMoneda,
    );
  }

  /// Abre "Nueva moneda" y, si se crea, la elige para la cuenta.
  Future<void> _agregarMoneda() async {
    final id = await context.push<String>(Rutas.monedaNueva);
    if (id != null && mounted) _elegirMoneda(id);
  }

  /// Al editar, avisa del ajuste que se registrará si cambia el saldo.
  String _ayudaSaldo(AppLocalizations t, FormatoMoneda formato, String texto) {
    if (_esNueva || (_cambioMoneda && !_tieneMovimientos)) {
      return t.cuentaSaldoAyuda;
    }
    final nuevo = parsearMontoEscrito(texto, formato.decimales);
    final base = parsearMontoEscrito(_saldoSinEditar, formato.decimales) ?? 0;
    final diferencia = nuevo == null || texto == _saldoSinEditar
        ? 0
        : nuevo - (_cambioMoneda ? base : _saldoActual);
    if (diferencia == 0) return t.cuentaSaldoEditarAyuda;
    final monto = formatearMonto(diferencia, formato);
    return t.cuentaAjustePrevio(diferencia > 0 ? '+$monto' : monto);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final monedas = ref.watch(monedasProvider).value ?? const <Moneda>[];
    final moneda = monedas.where((m) => m.id == _monedaId).firstOrNull;
    final formato = moneda?.formato;
    final cuenta = _cuenta;
    final monedaEditable = _esNueva || !_tieneTransferencias;
    final aviso = _avisoCambioMoneda(t);

    return Scaffold(
      appBar: AppBar(
        title: Text(_esNueva ? t.cuentasNueva : t.cuentasEditar),
        actions: [
          if (cuenta != null)
            PopupMenuButton<String>(
              enabled: !_guardando,
              onSelected: (accion) =>
                  accion == 'archivar' ? _alternarArchivo() : _eliminar(),
              itemBuilder: (context) => [
                PopupMenuItem(
                  value: 'archivar',
                  child: Text(cuenta.archivada ? t.desarchivar : t.archivar),
                ),
                PopupMenuItem(value: 'eliminar', child: Text(t.eliminar)),
              ],
            ),
        ],
      ),
      body: _cargando || formato == null
          ? const Center(child: CircularProgressIndicator())
          : Form(
              key: _form,
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  TextFormField(
                    controller: _nombre,
                    decoration: InputDecoration(labelText: t.cuentaNombre),
                    textCapitalization: TextCapitalization.sentences,
                    onChanged: (_) => _nombreEditado = true,
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? t.campoObligatorio
                        : null,
                  ),
                  const SizedBox(height: 20),
                  Text(
                    t.cuentaTipo,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final tipo in TipoCuenta.values)
                        ChoiceChip(
                          avatar: Icon(tipo.icono, size: 18),
                          label: Text(tipo.etiqueta(t)),
                          selected: _tipo == tipo,
                          showCheckmark: false,
                          onSelected: (_) => setState(() {
                            _tipo = tipo;
                            if (!_nombreEditado) {
                              _nombre.text = tipo.etiqueta(t);
                            }
                          }),
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  DropdownButtonFormField<String>(
                    key: ValueKey('moneda_cuenta_$_monedaId'),
                    initialValue: _monedaId,
                    isExpanded: true,
                    decoration: InputDecoration(
                      labelText: t.cuentaMoneda,
                      helperText: monedaEditable
                          ? t.cuentaMonedaAyuda
                          : t.cuentaMonedaConTransferencias,
                      helperMaxLines: 3,
                    ),
                    items: [
                      for (final m in monedas)
                        DropdownMenuItem(
                          value: m.id,
                          child: Text(
                            '${m.codigo} · ${m.nombre}',
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                    onChanged: monedaEditable ? _elegirMoneda : null,
                  ),
                  if (aviso != null)
                    Card(
                      key: const Key('aviso_cambio_moneda'),
                      margin: const EdgeInsets.only(top: 12),
                      color: Theme.of(context).colorScheme.errorContainer,
                      child: ListTile(
                        leading: Icon(
                          Icons.warning_amber_rounded,
                          color: Theme.of(context).colorScheme.onErrorContainer,
                        ),
                        title: Text(
                          aviso,
                          style: TextStyle(
                            color:
                                Theme.of(context).colorScheme.onErrorContainer,
                          ),
                        ),
                      ),
                    ),
                  if (monedaEditable)
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: TextButton.icon(
                        onPressed: _agregarMoneda,
                        icon: const Icon(Icons.add),
                        label: Text(t.monedaAgregar),
                      ),
                    ),
                  const SizedBox(height: 12),
                  ValueListenableBuilder(
                    valueListenable: _saldo,
                    builder: (context, valor, _) => CampoMonto(
                      controller: _saldo,
                      formato: formato,
                      etiqueta: t.cuentaSaldoInicial,
                      ayuda: _ayudaSaldo(t, formato, valor.text),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(t.cuentaIncluirEnTotal),
                    subtitle: Text(t.cuentaIncluirEnTotalAyuda),
                    value: _incluirEnTotal,
                    onChanged: (v) => setState(() => _incluirEnTotal = v),
                  ),
                  SelectorIcono(
                    icono: _icono ?? _tipo.claveIcono,
                    color: _color,
                    onChanged: (v) => setState(() => _icono = v),
                  ),
                  const SizedBox(height: 12),
                  Text(t.color, style: Theme.of(context).textTheme.titleSmall),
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
            onPressed:
                _guardando || formato == null ? null : () => _guardar(formato),
            child: Text(t.guardar),
          ),
        ),
      ),
    );
  }
}
