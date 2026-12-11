# Mi Balance

App Android (Flutter) para gestionar ingresos, gastos y ganancias personales.
Offline primero: todos los datos viven en el teléfono (SQLite).

- Identificador: `com.javi9707.finanzas`
- Stack: Flutter · Riverpod · go_router · Drift (SQLite) · fl_chart · intl

## Primera configuración (una sola vez)

```bash
cd ~/proyectos/Personales/mi_balance

# 1. Generar la carpeta android/ (no toca lib/, test/ ni los archivos existentes)
flutter create --org com.javi9707 --project-name mi_balance --platforms android .

# 2. Dependencias
flutter pub add flutter_riverpod go_router
flutter pub add -d flutter_lints

# 3. Verificar
flutter analyze
flutter test
flutter run
```

## Estructura

```
lib/
├── core/        # tema, rutas, ajustes, widgets comunes
├── data/
│   ├── local/        # Drift: tablas, DAOs, migraciones (etapa 1)
│   ├── sync/         # sincronización futura (vacío en el MVP)
│   └── repositories/
├── domain/      # modelos y reglas de negocio
├── features/    # una carpeta por pantalla/función
└── l10n/        # textos (es, en)
```

Ver `docs/PLAN.md` para requisitos, modelo de datos y etapas.
