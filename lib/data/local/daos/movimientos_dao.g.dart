// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movimientos_dao.dart';

// ignore_for_file: type=lint
mixin _$MovimientosDaoMixin on DatabaseAccessor<AppDatabase> {
  $MonedasTable get monedas => attachedDatabase.monedas;
  $LibrosTable get libros => attachedDatabase.libros;
  $CuentasTable get cuentas => attachedDatabase.cuentas;
  $CategoriasTable get categorias => attachedDatabase.categorias;
  $MovimientosTable get movimientos => attachedDatabase.movimientos;
  $MovimientoPartesTable get movimientoPartes =>
      attachedDatabase.movimientoPartes;
  MovimientosDaoManager get managers => MovimientosDaoManager(this);
}

class MovimientosDaoManager {
  final _$MovimientosDaoMixin _db;
  MovimientosDaoManager(this._db);
  $$MonedasTableTableManager get monedas =>
      $$MonedasTableTableManager(_db.attachedDatabase, _db.monedas);
  $$LibrosTableTableManager get libros =>
      $$LibrosTableTableManager(_db.attachedDatabase, _db.libros);
  $$CuentasTableTableManager get cuentas =>
      $$CuentasTableTableManager(_db.attachedDatabase, _db.cuentas);
  $$CategoriasTableTableManager get categorias =>
      $$CategoriasTableTableManager(_db.attachedDatabase, _db.categorias);
  $$MovimientosTableTableManager get movimientos =>
      $$MovimientosTableTableManager(_db.attachedDatabase, _db.movimientos);
  $$MovimientoPartesTableTableManager get movimientoPartes =>
      $$MovimientoPartesTableTableManager(
          _db.attachedDatabase, _db.movimientoPartes);
}
