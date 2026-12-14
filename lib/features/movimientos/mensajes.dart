import '../../domain/reglas.dart';
import '../../l10n/app_localizations.dart';

/// Texto para el usuario de una regla incumplida al guardar.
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
      MotivoInvalido.transferenciaOtraMoneda => t.errTransferenciaOtraMoneda,
      MotivoInvalido.monedaConTransferencias => t.cuentaMonedaConTransferencias,
      MotivoInvalido.montoMenorQueUnidad => t.errMontoMenorQueUnidad,
      _ => t.errorGuardar,
    };
