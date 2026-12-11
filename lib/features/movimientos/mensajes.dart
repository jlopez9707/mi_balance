import '../../domain/reglas.dart';
import '../../l10n/app_localizations.dart';

/// Texto para el usuario de una regla incumplida al guardar un movimiento.
String mensajeRegla(MotivoInvalido motivo, AppLocalizations t) =>
    switch (motivo) {
      MotivoInvalido.montoNoPositivo ||
      MotivoInvalido.ajusteEnCero =>
        t.errMontoNoPositivo,
      MotivoInvalido.faltaCategoria => t.errFaltaCategoria,
      MotivoInvalido.faltaCuentaDestino => t.errFaltaCuentaDestino,
      MotivoInvalido.mismaCuenta => t.errMismaCuenta,
      MotivoInvalido.partesNoSuman => t.errPartesNoSuman,
      MotivoInvalido.divisionConUnaParte => t.errDivisionConUnaParte,
      MotivoInvalido.parteNoPositiva => t.errParteNoPositiva,
      MotivoInvalido.montoDemasiadoGrande => t.errMontoDemasiadoGrande,
      _ => t.errorGuardar,
    };
