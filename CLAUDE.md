# Mi Balance — Contexto del proyecto

> Documento vivo con el contexto completo de la planificación (11/12/2026) y los próximos pasos.
> Si usas Claude Code en VS Code, este archivo se lee automáticamente al abrir el proyecto.
> Actualízalo al cerrar cada etapa.

---

## 1. Resumen

**Mi Balance** es una app Android (Flutter) para gestionar **ingresos, gastos y ganancias personales**.

- **Usuario objetivo inicial:** uso personal del autor (Venezuela), con bases para venderla en el futuro.
- **Principio central:** *offline-first*. Todo funciona sin internet; los datos viven en el teléfono.
- **Puerta abierta:** una futura **versión para negocios** (concepto de "Libro" en el modelo de datos).
- **Nombre:** "Mi Balance" (provisional; puede cambiar). El nombre visible se cambia cuando sea; el id no.
- **Identificador del paquete:** `com.javi9707.finanzas` (neutral, no depende del nombre). **No cambiar.**
- **Paquete Dart / carpeta:** `mi_balance` en `/Users/JAvi9707/proyectos/Personales/mi_balance`.
- **Forma de trabajo acordada:** la IA escribe el código; el autor (con experiencia previa en apps móviles) prueba y revisa. Un commit por etapa.

---

## 2. Decisiones tomadas (registro)

| Tema | Decisión |
|---|---|
| Alcance | Finanzas personales primero; modelo preparado para "Libro" de negocio |
| Plataforma | Android (APK). Flutter deja abierta iOS/web |
| Almacenamiento | **Configurable**, por defecto **solo local**. Modos: Solo local (MVP) · Local + respaldo (MVP) · Sincronización nube (fase 3) · Compartido (fase 4) |
| Monedas | Moneda **principal** elegida en el asistente; desde la mejora post-MVP, **cada cuenta tiene su moneda** (sin tasas: nunca se convierten ni se suman montos de monedas distintas) |
| Multimoneda | Fase 2: monedas configurables, tipos de tasa (BCV, USDT, personalizada), histórico, copia de tasa por movimiento |
| Edición de moneda (MVP) | Se puede editar símbolo, nombre y formato; **no se convierten montos** (implementado en etapa 1) |
| Configuración inicial | **Asistente al inicio** (no monedas precargadas) |
| Tutorial | Sí: bienvenida corta + guía interactiva + ayudas en contexto (RF-26) |
| Stack | **Flutter** (elegido frente a React Native + Expo y Kotlin nativo) |
| Nube futura | Supabase (PostgreSQL, relacional como la base local, RLS para multiusuario) |
| Distribución | APK personal por ahora; bases listas para Google Play (id definitivo, firma, i18n, módulos "Pro") |

### Por qué Flutter (vs React Native + Expo)
Base de datos local madura (Drift), gráficos consistentes (fl_chart), buen rendimiento en teléfonos modestos,
UI idéntica en todos los Android, un solo toolchain. RN+Expo ganaría solo si ya se dominara JS/TS
o si la versión de negocios necesitara un panel web grande compartiendo código.

---

## 3. Análisis de la competencia (resumen)

Apps revisadas: Money Manager (Realbyte), Wallet (BudgetBakers), Monefy, 1Money, Cheles (Venezuela)
y apps de tasas venezolanas (Al Cambio, DolarVZLA con API gratuita, etc.).

**Lo que gusta:** registrar un gasto en segundos, interfaz limpia, gráficos claros.
**Quejas frecuentes:** suscripción para funciones básicas (sync), moneda base no editable (Wallet),
respaldo/restauración confuso y sin migración entre teléfonos (Money Manager, Monefy),
sin dividir transacciones, fuente pequeña, dependencia de sincronización bancaria que falla.

**Diferenciadores de Mi Balance:**
- Básico gratis y sin anuncios; datos del usuario.
- Respaldo/restauración claro en archivo portable.
- Dividir un movimiento en varias categorías.
- Calculadora integrada en el monto.
- Tamaño de fuente ajustable + modo oscuro.
- Registro manual ultrarrápido (sin depender de bancos).
- Fase 2: moneda principal cambiable y varios tipos de tasa (BCV/USDT/personalizada).

---

## 4. Requisitos funcionales

### MVP
| ID | Requisito |
|---|---|
| RF-01 | Registrar ingreso/gasto: monto, fecha, categoría, cuenta, nota |
| RF-02 | Editar y eliminar movimientos (con confirmación) |
| RF-03 | Categorías por defecto + personalizadas (icono, color), subcategorías, archivar |
| RF-04 | Cuentas/billeteras con saldo propio (efectivo, banco, billetera digital, tarjeta, cripto, otro) |
| RF-05 | Transferencias entre cuentas (no cuentan como ingreso/gasto) |
| RF-06 | Resumen: saldo total, ingresos/gastos del mes, ganancia neta |
| RF-07 | Historial con filtros (fecha, categoría, cuenta, tipo) y búsqueda por nota |
| RF-08 | Reportes: torta por categoría, barras ingresos vs gastos por mes |
| RF-09 | Respaldo y restauración en archivo |
| RF-16 | Modo de almacenamiento configurable (MVP: solo local / local + respaldo) |
| RF-17 | Dividir un movimiento en varias categorías |
| RF-19 | Calculadora integrada en el campo de monto |
| RF-20 | Tamaño de fuente ajustable y tema claro/oscuro/sistema |
| RF-25 | Asistente inicial: moneda (código, símbolo, nombre, decimales, formato) + primera cuenta + categorías por defecto |
| RF-26 | Bienvenida (3 pantallas, saltable) + guía interactiva del primer movimiento + avisos de primera vez + pantallas vacías que enseñan + "Ver tutorial de nuevo" en Ajustes |

### Fase 2
RF-10 Multimoneda · RF-11 Presupuestos · RF-12 Recurrentes · RF-13 Exportar CSV/PDF · RF-14 PIN/huella ·
RF-15 Recordatorio diario · RF-18 Tipos de tasa · RF-21 Widget de registro rápido ·
RF-22 Compromisos/cuotas · RF-23 Metas de ahorro · RF-24 Tasa automática por API · respaldo a Google Drive.

### Fase 3 / 4
Sincronización en la nube (login, multidispositivo) · Compartido (varios usuarios por Libro, permisos) · Versión negocios.

### No funcionales
- Offline-first; nada sale del teléfono sin acción explícita del usuario.
- Registrar un gasto en < 5 s (≤ 3 toques).
- Android 8+.
- Montos como **enteros** (unidad mínima), nunca `double`.
- Respaldo automático de Android (Auto Backup) **desactivado** por defecto.

---

## 5. Stack tecnológico

| Capa | Tecnología |
|---|---|
| Framework | Flutter (Dart), Material 3 |
| Base de datos local | SQLite + **Drift** (etapa 1) |
| Estado | **Riverpod** (usar `Notifier`/`AsyncNotifier`, no `StateProvider`) |
| Navegación | **go_router** (`StatefulShellRoute.indexedStack` para la barra inferior) |
| Gráficos | fl_chart (etapa 6) |
| Formatos / i18n | `intl` + `flutter_localizations` (ARB en `lib/l10n`, español por defecto) |
| Decimales (fase 2) | paquete `decimal` para tasas |
| IDs | UUID v7 (paquete `uuid`) |
| Respaldo | `share_plus`, `file_picker` (etapa 7) |
| Tutorial | paquete de resaltado tipo `showcaseview` (verificar licencia comercial) |
| Fase 2+ | `local_auth`, `home_widget`, SQLCipher opcional |
| Nube (fase 3) | Supabase |

Regla: solo dependencias con licencias que permitan uso comercial (MIT, BSD, Apache).

---

## 6. Arquitectura

```
lib/
├── core/            # tema, rutas, ajustes, widgets comunes, utilidades (dinero, fechas)
├── data/
│   ├── local/       # Drift: tablas, DAOs, migraciones
│   ├── sync/        # vacío en el MVP; capa de sincronización futura
│   └── repositories/
├── domain/          # modelos y reglas: saldo, ganancia neta, (fase 2) conversión
├── features/        # una carpeta por función: inicio, movimientos, cuentas, categorias,
│                    # reportes, ajustes, onboarding...
└── l10n/            # app_es.arb (plantilla), app_en.arb
```

- La UI **solo** habla con repositorios. Los repositorios leen/escriben SQLite.
- La capa `sync` se enciende únicamente si el usuario activa la nube; la UI no se entera.
- La app siempre lee/escribe local; internet nunca es requisito.

---

## 7. Modelo de datos (MVP)

**Convenciones en todas las tablas:** `id` TEXT (UUID v7) · `creado_en`, `actualizado_en` (INT ms UTC) ·
`eliminado_en` (INT nullable, soft delete) · montos INT en unidad mínima (12,50 → 1250).

| Tabla | Campos |
|---|---|
| `libros` | nombre, tipo (`personal`\|`negocio`), moneda_principal_id, icono, color, orden, archivado |
| `monedas` | codigo, nombre, simbolo, decimales, posicion_simbolo (antes\|después). Una por cuenta (varias desde la mejora post-MVP) |
| `cuentas` | libro_id, moneda_id, nombre, tipo, saldo_inicial, incluir_en_total, icono, color, orden, archivada |
| `categorias` | libro_id, padre_id?, tipo (`ingreso`\|`gasto`), nombre, icono, color, orden, archivada |
| `movimientos` | libro_id, tipo (`ingreso`\|`gasto`\|`transferencia`\|`ajuste`), fecha, cuenta_id, monto (>0), categoria_id?, cuenta_destino_id?, dividido, nota |
| `movimiento_partes` | movimiento_id, categoria_id, monto, nota — la suma debe igualar `movimientos.monto` |
| `ajustes` | clave, valor (tema, tamaño de fuente, modo de almacenamiento, onboarding visto, etc.) |

**Excluido del MVP (llega por migración Drift en fase 2):** tablas `tipos_tasa`, `tasas`;
en `movimientos`: `tipo_tasa_id`, `tasa_valor`, `tasa_moneda_ref_id`, `monto_destino` (todos opcionales).

**Fase 2+:** `presupuestos`, `recurrencias`, `metas_ahorro`, `compromisos`/`cuotas`, `etiquetas`.
**Negocios:** `productos`, `clientes`, `items_movimiento`, colgando de `libros`.

### Reglas de negocio
1. **El saldo no se guarda, se calcula:** saldo_inicial + ingresos − gastos − transferencias salientes + entrantes.
2. `monto` siempre positivo; el `tipo` define el signo.
3. **Ganancia neta** = ingresos − gastos del período. Transferencias no cuentan.
4. Cuenta/categoría con movimientos → se **archiva**, nunca se borra (no hay huérfanos).
5. Movimiento dividido: `categoria_id` nulo, partes en `movimiento_partes`.

### Cómo funcionarán las tasas (fase 2, referencia)
- La app siempre usa tasas **guardadas localmente** (tabla `tasas`); internet solo es otra forma de cargarlas.
- Al registrar en otra moneda, sugiere la última tasa del tipo predeterminado; avisa si es de días atrás;
  permite editarla en línea; si no hay tasa, guarda el movimiento como "pendiente de tasa".
- Cada movimiento guarda **copia de la tasa usada** (`tasa_valor` + `tasa_moneda_ref_id`) para que los reportes históricos no cambien.
- Si cambia la moneda principal, se usa la copia si coincide; si no, se busca la tasa histórica de esa fecha.
- Tasas como texto decimal exacto, operadas con `decimal`.

---

## 8. Bases para venderla en el futuro
- Identificador definitivo `com.javi9707.finanzas` desde el inicio.
- Clave de firma propia (guardarla fuera del repo y con copia de seguridad: si se pierde, no se puede actualizar la app publicada).
- Textos internacionalizados (ARB).
- Funciones organizadas por módulos para poder marcar algunas como "Pro".
- Antes de publicar: verificar nombre en Google Play y registro de marca (SAPI), política de privacidad, ficha y capturas.

---

## 9. Estado actual

### Etapa 0 — Base del proyecto ✅ (11/12/2026; firma del release hecha en la etapa 8)
Archivos creados:
- `pubspec.yaml` (mínimo; dependencias se agregan con `flutter pub add` para obtener versiones actuales)
- `analysis_options.yaml`, `l10n.yaml`, `.gitignore` (excluye `android/key.properties`, `*.jks`, `*.keystore`)
- `lib/main.dart`, `lib/app.dart` (MaterialApp.router, temas, i18n, español por defecto)
- `lib/core/theme/app_theme.dart` (Material 3, semilla verde `#0F9D7A`, colores de ingreso/gasto)
- `lib/core/settings/theme_mode_provider.dart` (Notifier; aún en memoria → persistir en etapa 1)
- `lib/core/router/app_router.dart` (rutas `/inicio`, `/movimientos`, `/reportes`, `/ajustes`)
- `lib/core/widgets/empty_state.dart` (pantallas vacías que enseñan)
- `lib/features/{shell,inicio,movimientos,reportes,ajustes}/` (pantallas base)
- `lib/l10n/app_es.arb`, `app_en.arb`
- `test/widget_test.dart`, `README.md`, `docs/PLAN.md`

**Avance 11/12/2026 (Claude Code en el Mac):**
- Flutter 3.50.1 / Dart 3.14 instalado con Homebrew (`/opt/homebrew/bin/flutter`). Android SDK sin Android Studio:
  `android-commandlinetools` (Homebrew) en `/opt/homebrew/share/android-commandlinetools` (platform 36, build-tools 36, platform-tools),
  JDK 21 (`flutter config --jdk-dir` → openjdk@21 de Homebrew). Licencias aceptadas. `flutter build apk --debug` OK.
- Hecho: `flutter create` (android/), `flutter_riverpod` + `go_router` + `flutter_lints`, `flutter analyze` sin errores, `flutter test` en verde.
- Hecho: `applicationId`/`namespace` = `com.javi9707.finanzas`, `MainActivity.kt` movido, `minSdk = 26`,
  `android:label="Mi Balance"`, `android:allowBackup="false"`.
- Aviso: desde Flutter 3.47, `package:flutter/material.dart` está deprecado en favor de `package:material_ui` (solo info; migrar más adelante).
- Probado en Redmi 24117RN76L (Android 16) por depuración inalámbrica: OK.
  HyperOS exige activar "Instalar vía USB" en Opciones de desarrollador. adb: `/opt/homebrew/share/android-commandlinetools/platform-tools/adb`.
  El puerto de conexión cambia al bloquear/reactivar: con el teléfono **desbloqueado**, `adb mdns services` muestra el
  `_adb-tls-connect` correcto (el emparejamiento se conserva; no hace falta volver a vincular).
- Commit "Etapa 0: base del proyecto" hecho. La firma del release se hizo en la etapa 8.

**Nota original:** no se pudo compilar desde la sesión de planificación (sin acceso a Flutter/pub.dev). Puede requerir ajustes menores
(p. ej. la generación de l10n si la versión de Flutter es antigua).

### Etapa 1 — Datos ✅ (11/12/2026; tema persistido verificado en el teléfono)
- Dependencias: `drift`, `drift_flutter`, `uuid`; dev: `drift_dev`, `build_runner`. Generar con `dart run build_runner build`.
- `lib/domain/`: `enums.dart` (se guardan por `name`: no renombrar), `saldos.dart` (`calcularSaldos`, `calcularResumen`),
  `reglas.dart` (`validarMovimiento`, `validarPartes`, `ReglaIncumplida`/`MotivoInvalido`).
- `lib/core/utils/`: `dinero.dart` (`formatearMonto`/`parsearMonto` solo con enteros), `ids.dart` (UUID v7), `reloj.dart`.
- `lib/data/local/`: `tablas.dart` (7 tablas + índices + CHECKs), `app_database.dart` (schemaVersion 1, `PRAGMA foreign_keys = ON`),
  `daos/` (ajustes, libros+monedas, cuentas, categorías, movimientos). Esquema exportado en `drift_schemas/` (`dart run drift_dev make-migrations`).
- `lib/data/repositories/`: ajustes, libros (+moneda), cuentas (saldos calculados), categorías (subcategorías 1 nivel), movimientos (partes, resumen).
  Eliminar cuenta/categoría en uso → se **archiva** (`ResultadoBorrado`). `lib/data/providers.dart` expone todo a Riverpod.
- Tema persistido en `ajustes` (`temaInicialProvider` se carga en `main.dart` antes de `runApp`).
- 42 pruebas en verde (dominio, dinero, repositorios contra SQLite en memoria, tema).
- **Decisiones de esta etapa (confirmadas por el autor):**
  - `ajuste` es el único tipo con monto con signo (≠ 0); no cuenta en la ganancia neta.
  - `monedas` añade `separador_miles` y `separador_decimal` (para el "formato" del asistente, RF-25).
  - Subcategorías de un solo nivel; la categoría debe coincidir con el tipo del movimiento.
  - Una categoría con subcategorías vigentes se archiva en vez de borrarse.
  - El saldo total suma las cuentas con `incluir_en_total` (archivadas incluidas si tienen saldo).

### Etapa 2 — Bienvenida + asistente ✅ (11/12/2026; probado en el teléfono)
- Arranque: `main.dart` carga tema y `Sesion` (libro activo, bienvenida vista) desde `ajustes` antes de `runApp`.
  `sesionProvider` (Notifier) + `redirigirSegunSesion` en el router: sin configurar → `/bienvenida` → `/configuracion`; configurada → `/inicio`.
- `features/onboarding/`: `bienvenida_screen.dart` (3 pantallas, saltable; con `esTutorial` se abre desde Ajustes → `/tutorial`),
  `configuracion_screen.dart` (moneda → cuenta → categorías, todo prellenado), `catalogos.dart` (monedas sugeridas VES/USD/EUR/COP,
  `FormatoNumero`, las 17 categorías por defecto acordadas).
- `ConfiguracionRepository.completar` crea moneda + libro "Personal" + cuenta + categorías en **una transacción** y fija el libro activo.
- `core/widgets/iconos.dart`: catálogo de iconos por **clave** (se guarda la clave, no el código del icono).
- `core/utils/dinero_entrada.dart`: `parsearMontoEscrito` acepta "," o "." como decimal y rechaza separadores de miles
  (el teclado de Android puede dar cualquiera de los dos).
- Nombres de categorías, cuenta y libro se guardan en el idioma del teléfono al configurar (son datos del usuario, no textos de la UI).
- **Ajustes → Moneda** (`features/moneda/moneda_screen.dart`, ruta `/ajustes/moneda`): edita código, nombre, símbolo, formato y posición.
  **Decimales fijos** tras la configuración (cambiarlos alteraría el valor de los montos guardados). No convierte montos.
  `EditorMoneda` (`features/moneda/editor_moneda.dart`) es el formulario compartido por el asistente y Ajustes.
  `monedaActivaProvider` expone la moneda del libro activo.
- Monedas sugeridas (`features/moneda/monedas_sugeridas.dart`): VES, USD, USDT, EUR, COP, BRL, CUP, MXN, ARS, CLP, PEN + "Otra".
- Pruebas de widgets con Drift: desmontar la pantalla (`pumpWidget(SizedBox())`) antes de leer la base con `runAsync`,
  o la consulta observada queda bloqueando la base.
- **Pestañas deslizables:** `features/shell/paginas_deslizables.dart` (`navigatorContainerBuilder` de `StatefulShellRoute` con un
  `PageView` sincronizado con la barra; ramas con `preload: true` y keep-alive). El gesto se desactiva fuera de las rutas raíz.
- **Arranque medido (Redmi, 11/12/2026):** debug 3,85 s hasta el primer cuadro; profile 0,42 s; release ~0,8 s hasta "Displayed".
  La lentitud percibida era del modo depuración. Para probar como usuario: `flutter build apk --release` (firmado con clave debug
  hasta la etapa 8). APK release universal: 56 MB → usar `--split-per-abi` en la etapa 8.
- 52 pruebas en verde (incluye flujo completo bienvenida → asistente → Inicio, edición de moneda y deslizamiento entre pestañas).

### Etapa 3 — Cuentas y categorías ✅ (11/12/2026; probado en el teléfono)
- Ajustes reorganizado en secciones: Organización (Cuentas, Categorías, Moneda) · Apariencia · Ayuda.
- `features/cuentas/`: `cuentas_screen.dart` (saldo total + saldo por cuenta, archivadas plegadas), `cuenta_form_screen.dart`
  (nombre, tipo, saldo inicial, incluir en total, icono, color; menú Archivar/Restaurar/Eliminar). `saldosProvider` (StreamProvider).
- `features/categorias/`: `categorias_screen.dart` (pestañas Gastos/Ingresos, subcategorías sangradas, "+" para agregar subcategoría,
  archivadas plegadas), `categoria_form_screen.dart` (la categoría principal solo se elige al crear; la subcategoría hereda icono/color).
- Rutas: `/ajustes/cuentas[/nueva|/:id]`, `/ajustes/categorias[/nueva?tipo=&padre=|/:id]`.
- Reglas nuevas: archivar una categoría principal archiva sus subcategorías; restaurar una subcategoría restaura su principal
  (restaurar la principal no restaura las hijas). Lo nuevo se crea al final (`orden = max + 1`).
- Widgets comunes: `IconoCircular`, `SelectorIcono` (catálogo ampliado a ~60 iconos), `SelectorColor` (`paletaColores`),
  `CampoMonto`, `confirmar()`/`avisar()`. `libroActivoIdProvider`.
- **Navegación entre pestañas:** Inicio/Movimientos/Reportes conservan su estado; **Ajustes vuelve a su raíz** al salir de ella
  desde un submenú (decisión del autor; lo escrito sin guardar se descarta, sin confirmación). Ver `HomeShell._irA`.
- Pruebas de UI: el montaje registra un desmontaje automático antes de cerrar la base (si no, la prueba se cuelga).
- 60 pruebas en verde (incluye UI: crear cuenta, eliminar cuenta, crear subcategoría, reinicio de Ajustes).

### Etapa 4 — Movimientos ✅ (11/12/2026; probado en el teléfono)
- `core/utils/calculadora.dart`: `evaluarExpresion` exacta (fracciones `BigInt`, redondeo mitad alejándose de cero),
  `aplicarTecla`, `expresionDesdeMonto`. Precedencia × ÷ sobre + −; operador final se ignora.
- `features/movimientos/movimiento_form_screen.dart` (rutas `/movimiento/nuevo?tipo=` y `/movimiento/:id`, fuera de la barra):
  tipo Gasto/Ingreso/Transferencia, monto con `TecladoCalculadora` (ocultable), cuentas en chips (recuerda la última:
  `ClavesAjustes.ultimaCuenta`), categorías en cuadrícula + chips de subcategoría, dividir (partes con "falta asignar"),
  fecha, nota; al editar, eliminar con confirmación. Errores de `ReglaIncumplida` → `mensajes.dart`.
- Pestaña Movimientos: lista agrupada por día (`fila_movimiento.dart`: `FilaMovimiento`, `agruparPorDia`, `etiquetaDia`),
  **paginada de 30 en 30** con carga automática al acercarse al final (`limiteMovimientosProvider` Notifier +
  `movimientosProvider` → `PaginaMovimientos{movimientos, hayMas}`; pide límite+1 para saber si hay más).
- **Inicio** (decisión del autor): saldo total + **desglose por cuenta activa** (`FilaCuenta(desdeInicio: true)` abre
  `/cuenta/:id` a pantalla completa, sin cambiar a Ajustes) + "Administrar" → Ajustes → Cuentas + aviso de primer uso
  mientras no haya movimientos (`hayMovimientosProvider`). Sin lista de últimos movimientos.
- `catalogoProvider` (cuentas y categorías por id).
- **Saldo de una cuenta al editarla** (decisión del autor): el campo "Saldo actual" muestra el saldo **calculado**; si se cambia,
  `MovimientosRepository.ajustarSaldo` registra un movimiento `ajuste` por la diferencia (fechado ahora, visible en el historial,
  no cuenta en la ganancia). El saldo inicial solo se fija al crear la cuenta; ya no se edita.
- Pruebas de UI: `test/helpers_ui.dart` (`montarApp(preparar:)`, `asentar`, `tocar`, `desmontar`). Reglas:
  no usar `pumpAndSettle` con datos que cargan en tiempo real (los indicadores de carga nunca se asientan);
  **cargar datos con `preparar` antes de montar** (escribir con la app montada se bloquea);
  leer la base solo después de `desmontar`; valores de pestañas fuera de vista con `skipOffstage: false`.
- Textos que no caben con letra grande → `Expanded` + `ellipsis`/salto de línea (las pruebas usan una fuente ancha y lo detectan).
- **Botón "+" único** (decisión del autor): vive en `HomeShell` (`BotonNuevoMovimiento`), fijo al deslizar entre Inicio,
  Movimientos y Reportes; oculto en Ajustes (sus pantallas tienen su propio botón). **Solo icono**: con texto parecía crear
  una cuenta o un reporte; "Nuevo movimiento" queda como tooltip/TalkBack.
- Ajustes en el historial: "+" verde si suben el saldo, "−" rojo si lo bajan; al editarlos se conserva el signo.
- No usar `dart fix --apply`: migra todo a `material_ui` y lo añade al pubspec (migración pospuesta).
- 84 pruebas en verde (incluye UI: gasto con calculadora, transferencia, dividido, editar/eliminar, validación,
  desglose en Inicio, paginación del historial).

### Etapa 5 — Resumen e historial ✅ (11/12/2026; probado en el teléfono)
- `domain/filtro_movimientos.dart`: `Periodo` (mes/año/rango, [desde, hasta) en hora local, `anterior`/`siguiente`),
  `FiltroMovimientos` (período, tipos, cuenta, categoría, texto; `copyWith` con funciones para quitar valores), `TotalesFiltro`.
- `MovimientosDao.observarFiltrados`/`observarTotales` (SQL explícito con `customSelect`): cuenta = origen **o** destino;
  categoría incluye subcategorías y partes de divididos (en los totales solo cuentan esas partes); búsqueda en nota y en el
  nombre de la categoría (o su principal), con `LIKE` escapado (sin distinguir mayúsculas solo en ASCII).
- Historial: búsqueda en la barra superior (espera 300 ms), botón de filtros con insignia, hoja de filtros (`filtros_ui.dart`),
  barra con período navegable "‹ mes ›", chips quitables y totales de lo filtrado; "Sin resultados" con "Limpiar".
- **Inicio** (decisión de esta etapa): tarjeta del mes (ingresos, gastos, ganancia neta; flechas para cambiar de mes).
  Tocar una cifra abre el historial filtrado (mes + tipo). **Tocar una cuenta abre su historial** (antes abría su edición;
  editar queda en Ajustes → Cuentas; se quitó la ruta `/cuenta/:id`). `verHistorial(context, ref, filtro)`.
- `relojProvider` (hora actual inyectable); las pruebas de UI fijan "hoy" en `hoyEnPruebas` (15/12/2026).
- **Guía interactiva propia** (`core/widgets/guia.dart`, sin dependencias): capa oscura con hueco sobre el elemento y
  tarjeta "Paso n de 6". Paso 1 en Inicio sobre el "+" ("Probar" abre el formulario); pasos 2–6 en el formulario
  (tipo, monto, cuenta, categoría, guardar). Estado en `ajustes.guia_primer_movimiento` (`pendiente`/`vista`) y en
  `Sesion.guiaPendiente`: el asistente la deja pendiente; terminarla u omitirla la marca vista; "Ver tutorial de nuevo"
  la reactiva y termina en Inicio.
- **Botón atrás** (decisión del autor): en la raíz de Movimientos/Reportes/Ajustes lleva a Inicio; en Inicio el primer
  atrás avisa "Presiona atrás otra vez para salir" y un segundo atrás en 2 s cierra la app (`PopScope` en `HomeShell`,
  solo en rutas raíz; submenús y formularios cierran normal).
- 101 pruebas en verde (incluye botón atrás, filtros contra SQLite, resumen del mes, búsqueda, hoja de filtros, guía completa/omitida).

### Etapa 6 — Reportes ✅ (11/12/2026; probado en el teléfono)
- `fl_chart` 1.3 (MIT). Los montos se convierten a `double` **solo para dibujar**; cálculos y textos siguen con enteros.
- `domain/reportes.dart`: `TotalCategoria`, `MontoFechado`, `TotalesMes`, `mesesDelGrafico` (6 meses hasta el mes elegido,
  o los 12 del año), `agruparPorMes` (en hora local; SQLite no la conoce), `porcentajeEnDecimas` (enteros, redondeado).
- `MovimientosDao.observarPorCategoria`: suma por **categoría principal** (subcategorías incluidas; de los divididos,
  sus partes). `observarMontosFechados`: ingresos y gastos con fecha para agrupar por mes.
- `features/reportes/`: período Mes/Año con flechas (`periodoReportesProvider`, independiente del de Inicio);
  torta (dona) Gastos/Ingresos con total al centro y leyenda (monto, %, barra relativa); tocar una categoría abre el
  historial filtrado (período + tipo + categoría). Barras ingresos vs. gastos por mes con tooltip del monto exacto.
- 110 pruebas en verde.

### Etapa 7 — Respaldo y ajustes ✅ (11/12/2026; probado en el teléfono)
- Dependencias: `file_picker` (MIT), `share_plus` y `path_provider` (BSD-3).
- **Formato del respaldo** (`RespaldoRepository`): JSON `{app: "mi_balance", formato: 1, esquema, creado_en, tablas}` con
  **todas** las filas de las 7 tablas (borrados lógicos incluidos), columnas con su nombre de SQLite.
  Nombre: `mi_balance_respaldo_AAAA-MM-DD.json`.
  - `leer` valida sin tocar la base: app, versión (más nueva → "actualiza la app"), solo columnas conocidas y valores
    int/texto/null (los nombres de columna van al SQL: un archivo manipulado no puede inyectar nada).
  - `restaurar` **reemplaza todo** en una transacción (borra hijas→padres, inserta padres→hijas; categorías principales
    antes que subcategorías). Con `foreign_keys = ON`, una referencia rota revierte todo. Si falta el libro activo, usa
    el primero. Luego `markTablesUpdated` y se recargan sesión, tema y tamaño de letra.
  - Cuando exista el esquema 2: migrar en `leer` las filas de respaldos con esquema 1 (hoy se rechazan como dañados).
- `ArchivosRespaldo` (provider): guardar ("Guardar como" de Android), compartir (hoja de Android) y elegir archivo;
  las pruebas lo reemplazan por uno falso. Nada sale del teléfono sin que el usuario elija destino.
- **Modo de almacenamiento** (RF-16, `domain/recordatorio_respaldo.dart`): `soloLocal` (por defecto, sin recordatorios) o
  `conRespaldo` (tarjeta en Inicio si nunca se respaldó o pasaron 7 días; "Más tarde" pospone 1 día).
  Ajustes: `modo_almacenamiento`, `ultimo_respaldo`, `respaldo_pospuesto_hasta` (ms).
- **Tamaño de letra** (RF-20): Pequeña 0,9 · Normal 1 · Grande 1,15 · Muy grande 1,3, multiplicado por el del sistema
  (`MaterialApp.builder`). Se carga antes de `runApp` como el tema. Diálogo en Ajustes → Apariencia (se aplica al tocar).
- Ajustes: nueva sección **Datos** → Respaldo y restauración (`/ajustes/respaldo`), con la fecha del último respaldo.
- 126 pruebas en verde (ida y vuelta del respaldo con saldos idénticos, archivos inválidos/manipulados, restauración
  desde la UI, recordatorio, tamaño de letra).

### Etapa 8 — Pulido y release ✅ (11/12/2026; APK firmado probado en el teléfono)
- **Firma:** `build.gradle.kts` lee `android/key.properties` (ignorado por Git) → clave en `~/claves/mi_balance.jks`
  (alias `mi_balance`). Sin ese archivo, el release se firma con la clave de depuración y Gradle lo avisa.
  La contraseña la escribe solo el autor (decisión del autor). **Guardar copia de la clave y la contraseña fuera del Mac.**
- R8 (`isMinifyEnabled`, `isShrinkResources`) y versión **1.0.0+1** (1.1.0+2 con la mejora de varias monedas). `flutter build apk --release --split-per-abi`:
  arm64 22,5 MB (antes 66 MB universal).
- **Icono** adaptativo vectorial (billetera blanca sobre `#0F9D7A`, decisión del autor) + monocromo (Android 13+):
  `res/drawable/ic_launcher_foreground.xml`, `mipmap-anydpi-v26/ic_launcher.xml`. Se borraron los PNG de Flutter.
- **Arranque:** verde con la billetera (`launch_background.xml` en Android 8–11; `values-v31` splash del sistema en 12+).
- **Monto máximo** `montoMaximo` = 99.999.999.999.999 (unidad mínima) en movimientos, partes y saldo inicial
  (evita desbordar SQLite al sumar). `MotivoInvalido.montoDemasiadoGrande`.
- **Rendimiento:** `test/data/rendimiento_test.dart` con 10.000 movimientos: todas las consultas < 15 ms en el Mac.
- **Migraciones:** `test/drift/mi_balance/migraciones_test.dart` verifica que el esquema coincide con
  `drift_schemas/` (pasos para la fase 2 en el comentario del archivo).
- **Accesibilidad:** `test/features/accesibilidad_test.dart` (etiquetas, toque ≥ 48 dp y contraste, claro y oscuro).
  TalkBack lee las teclas de la calculadora (÷ × − + ⌫ C) y los botones de solo icono tienen descripción.
- Aviso de compilación sobre `CupertinoIcons`: viene de una dependencia; no afecta a Android.
- APK firmado con la clave del autor (CN=Mi Balance, O=javi9707, C=VE). Al pasar de la clave de depuración a la
  definitiva, Android lo instaló como app nueva (se pierden los datos previos: restaurar desde un respaldo).
  Desde ahora las actualizaciones firmadas con esta clave conservan los datos.
- 138 pruebas en verde.

**MVP terminado.** Siguiente: mejoras que pida el autor y luego la fase 2.

### Mejoras post-MVP
- **Desplegable de monedas** (14/12/2026, commit a3afade): las sugeridas en un `DropdownButtonFormField` (asistente y Ajustes).
- **Varias monedas sin tasas** (14/12/2026; decisiones del autor):
  - Cada cuenta elige su moneda (por defecto la principal). **Cambiarla no aplica tasas** (decisión del autor):
    `CuentasRepository.cambiarMoneda` conserva los números (100 Bs. → 100 $); con movimientos, el formulario muestra
    una advertencia y pide confirmación. Si los decimales difieren, saldo inicial, movimientos y partes se reescalan
    (`domain/cambio_moneda.dart`, redondeo mitad alejándose de cero; las partes siguen sumando el total).
    **Bloqueado si la cuenta tiene transferencias** (`monedaConTransferencias`) o si algún monto quedaría en 0
    (`montoMenorQueUnidad`). Sin movimientos, el saldo escrito pasa a ser el saldo inicial (sin ajuste).
  - **Transferencias solo entre cuentas de la misma moneda** (`transferenciaOtraMoneda`); el formulario solo ofrece
    destinos de esa moneda. Sin `monto_destino` ni cambio de esquema (sigue en 1; el respaldo no cambia).
  - Inicio y Ajustes → Cuentas: saldo total **por moneda** (`SaldosLibro.totalesPorMoneda`, principal primero).
  - Resumen del mes: chips `SelectorMoneda`; Reportes: Mes/Año en la mitad izquierda y los chips de moneda en la
    otra mitad, o debajo si no caben (decisión del autor; `_FilaTipoYMoneda` con `Wrap`). Solo con más de una moneda;
    `monedaResumenProvider`/`monedaReportesProvider`, independientes). Historial: totales por moneda
    (`TotalesFiltro.porMoneda`) y filtro `FiltroMovimientos.monedaId` (también al abrirlo desde resumen/reportes).
  - Cada movimiento se muestra y se escribe en la moneda de su cuenta (`Catalogo.monedaDe`).
  - **Ajustes → Monedas** (`/ajustes/monedas`, `/nueva`, `/:id`): agregar, editar, "Usar como principal" y eliminar
    (solo si ninguna cuenta la usa y no es la principal). Decimales editables mientras ninguna cuenta la use.
    Código repetido rechazado. Desde el formulario de cuenta, "Agregar moneda" la crea y la elige.
  - `monedaActivaProvider` = moneda principal (sigue al libro). `monedasEnUsoProvider`: monedas con cuentas.
  - **Moneda principal a la vista**: tarjeta "Principal · Cambiar" en Ajustes → Monedas (diálogo) y botón
    "Usar como principal" en cada moneda. `monedaActivaProvider` depende de `libroActivoProvider` (no usar
    `asyncExpand` con consultas observadas: espera a que la primera termine y nunca cambia).
  - Inicio: la principal **destacada** (grande) y las demás debajo, más pequeñas, tras un divisor.
  - Cada cuenta (Inicio y Ajustes → Cuentas) muestra su código de moneda: "Efectivo · VES" (`FilaCuenta.moneda`).
  - Con varias monedas, cada fila del historial muestra el código bajo el monto, y el formulario junto al monto.
  - Resumen de Inicio y Reportes empiezan en la moneda principal. **El historial empieza sin filtros**
    (decisión del autor: se probó filtrarlo por la principal y se descartó); el filtro de moneda se elige a mano
    o llega desde el resumen/reportes.
  - **Al salir de una pestaña se reinician sus elecciones** (decisión del autor; `HomeShell.didUpdateWidget`):
    Inicio (mes y moneda del resumen), Movimientos (filtros y búsqueda) y Reportes (período, tipo y moneda).
  - Gráfico de ingresos vs. gastos: eje Y con paso redondo (`pasoEje`: 1/2/2,5/5 × 10ⁿ, ~4 líneas), tope en un
    múltiplo del paso y etiquetas cortas (`etiquetaEje`: "800", "1,5k", "2,5M"), con ancho medido según la letra.
  - 168 pruebas en verde (`test/data/multimoneda_test.dart`, `test/features/multimoneda_ui_test.dart`,
    `test/domain/cambio_moneda_test.dart`).
  - Fase 2 (tasas) podrá añadir transferencias entre monedas (`monto_destino`) y totales convertidos.

---

## 10. Cómo compilar e instalar

```bash
cd ~/proyectos/Personales/mi_balance
flutter analyze && flutter test
flutter build apk --release --split-per-abi      # firma con ~/claves/mi_balance.jks vía android/key.properties
adb -s <ip:puerto> install -r build/app/outputs/flutter-apk/app-arm64-v8a-release.apk
```

- Antes de cada versión publicada: subir `version` en `pubspec.yaml` (`1.0.1+2`, etc.).
- Cambios en tablas: subir `schemaVersion`, `dart run drift_dev make-migrations` y seguir los pasos de
  `test/drift/mi_balance/migraciones_test.dart`.
- `adb`: `/opt/homebrew/share/android-commandlinetools/platform-tools/adb` (ver notas de la etapa 0 sobre el puerto).

---

## 11. Plan de desarrollo por etapas

| # | Etapa | Contenido | Entregable |
|---|---|---|---|
| 0 | Base | Estructura, dependencias, tema, rutas, i18n, Git, firma | App abre, navega, cambia tema |
| 1 | Datos | Tablas Drift, DAOs, repositorios, UUID v7, soft delete, migraciones, persistir tema en `ajustes`, **pruebas de saldo** | Pruebas en verde |
| 2 | Bienvenida + asistente | 3 pantallas de bienvenida → moneda → primera cuenta → categorías por defecto | Configuración inicial < 1 min |
| 3 | Cuentas y categorías | CRUD, iconos/colores, subcategorías, archivar | Organizar cuentas/categorías |
| 4 | Movimientos | Ingreso/gasto/transferencia, calculadora, dividir, editar/eliminar | **Uso diario posible** |
| 5 | Resumen e historial | Totales del mes, historial agrupado por día, filtros, búsqueda, **guía interactiva** | Ver dónde está el dinero |
| 6 | Reportes | Torta por categoría, barras por mes, selector de período | Análisis |
| 7 | Respaldo y ajustes | Exportar/importar, recordatorio de respaldo, tamaño de fuente | Cambiar de teléfono sin perder datos |
| 8 | Pulido y release | UI, casos límite, rendimiento, icono, splash, APK firmado (`flutter build apk --release --split-per-abi`) | **APK final** |

**Flujo por etapa:** la IA escribe el código → indica cómo probar → el autor prueba y da feedback → ajustes → commit.

---

## 12. Convenciones de código
- Nombres del dominio en **español** (`movimientos`, `cuentas`, `saldoInicial`); términos técnicos de Flutter en inglés.
- Comillas simples, `const` siempre que se pueda, comas finales (ver `analysis_options.yaml`).
- Todos los textos visibles en ARB (`lib/l10n/app_es.arb` es la plantilla); nada de strings fijos en la UI.
- Dinero: `int` en unidad mínima + formateo con `intl` según la moneda configurada. Nunca `double` para montos.
- Riverpod: `Notifier`/`AsyncNotifier` + `NotifierProvider`; la UI no accede a Drift directamente.
- Borrado lógico (`eliminado_en`) en todas las tablas; filtrar siempre `eliminado_en IS NULL`.
- Pruebas unitarias obligatorias para la lógica de dinero (saldos, divisiones, ganancia neta).

---

## 13. Pendientes / preguntas abiertas
- Nombre definitivo de la app (por ahora "Mi Balance"; se descartaron "Cuadre" y "Bolsi").
- ¿Dominio propio en el futuro? (no afecta el id ya fijado).
