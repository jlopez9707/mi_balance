# Plan de Mi Balance

## Decisiones
- Finanzas personales; base preparada para un futuro "Libro" de negocio.
- Almacenamiento configurable; por defecto **solo local**. Nube (Supabase) en fase 3+.
- MVP con **una sola moneda** elegida en el asistente inicial. Multimoneda y tasas en fase 2.
- Distribución: APK personal; bases listas para Google Play (id fijo, firma, i18n, módulos Pro).

## MVP
Asistente inicial (moneda + primera cuenta) · cuentas y transferencias · categorías y subcategorías ·
ingresos/gastos con calculadora y división en categorías · resumen del mes · historial con filtros ·
reportes (torta y barras) · respaldo/restauración · tema claro/oscuro · tamaño de fuente ·
bienvenida + guía interactiva + pantallas vacías que enseñan (RF-26).

## Fase 2
Multimoneda y tipos de tasa (BCV, USDT, personalizada) · tasa automática por API · presupuestos ·
recurrentes · metas de ahorro · compromisos/cuotas · widget · PIN/huella · exportar CSV/PDF.

## Modelo de datos (MVP)
Convenciones: `id` UUID v7 · `creado_en` / `actualizado_en` (ms UTC) · `eliminado_en` (soft delete) ·
montos en enteros (unidad mínima).

- **libros**: nombre, tipo (personal|negocio), moneda_principal_id, icono, color, orden, archivado
- **monedas**: codigo, nombre, simbolo, decimales, posicion_simbolo
- **cuentas**: libro_id, moneda_id, nombre, tipo, saldo_inicial, incluir_en_total, icono, color, orden, archivada
- **categorias**: libro_id, padre_id, tipo (ingreso|gasto), nombre, icono, color, orden, archivada
- **movimientos**: libro_id, tipo (ingreso|gasto|transferencia|ajuste), fecha, cuenta_id, monto,
  categoria_id?, cuenta_destino_id?, dividido, nota
- **movimiento_partes**: movimiento_id, categoria_id, monto, nota (suma = monto del movimiento)
- **ajustes**: clave, valor

Reglas: el saldo se calcula (no se guarda) · archivar en vez de borrar si hay movimientos ·
transferencias no cuentan como ingreso/gasto.

## Etapas
0. Base del proyecto ← actual
1. Capa de datos (Drift, DAOs, repositorios, pruebas de saldo)
2. Bienvenida + asistente inicial
3. Cuentas y categorías
4. Movimientos (registrar, calculadora, dividir, transferir)
5. Resumen, historial y guía interactiva
6. Reportes
7. Respaldo y ajustes
8. Pulido y APK firmado
