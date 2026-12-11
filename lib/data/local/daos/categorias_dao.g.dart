// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'categorias_dao.dart';

// ignore_for_file: type=lint
mixin _$CategoriasDaoMixin on DatabaseAccessor<AppDatabase> {
  $MonedasTable get monedas => attachedDatabase.monedas;
  $LibrosTable get libros => attachedDatabase.libros;
  $CategoriasTable get categorias => attachedDatabase.categorias;
  $CuentasTable get cuentas => attachedDatabase.cuentas;
  $MovimientosTable get movimientos => attachedDatabase.movimientos;
  $MovimientoPartesTable get movimientoPartes =>
      attachedDatabase.movimientoPartes;
  CategoriasDaoManager get managers => CategoriasDaoManager(this);
}

class CategoriasDaoManager {
  final _$CategoriasDaoMixin _db;
  CategoriasDaoManager(this._db);
  $$MonedasTableTableManager get monedas =>
      $$MonedasTableTableManager(_db.attachedDatabase, _db.monedas);
  $$LibrosTableTableManager get libros =>
      $$LibrosTableTableManager(_db.attachedDatabase, _db.libros);
  $$CategoriasTableTableManager get categorias =>
      $$CategoriasTableTableManager(_db.attachedDatabase, _db.categorias);
  $$CuentasTableTableManager get cuentas =>
      $$CuentasTableTableManager(_db.attachedDatabase, _db.cuentas);
  $$MovimientosTableTableManager get movimientos =>
      $$MovimientosTableTableManager(_db.attachedDatabase, _db.movimientos);
  $$MovimientoPartesTableTableManager get movimientoPartes =>
      $$MovimientoPartesTableTableManager(
          _db.attachedDatabase, _db.movimientoPartes);
}
