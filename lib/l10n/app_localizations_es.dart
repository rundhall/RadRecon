// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get appTitle => 'RadRecon';

  @override
  String get instrumentsTooltip => 'Instrumentos';

  @override
  String get searchHint => 'Buscar';

  @override
  String get searchNoResults => 'Sin resultados';

  @override
  String get alertThresholdsTooltip => 'Umbrales de alerta';

  @override
  String get noSurveysYet =>
      'Aún no hay inspecciones. Empieza una con el botón +.';

  @override
  String get newSurveyButton => 'Nueva inspección';

  @override
  String get newSurveyDialogTitle => 'Nueva inspección';

  @override
  String get surveyNameLabel => 'Nombre';

  @override
  String get surveyLocationLabel => 'Ubicación (opcional)';

  @override
  String get editSurveyDetailsTooltip => 'Editar nombre y ubicación';

  @override
  String get editSurveyDetailsTitle => 'Editar datos de la inspección';

  @override
  String get cancelButton => 'Cancelar';

  @override
  String get deletePointTooltip => 'Eliminar punto de medición';

  @override
  String get deletePointTitle => 'Eliminar punto de medición';

  @override
  String get deletePointBody =>
      '¿Eliminar este punto de medición? También se eliminarán sus asignaciones de fuentes y el registro de cambios. No se puede deshacer.';

  @override
  String get startButton => 'Iniciar';

  @override
  String surveyDefaultTitle(String date) {
    return 'Inspección – $date';
  }

  @override
  String get noLocationPlaceholder => '—';

  @override
  String get doseUnitSectionTitle => 'Unidad predeterminada de tasa de dosis';

  @override
  String get doseUnitSectionHint =>
      'Estas unidades vienen preseleccionadas para las nuevas mediciones. Al registrar se puede elegir otra de una lista, sin escribir, y el número introducido se convierte automáticamente al cambiar de unidad. El umbral de alerta de la tasa de dosis también se convierte.';

  @override
  String get unitsSectionTitle => 'Unidades';

  @override
  String get activityUnitLabel => 'Unidad predeterminada de actividad';

  @override
  String get decimalSeparatorLabel => 'Separador decimal en el acta';

  @override
  String get decimalSeparatorHint =>
      'Los números del acta (Word y PDF) usan este separador. Las coordenadas GPS siempre usan punto.';

  @override
  String get decimalSeparatorAuto => 'Según el idioma de la app';

  @override
  String get decimalSeparatorComma => 'Coma (1,5)';

  @override
  String get decimalSeparatorDot => 'Punto (1.5)';

  @override
  String get distanceUnitLabel => 'Unidad predeterminada de distancia';

  @override
  String get activityPlainLabel => 'Actividad';

  @override
  String get measuredDoseRatePlainLabel => 'Tasa de dosis medida';

  @override
  String get distanceFromSourcePlainLabel => 'Distancia a la fuente';

  @override
  String get sourceDistancePlainLabel => 'Distancia al punto de medida';

  @override
  String get activityAtManufacturePlainLabel => 'Actividad en la fabricación';

  @override
  String get invalidDistancePlainError =>
      'Introduce una distancia válida y positiva.';

  @override
  String get invalidActivityPlainError => 'Introduce una actividad válida.';

  @override
  String get invalidDoseRatePlainError => 'Introduce una tasa de dosis válida.';

  @override
  String get distanceFromSourceShortLabel => 'Distancia a la fuente';

  @override
  String get calculatedActivityResultLabel => 'Actividad calculada';

  @override
  String get distanceIntervalPlainLabel => 'Intervalo de distancia';

  @override
  String get modbusQuantityLabel => 'Qué devuelve el registro';

  @override
  String get modbusRegisterUnitLabel => 'Unidad del registro';

  @override
  String get modbusQuantityHelper =>
      'Al registrar, la app convierte el valor a la unidad predeterminada elegida en Ajustes.';

  @override
  String get autoLogTypeFromInstrument =>
      'El registro automático guarda la magnitud configurada para el instrumento.';

  @override
  String get nuclideIdSectionTitle => 'Identificación del nucleído';

  @override
  String get nuclideStatusNone => 'No indicado';

  @override
  String get nuclideStatusIdentified => 'Nucleído(s) identificado(s)';

  @override
  String get nuclideStatusUnknown => 'Desconocido';

  @override
  String get nuclideStatusOther => 'Otro (no está en la lista)';

  @override
  String get nuclideStatusMixture => 'Presumiblemente varias fuentes (mezcla)';

  @override
  String get nuclideKnownListLabel => 'Nucleídos de la lista';

  @override
  String get nuclideCustomLabel => 'Nombre de otro nucleído';

  @override
  String get nuclideAddButton => 'Añadir';

  @override
  String get nuclideRequiredError =>
      'Introduce al menos un nucleído o elige Desconocido.';

  @override
  String get csvHeaderNuclides => 'Identificación del nucleído';

  @override
  String get nuclideDoneButton => 'Listo';

  @override
  String get unshieldedActivityLabel => 'Actividad (sin blindaje)';

  @override
  String get shieldingSectionTitle => 'Blindaje (opcional)';

  @override
  String get shieldingHint =>
      'Si la fuente está tras un blindaje, introduce su material y espesor: la app estimará también la actividad real de la fuente blindada.';

  @override
  String get shieldingMaterialLabel => 'Material del blindaje';

  @override
  String get shieldingNoneOption => 'Sin blindaje';

  @override
  String get shieldingThicknessLabel => 'Espesor del blindaje';

  @override
  String get shieldingThicknessError => 'Introduce un espesor positivo';

  @override
  String get shieldedActivityLabel =>
      'Actividad estimada de la fuente blindada';

  @override
  String get shieldingDisclaimer =>
      'Estimación aproximada: la atenuación se modela con capas de semirreducción (cada capa reduce la tasa de dosis a la mitad) con valores orientativos. La radiación dispersa (acumulación), la geometría de la fuente y el espectro están simplificados, por lo que el resultado tiende a sobrestimar la actividad. Para protocolos oficiales, contrasta con una fuente autorizada.';

  @override
  String get shieldingMaterialLead => 'Plomo';

  @override
  String get shieldingMaterialSteel => 'Acero (hierro)';

  @override
  String get shieldingMaterialConcrete => 'Hormigón';

  @override
  String get shieldingMaterialTungsten => 'Wolframio';

  @override
  String get shieldingMaterialAluminium => 'Aluminio';

  @override
  String get shieldingMaterialWater => 'Agua';

  @override
  String get csvUnshieldedNote => 'sin blindaje';

  @override
  String get csvShieldedSourceNote => 'fuente blindada';

  @override
  String get shieldingAddLayer => 'Añadir capa';

  @override
  String get shieldingLayerLabel => 'Capa';

  @override
  String get shieldingRemoveLayer => 'Quitar capa';

  @override
  String get doseRateUnshieldedLabel => 'Tasa de dosis (sin blindaje)';

  @override
  String get doseRateShieldedLabel => 'Tasa de dosis tras el blindaje';

  @override
  String get calibrationSectionTitle => 'Verificación y calibración';

  @override
  String get calibrationKindVerification => 'Verificación';

  @override
  String get calibrationKindCalibration => 'Calibración';

  @override
  String get calibrationAddButton => 'Añadir registro';

  @override
  String get calibrationDialogTitle => 'Registro de verificación / calibración';

  @override
  String get calibrationKindLabel => 'Tipo';

  @override
  String get calibrationPerformedOnLabel => 'Fecha de realización';

  @override
  String get calibrationValidUntilLabel => 'Válido hasta';

  @override
  String get calibrationCertificateLabel => 'Número de certificado';

  @override
  String get calibrationPerformedByLabel =>
      'Realizado por (laboratorio / autoridad)';

  @override
  String get calibrationAttachFile => 'Adjuntar certificado';

  @override
  String get calibrationRemoveFile => 'Quitar adjunto';

  @override
  String get calibrationOpenFile => 'Abrir / compartir certificado';

  @override
  String get calibrationEmptyList => 'Aún no hay registros.';

  @override
  String get calibrationStatusValid => 'Válido';

  @override
  String get calibrationStatusSoon => 'Vence pronto';

  @override
  String get calibrationStatusExpired => 'VENCIDO';

  @override
  String get calibrationStatusUnknown => 'Sin datos';

  @override
  String get calibrationExpiredWarning =>
      'Atención: la verificación/calibración del instrumento seleccionado ha vencido. Válido hasta:';

  @override
  String get calibrationSoonWarning =>
      'Atención: la verificación/calibración del instrumento seleccionado vence pronto. Válido hasta:';

  @override
  String get calibrationUnknownWarning =>
      'El instrumento seleccionado no tiene datos de verificación/calibración.';

  @override
  String get calibrationSaveAnywayTitle => 'Verificación/calibración vencida';

  @override
  String get calibrationSaveAnywayBody =>
      'La medición se hizo con un instrumento cuya verificación/calibración ha vencido; el protocolo lo señalará. ¿Guardar de todos modos?';

  @override
  String get calibrationSaveAnywayConfirm => 'Guardar de todos modos';

  @override
  String get calibrationValidUntilBeforeError =>
      'La validez no puede ser anterior a la fecha de realización';

  @override
  String get csvHeaderInstrumentCalibration =>
      'Verificación/calibración del instrumento';

  @override
  String get personPhoneLabel => 'Número de teléfono';

  @override
  String get personEmailLabel => 'Correo electrónico';

  @override
  String get personAddEmail => 'Añadir correo electrónico';

  @override
  String get personRemoveEmail => 'Quitar correo';

  @override
  String get personEmailInvalidError => 'Correo electrónico no válido';

  @override
  String get personCertificatesTitle => 'Certificados';

  @override
  String get personCertificateAdd => 'Añadir certificado';

  @override
  String get personCertificateDialogTitle => 'Certificado';

  @override
  String get personCertificateNameLabel =>
      'Nombre (p. ej. examen de protección radiológica)';

  @override
  String get personCertificateNumberLabel => 'Número de certificado';

  @override
  String get personCertificateIssuerLabel => 'Emisor';

  @override
  String get personCertificateIssuedLabel => 'Fecha de emisión';

  @override
  String get personCertificateNameRequired =>
      'Introduce el nombre del certificado';

  @override
  String get personCertificateValidBeforeError =>
      'La validez no puede ser anterior a la fecha de emisión';

  @override
  String get personCertificatesEmpty => 'Aún no hay certificados.';

  @override
  String get sourceCertificateTitle => 'Certificado de la fuente';

  @override
  String get sourceCertificateAttach => 'Adjuntar certificado';

  @override
  String get sourceCertificateEmpty => 'No hay certificado adjunto.';

  @override
  String get companyDocumentsTooltip => 'Documentos y permisos de la empresa';

  @override
  String get companyDocumentNew => 'Nuevo documento';

  @override
  String get companyDocumentEdit => 'Editar documento';

  @override
  String get companyDocumentTitleLabel => 'Nombre del documento';

  @override
  String get companyDocumentIdentifierLabel =>
      'Identificador (n.º de expediente / permiso)';

  @override
  String get companyDocumentIssuerLabel => 'Emisor / autoridad';

  @override
  String get companyDocumentIssuedLabel =>
      'Fecha de emisión / entrada en vigor';

  @override
  String get companyDocumentValidUntilLabel =>
      'Válido / revisión pendiente hasta';

  @override
  String get companyDocumentFilesTitle => 'Archivos adjuntos';

  @override
  String get companyDocumentAttach => 'Adjuntar archivo';

  @override
  String get companyDocumentsEmpty => 'Aún no hay documentos.';

  @override
  String get companyDocumentDeleteTitle => 'Eliminar documento';

  @override
  String get companyDocumentDeleteConfirm => '¿Eliminar este documento?';

  @override
  String get companyDocSuggestionsLabel => 'Documentos habituales';

  @override
  String get companyDocSuggestRadiationPolicy =>
      'Reglamento de protección radiológica del lugar de trabajo';

  @override
  String get companyDocSuggestRadiationDescription =>
      'Descripción de la protección radiológica';

  @override
  String get companyDocSuggestPhysicalProtection => 'Plan de protección física';

  @override
  String get companyDocSuggestEmergencyPlan =>
      'Plan de respuesta a emergencias';

  @override
  String get companyDocSuggestOfficialLicense => 'Licencia administrativa';

  @override
  String get nuclideEditButton => 'Editar nucleídos';

  @override
  String get languageSectionTitle => 'Idioma';

  @override
  String get languageSystemOption => 'Idioma del teléfono';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String get appearanceSectionTitle => 'Apariencia';

  @override
  String get autoLogChartPointsLabel =>
      'Medición automática: puntos del gráfico';

  @override
  String get autoLogChartPointsHint =>
      'El gráfico muestra como máximo esta cantidad de las últimas muestras.';

  @override
  String get autoLogChartPointsAll => 'Todos';

  @override
  String get autoLogChartSourceLabel => 'Canal del gráfico';

  @override
  String get autoLogChartResetTooltip => 'Reiniciar gráfico';

  @override
  String get themeLight => 'Claro';

  @override
  String get themeDark => 'Oscuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get alertThresholdExplanation =>
      'Por encima del nivel de aviso, la pantalla de la medición automática y sus barras se ponen amarillas. Por encima del nivel de alarma se ponen rojas y, al registrar una medición, la app avisa con un sonido y una ventana. Si se deja vacío, ese nivel no se usa.';

  @override
  String get noThresholdSetHint => 'Sin umbral fijado';

  @override
  String get saveButton => 'Guardar';

  @override
  String get settingsSavedMessage => 'Ajustes guardados.';

  @override
  String get measurementTypeDoseRate => 'Tasa de dosis';

  @override
  String get measurementTypeSurfaceContamination => 'Contaminación superficial';

  @override
  String get measurementTypeCps => 'Tasa de recuento (cps)';

  @override
  String get measurementTypeNeutronCps => 'Tasa de recuento de neutrones (cps)';

  @override
  String get measurementTypeSample => 'Toma de muestras';

  @override
  String get instrumentDeleteTitle => 'Eliminar instrumento';

  @override
  String instrumentDeleteConfirm(String name) {
    return '¿Eliminar «$name»? Las mediciones anteriores vinculadas se conservan; solo se elimina la referencia al instrumento.';
  }

  @override
  String get deleteButton => 'Eliminar';

  @override
  String get noInstrumentsYet =>
      'Aún no hay instrumentos. Añade uno con el botón +.';

  @override
  String get noCalibrationData => 'Sin datos de calibración';

  @override
  String nextCalibrationOn(String date) {
    return 'Próxima calibración: $date';
  }

  @override
  String get noSerialNumber => 'sin número de serie';

  @override
  String get newInstrumentButton => 'Nuevo instrumento';

  @override
  String get editInstrumentTitle => 'Editar instrumento';

  @override
  String get instrumentNameLabel => 'Nombre / tipo del instrumento';

  @override
  String get requiredFieldError => 'Obligatorio';

  @override
  String get serialNumberLabel => 'Número de serie';

  @override
  String get nextCalibrationLabel => 'Fecha de la próxima calibración';

  @override
  String get notSetLabel => 'Sin definir';

  @override
  String get calibrationFactorLabel => 'Factor de calibración';

  @override
  String get modbusConnectedLabel => 'Accesible por WiFi mediante Modbus/TCP';

  @override
  String get modbusHostLabel => 'Dirección IP / host';

  @override
  String get modbusPortLabel => 'Puerto (p. ej. 502)';

  @override
  String get modbusUnitIdLabel => 'ID de unidad Modbus (dirección esclavo)';

  @override
  String get modbusRegisterAddressLabel =>
      'Dirección del registro (p. ej. 294)';

  @override
  String get modbusRegisterAddressHelper =>
      'Registro de retención inicial del valor medido (float32)';

  @override
  String get modbusGpsEnabledLabel => 'Leer la posición GPS por Modbus';

  @override
  String get modbusGpsLatAddressLabel =>
      'Registro de latitud (float32, predeterminado 426)';

  @override
  String get modbusGpsLonAddressLabel =>
      'Registro de longitud (float32, predeterminado 428)';

  @override
  String get pickPositionTitle => 'Elegir una posición';

  @override
  String get confirmPositionButton => 'Confirmar posición';

  @override
  String get isotopeCalculatorTitle => 'Calculadora de isótopos';

  @override
  String get gammaConstantsDisclaimer =>
      'Las constantes Γ son solo orientativas. Para un protocolo oficial, verifícalas con una fuente autorizada antes de documentar el resultado.';

  @override
  String get isotopeLabel => 'Isótopo';

  @override
  String get modeDoseFromActivity => 'Actividad a\ntasa de dosis';

  @override
  String get modeActivityFromDose => 'Tasa de dosis a\nactividad';

  @override
  String get distanceFromSourceLabel => 'Distancia a la fuente (m)';

  @override
  String get activityLabel => 'Actividad (MBq)';

  @override
  String get measuredDoseRateLabel => 'Tasa de dosis medida (µSv/h)';

  @override
  String get calculateButton => 'Calcular';

  @override
  String get invalidDistanceError =>
      'Introduce una distancia (m) válida y positiva.';

  @override
  String get invalidActivityError => 'Introduce una actividad (MBq) válida.';

  @override
  String get invalidDoseRateError =>
      'Introduce una tasa de dosis (µSv/h) válida.';

  @override
  String calculationErrorMessage(String error) {
    return 'Error de cálculo: $error';
  }

  @override
  String calculatedDoseRateResult(String uSvH, String nSvH) {
    return 'Tasa de dosis calculada: $uSvH µSv/h\n($nSvH nSv/h)';
  }

  @override
  String calculatedActivityResult(String mbq, String gbq) {
    return 'Actividad calculada: $mbq MBq\n($gbq GBq)';
  }

  @override
  String get distanceToolTitle => 'Medición de distancia';

  @override
  String get locationServiceDisabledError =>
      'Los servicios de ubicación están desactivados.';

  @override
  String get locationPermissionDeniedError => 'Permiso de ubicación denegado.';

  @override
  String gpsErrorMessage(String error) {
    return 'Error de GPS: $error';
  }

  @override
  String get selectTargetFirstError => 'Elige primero el punto de destino.';

  @override
  String get noGpsPositionError =>
      'Sin posición GPS. Actualiza o elige un punto de partida.';

  @override
  String get selectStartPointError => 'Elige un punto de partida.';

  @override
  String get selectTargetPointError => 'Elige el punto de destino.';

  @override
  String get startFromCurrentPositionLabel => 'Partir de: mi posición actual';

  @override
  String get noPositionFetchedYet => 'Aún no obtenida';

  @override
  String get refreshGpsButton => 'Actualizar GPS';

  @override
  String get startPointLabel => 'Punto de partida';

  @override
  String get targetPointLabel => 'Punto de destino';

  @override
  String get liveTrackingLabel => 'Seguimiento en vivo';

  @override
  String get liveTrackingSubtitle =>
      'Actualiza continuamente la distancia y el rumbo mientras caminas.';

  @override
  String get calculateDistanceButton => 'Calcular';

  @override
  String get liveTrackingRunningHint =>
      'El seguimiento en vivo está activo: camina en la dirección de la flecha.';

  @override
  String get sourceSearchTitle => 'Búsqueda de la fuente';

  @override
  String get measurementTypeLabel => 'Tipo de medición';

  @override
  String pointsRecordedForType(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count puntos registrados',
      one: '$count punto registrado',
    );
    return '$_temp0 de este tipo en esta inspección.';
  }

  @override
  String get lowConfidenceWarning =>
      'Pocos puntos (< 4): la estimación no es fiable; toma más mediciones en distintos lugares del área de búsqueda.';

  @override
  String gradientEstimateLabel(String value, String unit) {
    return 'Gradiente estimado: $value $unit/m';
  }

  @override
  String get directionEstimateHint =>
      'Se estima que el valor medido aumenta en esta dirección.';

  @override
  String get sourceSearchDisclaimer =>
      'La dirección sugerida se basa en una estimación lineal sencilla del gradiente a partir de los puntos registrados hasta ahora en esta inspección. Puede ser inexacta con datos de campo ruidosos, pocos puntos o cuando la fuente real está lejos en relación con el tamaño del área inspeccionada. Solo orientativa: no sustituye el criterio profesional.';

  @override
  String get newMeasurementButton => 'Nueva medición';

  @override
  String get mapTitle => 'Mapa';

  @override
  String get noPointsRecordedYet => 'Aún no hay puntos de medida registrados.';

  @override
  String get saveScreenshotTooltip => 'Guardar captura para el protocolo';

  @override
  String get screenshotSavedMessage =>
      'Mapa guardado: se adjuntará al exportar el protocolo.';

  @override
  String screenshotErrorMessage(String error) {
    return 'Error de captura: $error';
  }

  @override
  String valueLabel(String value, String unit) {
    return 'Valor: $value $unit';
  }

  @override
  String distanceFromSourceValue(String value) {
    return 'Distancia a la fuente: $value m';
  }

  @override
  String timestampLabel(String value) {
    return 'Hora: $value';
  }

  @override
  String get sourcePositionLabel => 'Posición de la fuente';

  @override
  String get editButton => 'Editar';

  @override
  String get closeSurveyTitle => 'Cerrar inspección';

  @override
  String get closeSurveyConfirm =>
      'Al cerrarla, el protocolo mostrará la fecha de hoy como hora de finalización. Los puntos no se bloquean: aún puedes editarlos después.';

  @override
  String get closeSurveyButton => 'Cerrar';

  @override
  String get surveyClosedMessage => 'Inspección cerrada.';

  @override
  String get listScreenshotSavedMessage =>
      'Captura de la lista guardada: se adjuntará al exportar el protocolo.';

  @override
  String exportErrorMessage(String error) {
    return 'Error de exportación: $error';
  }

  @override
  String importErrorMessage(String error) {
    return 'Error de importación: $error';
  }

  @override
  String protocolShareSubject(String title) {
    return 'Protocolo – $title';
  }

  @override
  String dataExportSubject(String title) {
    return 'Puntos de medida (datos) – $title';
  }

  @override
  String csvExportSubject(String title) {
    return 'Puntos de medida (CSV) – $title';
  }

  @override
  String get importDoneTitle => 'Importación completada';

  @override
  String importedPointsMessage(int points, int instruments, int sources) {
    return '$points puntos importados.\n$instruments instrumentos nuevos creados.\n$sources fuentes radiactivas nuevas creadas.';
  }

  @override
  String get okButton => 'Aceptar';

  @override
  String get toolsTooltip => 'Herramientas';

  @override
  String get autoLogMenuItem => 'Registro automático';

  @override
  String get captureListScreenshotMenuItem => 'Guardar captura de la lista';

  @override
  String get protocolFormatTitle => 'Formato del protocolo';

  @override
  String get protocolFormatWord => 'Word (.docx)';

  @override
  String get protocolFormatPdf => 'PDF';

  @override
  String get protocolIncludeImages => 'Imágenes en el protocolo';

  @override
  String get protocolShrinkImages => 'Reducir las imágenes (máx. 1600 px)';

  @override
  String get protocolAutoRotate => 'Rotar automáticamente las imágenes (EXIF)';

  @override
  String get pointCopyTooltip => 'Copia: nueva medición en el mismo lugar';

  @override
  String pointGroupLabel(String index, String total) {
    return '$index/$total mediciones';
  }

  @override
  String get sessionDoseLabel => 'Dosis de la medición';

  @override
  String get dosimeterDoseLabel => 'Dosímetro';

  @override
  String get dosimeterValueLabel => 'Dosis evaluada';

  @override
  String get includeInAnnualLabel => 'Cuenta para la dosis anual';

  @override
  String get notCountedInAnnualLabel => 'no cuenta en la dosis anual';

  @override
  String get calcDoseFromPointsButton => 'Calcular desde los puntos';

  @override
  String get calcDoseNeedTwoPoints =>
      'Se necesitan al menos 2 puntos de tasa de dosis.';

  @override
  String calcDoseResultInfo(int count) {
    return 'Calculado a partir de $count puntos (interpolación lineal)';
  }

  @override
  String get dosimetersButton => 'Dosímetros';

  @override
  String get addDosimeterButton => 'Añadir dosímetro';

  @override
  String get dosimeterKindEpdGamma => 'EPD gamma (electrónico)';

  @override
  String get dosimeterKindEpdNeutron => 'EPD neutrones (electrónico)';

  @override
  String get dosimeterKindTlOfficial => 'TL/OSL pasivo (oficial)';

  @override
  String get dosimeterKindTlWorkplace => 'TL/OSL pasivo (puesto de trabajo)';

  @override
  String get dosimeterTypeLabel => 'Tipo';

  @override
  String get dosimeterIdentifierLabel => 'Identificador';

  @override
  String get dosimeterPersonLabel => 'Portado por';

  @override
  String get dosimeterNobody => 'Sin asignar';

  @override
  String get dosimeterStartLabel => 'Lectura inicial';

  @override
  String get dosimeterEndLabel => 'Lectura final';

  @override
  String get dosimeterEndBeforeStartError =>
      'La lectura final no puede ser menor que la inicial.';

  @override
  String get noDosimetersYet => 'Todavía no hay dosímetros en esta medición.';

  @override
  String get dosimeterEditTitle => 'Dosímetro';

  @override
  String get dosimeterNoReading => 'sin datos';

  @override
  String get dosimeterDeleteTitle => 'Eliminar dosímetro';

  @override
  String get dosimeterDeleteMessage => '¿Eliminar esta entrada de dosímetro?';

  @override
  String get exportProtocolMenuItem => 'Exportar protocolo';

  @override
  String get exportJsonMenuItem => 'Exportar puntos (datos, ZIP)';

  @override
  String get exportCsvMenuItem => 'Exportar puntos (tabla, CSV)';

  @override
  String get importJsonMenuItem => 'Importar puntos (ZIP / JSON)';

  @override
  String get newPointButton => 'Nuevo punto';

  @override
  String sampleTakenListLabel(String date) {
    return 'Toma de muestras · $date';
  }

  @override
  String get unknownModbusError => 'Error Modbus desconocido.';

  @override
  String get noValidPositionError => 'No se indicó una posición válida.';

  @override
  String get thresholdExceededTitle => 'Umbral de alerta superado';

  @override
  String thresholdExceededMessage(
    String value,
    String unit,
    String type,
    String threshold,
  ) {
    return 'El valor medido ($value $unit) alcanza o supera el umbral fijado para $type ($threshold $unit).';
  }

  @override
  String get newPointTitle => 'Nuevo punto de medida';

  @override
  String get editPointTitle => 'Editar punto';

  @override
  String get locationLabelFieldLabel => 'Nombre del lugar';

  @override
  String get measuredValueLabel => 'Valor medido';

  @override
  String get numberRequiredError => 'Introduce un número';

  @override
  String get unitLabel => 'Unidad';

  @override
  String get instrumentLabel => 'Instrumento';

  @override
  String get addInstrumentTooltip => 'Añadir un instrumento nuevo';

  @override
  String get queryingLabel => 'Consultando...';

  @override
  String modbusQueryButton(String name) {
    return 'Consulta Modbus ($name)';
  }

  @override
  String get sourcePositionSwitchLabel =>
      'Esta es la posición de la fuente (valor máximo)';

  @override
  String get sampleTakenSwitchLabel => 'Aquí se tomó una muestra física';

  @override
  String get sampleContainerLabel => 'ID del recipiente';

  @override
  String get sampleAmountLabel => 'Cantidad';

  @override
  String get sampleUnitLabel => 'Unidad';

  @override
  String get sampleUnitOther => 'Otra';

  @override
  String get sampleUnitCustomLabel => 'Nombre de la unidad';

  @override
  String get sampleAmountInvalid => 'Introduce un número (p. ej. 2,5 o 2.5)';

  @override
  String get sampleMethodLabel => 'Método de muestreo';

  @override
  String get notesLabel => 'Notas';

  @override
  String get takePhotoLabel => 'Hacer foto';

  @override
  String get retakePhotoLabel => 'Sustituir foto';

  @override
  String get chooseFromGalleryLabel => 'Elegir de la galería';

  @override
  String get positionLabel => 'Posición';

  @override
  String get latitudeLabel => 'Latitud';

  @override
  String get longitudeLabel => 'Longitud';

  @override
  String get invalidValueError => 'No válido';

  @override
  String get liveGpsButton => 'GPS en vivo';

  @override
  String get onMapButton => 'En el mapa';

  @override
  String get autoLogDisclaimer =>
      'El registro solo funciona mientras esta pantalla está abierta. Si el teléfono se bloquea o cambias de app, la medición se pausa y tendrás que reiniciarla al volver.';

  @override
  String get noModbusInstrumentMessage =>
      'No hay ningún instrumento accesible por Modbus/TCP configurado. Añade uno en la lista de Instrumentos (con el interruptor WiFi Modbus/TCP activado y la IP, el ID de unidad y la dirección del registro rellenados).';

  @override
  String get triggerModeTime => 'Por tiempo';

  @override
  String get triggerModeDistance => 'Por distancia';

  @override
  String get intervalSecondsLabel => 'Intervalo (segundos)';

  @override
  String get distanceIntervalLabel => 'Intervalo de distancia (metros)';

  @override
  String get connectingLabel => 'Conectando...';

  @override
  String get stopButton => 'Detener';

  @override
  String get loggingRunningLabel => 'Registro en curso...';

  @override
  String get loggingStoppedLabel => 'Registro detenido';

  @override
  String capturedPointsLabel(int count) {
    return 'Puntos registrados: $count';
  }

  @override
  String lastValueLabel(String value, String unit) {
    return 'Último valor: $value $unit';
  }

  @override
  String failedReadingsLabel(int count) {
    return 'Lecturas fallidas: $count';
  }

  @override
  String lastErrorSuffix(String error) {
    return ' (último error: $error)';
  }

  @override
  String get intervalMinError => 'El intervalo debe ser de al menos 1 segundo.';

  @override
  String get distanceMinError => 'La distancia debe ser de al menos 1 metro.';

  @override
  String modbusConnectErrorMessage(String error) {
    return 'Error de conexión Modbus: $error';
  }

  @override
  String get csvHeaderSerialNumber => 'N.º';

  @override
  String get csvHeaderLocation => 'Lugar';

  @override
  String get csvHeaderType => 'Tipo';

  @override
  String get csvHeaderValue => 'Valor';

  @override
  String get csvHeaderUnit => 'Unidad';

  @override
  String get csvHeaderDistanceFromSource => 'Distancia a la fuente';

  @override
  String get csvHeaderInstrument => 'Instrumento';

  @override
  String get csvHeaderGpsLatitude => 'Latitud GPS';

  @override
  String get csvHeaderGpsLongitude => 'Longitud GPS';

  @override
  String get csvHeaderGpsAccuracy => 'Precisión GPS';

  @override
  String get csvHeaderTimestamp => 'Marca de tiempo';

  @override
  String get csvHeaderSample => 'Toma de muestras';

  @override
  String get csvHeaderNotes => 'Notas';

  @override
  String get csvHeaderEstimatedActivity =>
      'Actividad estimada (a partir de la medición)';

  @override
  String get csvHeaderAttachedSources => 'Fuente(s) asociada(s)';

  @override
  String get csvHeaderCalculatedDoseRate => 'Tasa de dosis calculada';

  @override
  String get csvHeaderDoseRateDifference => 'Diferencia';

  @override
  String get csvYes => 'sí';

  @override
  String get csvNo => 'no';

  @override
  String get importUnknownTypeWarning =>
      'Se omitió un tipo de medición desconocido en un punto.';

  @override
  String get importMissingGpsWarning =>
      'Se omitió un punto por falta de coordenada GPS.';

  @override
  String get manageSourcesLabel => 'Gestionar fuente(s) radiactiva(s)';

  @override
  String sourcesCountLabel(int count) {
    return '$count fuente(s)';
  }

  @override
  String get radiationSourcesTitle => 'Fuentes';

  @override
  String get newSourceButton => 'Añadir fuente';

  @override
  String get newSourceTitle => 'Nueva fuente';

  @override
  String get editSourceTitle => 'Editar fuente';

  @override
  String get noSourcesRecordedYet =>
      'Este punto aún no tiene fuentes asociadas.';

  @override
  String get sourcesTooltip => 'Fuentes';

  @override
  String get pointSourcesTitle => 'Fuente(s) en este punto';

  @override
  String get attachSourceButton => 'Asociar fuente';

  @override
  String get pickSourceTitle => 'Elegir fuente';

  @override
  String get noSourcesToAttach =>
      'Aún no hay fuentes disponibles: añade primero una en la lista principal de Fuentes.';

  @override
  String get noSourcesYet =>
      'Aún no se han añadido fuentes. Añade una con el botón +.';

  @override
  String get enterDistanceDialogTitle => 'Introducir distancia';

  @override
  String get detachSourceConfirmTitle => 'Desasociar fuente';

  @override
  String detachSourceConfirmMessage(String identifier) {
    return '¿Desasociar la fuente «$identifier» de este punto? La fuente permanece en el registro; solo se elimina este vínculo.';
  }

  @override
  String get detachButton => 'Desasociar';

  @override
  String get totalCalculatedDoseRateLabel =>
      'Tasa de dosis total calculada (todas las fuentes)';

  @override
  String sourcesUnknownNuclideSkippedNote(int count) {
    return '$count fuente(s) tienen un nucleído desconocido y se excluyen del total.';
  }

  @override
  String get sourceIdentifierLabel => 'Identificador único';

  @override
  String get nuclideLabel => 'Nucleído';

  @override
  String get customNuclideOption => 'Otro (entrada manual)';

  @override
  String get customNuclideNameLabel => 'Nombre del nucleído';

  @override
  String get activityAtManufactureLabel => 'Actividad en la fabricación (MBq)';

  @override
  String get activityErrorPercentLabel => 'Incertidumbre de la actividad (±%)';

  @override
  String get manufactureDateLabel => 'Fecha de fabricación';

  @override
  String get serviceLifeExpiryDateLabel => 'Fin de la vida útil';

  @override
  String get nextInspectionDateLabel => 'Fecha de la próxima inspección';

  @override
  String get sourceDistanceLabel => 'Distancia al punto de medida (m)';

  @override
  String get asOfDateLabel => 'Fecha de referencia de la actividad';

  @override
  String get currentActivityResultLabel => 'Actividad actual';

  @override
  String get calculatedDoseRateResultLabel => 'Tasa de dosis calculada';

  @override
  String get measuredDoseRateResultLabel =>
      'Tasa de dosis medida (en el punto)';

  @override
  String get doseRateDifferenceResultLabel => 'Diferencia (medida − calculada)';

  @override
  String get unknownNuclideDecayWarning =>
      'Nucleído desconocido: no hay periodo de semidesintegración ni constante gamma guardados, por lo que no se pueden determinar la actividad actual ni la tasa de dosis calculada. Los datos de la fuente se pueden guardar igualmente, pero se omite la comparación.';

  @override
  String get noMeasuredValueForComparisonNote =>
      'No hay valor medido registrado para este punto: no es posible comparar.';

  @override
  String unrecognizedUnitForComparisonNote(String unit) {
    return 'La unidad de medida ($unit) no se puede convertir automáticamente: no es posible comparar.';
  }

  @override
  String get sourceExpiredWarning => 'La vida útil de la fuente ha vencido.';

  @override
  String get deleteSourceConfirmTitle => 'Eliminar fuente';

  @override
  String deleteSourceConfirmMessage(String identifier) {
    return '¿Eliminar la fuente «$identifier» del registro? También se quitará de todos los puntos a los que está asociada. No se puede deshacer.';
  }

  @override
  String get sourceCalculationDisclaimer =>
      'Los valores calculados son solo orientativos y se basan en constantes gamma y periodos de semidesintegración estándar. Para registros oficiales, contrasta con una fuente autorizada.';

  @override
  String get estimatedActivityFromMeasurementLabel =>
      'Actividad estimada (a partir del valor medido)';

  @override
  String get personsTooltip => 'Personas';

  @override
  String get personsTitle => 'Personas';

  @override
  String get newPersonButton => 'Añadir persona';

  @override
  String get newPersonTitle => 'Nueva persona';

  @override
  String get editPersonTitle => 'Editar persona';

  @override
  String get noPersonsYet =>
      'Aún no se han añadido personas. Añade una con el botón +.';

  @override
  String get personNameLabel => 'Nombre';

  @override
  String get medicalExamExpiryDateLabel => 'Vencimiento del examen médico';

  @override
  String get trainingExpiryDateLabel => 'Vencimiento de la formación';

  @override
  String get deletePersonConfirmTitle => 'Eliminar persona';

  @override
  String deletePersonConfirmMessage(String name) {
    return '¿Eliminar a «$name» del registro? También se quitará de todas las inspecciones a las que está asignada. No se puede deshacer.';
  }

  @override
  String get sessionPersonsTitle => 'Personal de esta inspección';

  @override
  String get noPersonsAttachedYet =>
      'Aún no hay personas asignadas a esta inspección.';

  @override
  String get attachPersonButton => 'Asignar persona';

  @override
  String get pickPersonTitle => 'Elegir persona';

  @override
  String get noPersonsToAttach =>
      'Aún no hay personas disponibles para añadir: crea primero una en la lista principal de Personas.';

  @override
  String get detachPersonConfirmTitle => 'Quitar persona';

  @override
  String detachPersonConfirmMessage(String name) {
    return '¿Quitar a «$name» de esta inspección? La persona permanece en el registro; solo se elimina esta asignación.';
  }

  @override
  String get expiryNotificationsSectionTitle => 'Notificaciones de vencimiento';

  @override
  String get expiryNotificationsSwitchTitle =>
      'Notificar fechas de vencimiento';

  @override
  String get expiryNotificationsSwitchSubtitle =>
      'Para los próximos vencimientos de fuentes (vida útil, inspección) y personas (examen médico, formación), enviadas a las 8:00 de la mañana.';

  @override
  String get expiryLeadTimeLabel => 'Con cuánta antelación notificar';

  @override
  String get expiryLeadSameDay => 'El mismo día';

  @override
  String get expiryLeadOneDay => '1 día antes';

  @override
  String get expiryLeadTwoDays => '2 días antes';

  @override
  String get expiryLeadOneWeek => '1 semana antes';

  @override
  String get expiryLeadTwoWeeks => '2 semanas antes';

  @override
  String expiryLeadMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count meses antes',
      one: '1 mes antes',
    );
    return '$_temp0';
  }

  @override
  String get expiryNotificationsPermissionDenied =>
      'Las notificaciones están bloqueadas en los ajustes del teléfono. Permite allí las notificaciones de RadRecon.';

  @override
  String get expiryNotificationTitleToday => 'Vence hoy';

  @override
  String get expiryNotificationTitleUpcoming => 'Vence pronto';

  @override
  String get expiryNotificationChannelName => 'Notificaciones de vencimiento';

  @override
  String get expiryNotificationChannelDescription =>
      'Próximos vencimientos de fuentes y personas';

  @override
  String get importRegistryCsv => 'Importar CSV';

  @override
  String get exportRegistryCsv => 'Exportar CSV';

  @override
  String get registryCsvExportSubject => 'Datos del registro de RadRecon (CSV)';

  @override
  String get duplicatePolicyTitle => 'Cuando existe un registro coincidente';

  @override
  String get duplicateReplace => 'Sustituir el registro existente';

  @override
  String get duplicateSkip => 'Omitir el registro coincidente';

  @override
  String get duplicateKeep => 'Importar como duplicado';

  @override
  String registryImportSummary(int imported, int replaced, int skipped) {
    return 'Importados: $imported, sustituidos: $replaced, omitidos: $skipped';
  }

  @override
  String get modbusTestConnectionButton => 'Probar conexión';

  @override
  String get modbusTestingLabel => 'Probando...';

  @override
  String get modbusTestSuccessTitle => 'Conexión correcta';

  @override
  String get modbusTestFailureTitle => 'Conexión fallida';

  @override
  String modbusTestValue(String value) {
    return 'Valor: $value';
  }

  @override
  String modbusTestPosition(String lat, String lon) {
    return 'Lat: $lat, Lon: $lon';
  }

  @override
  String missingFieldMessage(String field) {
    return 'Rellena: $field';
  }

  @override
  String get errorTitle => 'Error';

  @override
  String modbusReadErrorWithCode(String code) {
    return 'Error Modbus durante la lectura: $code';
  }

  @override
  String get instrumentDidNotSendValidValue =>
      'El instrumento no envió un valor válido.';

  @override
  String get gpsPositionReadFailed =>
      'No se pudo leer la posición GPS del instrumento.';

  @override
  String get instrumentIPAddressNotSet =>
      'No se ha definido la dirección IP del instrumento.';

  @override
  String get modbusUnitIdNotSet => 'No se ha definido el ID de unidad Modbus.';

  @override
  String get registerAddressNotSet =>
      'No se ha definido la dirección del registro.';

  @override
  String get failedToConnectToInstrument =>
      'No se pudo conectar con el instrumento.';

  @override
  String connectionErrorWithDetails(String error) {
    return 'Error de conexión: $error';
  }

  @override
  String get modbusAccessIncomplete =>
      'Los datos de acceso Modbus del instrumento están incompletos (IP, ID de unidad, dirección del registro).';

  @override
  String get noDisplayableContentForScreenshot =>
      'No hay contenido visible para la captura.';

  @override
  String get failedToConvertScreenshotToPng =>
      'No se pudo convertir la captura a PNG.';

  @override
  String get doseSourceOnline => 'En línea (desde el detector)';

  @override
  String get doseSourceManual => 'Manual';

  @override
  String get doseSourcePassive => 'Dosimetría pasiva';

  @override
  String annualDoseLabel(int year) {
    return 'Dosis en $year';
  }

  @override
  String get doseYearLabel => 'Año';

  @override
  String doseBreakdownLabel(String online, String manual, String passive) {
    return 'en línea $online · manual $manual · pasiva $passive';
  }

  @override
  String personDosesTitle(String name) {
    return 'Dosis – $name';
  }

  @override
  String get personDosesTooltip => 'Gestionar dosis';

  @override
  String get noDosesYet => 'Aún no hay registros de dosis de este año.';

  @override
  String get addPassiveDoseButton => 'Añadir dosimetría pasiva';

  @override
  String get newPassiveDoseTitle => 'Nueva dosimetría pasiva';

  @override
  String get editDoseTitle => 'Editar dosis';

  @override
  String get doseValueLabel => 'Dosis';

  @override
  String get dosePeriodStartLabel => 'Inicio del periodo de evaluación';

  @override
  String get dosePeriodEndLabel => 'Fin del periodo de evaluación';

  @override
  String get dosePeriodEndBeforeStartError =>
      'El fin no puede ser anterior al inicio.';

  @override
  String get doseTotalLabel => 'Total';

  @override
  String get doseDeleteConfirmTitle => 'Eliminar registro de dosis';

  @override
  String get doseDeleteConfirmMessage =>
      '¿Eliminar este registro de dosis? No se puede deshacer.';

  @override
  String sessionDoseDialogTitle(String name) {
    return 'Dosis de $name';
  }

  @override
  String get onlineDoseLabel => 'Dosis en línea';

  @override
  String get manualDoseLabel => 'Dosis manual';

  @override
  String get closeSurveyDosesTitle => 'Revisar dosis';

  @override
  String get closeSurveyDosesHint =>
      'Antes de cerrar, revisa o corrige la dosis de cada participante.';

  @override
  String autoLogDoseSaved(int count, String dose) {
    return 'Dosis guardada para $count persona(s): $dose';
  }

  @override
  String autoLogDoseNoPersons(String dose) {
    return 'La dosis medida ($dose) no se guardó porque no hay ninguna persona asignada a esta inspección.';
  }

  @override
  String autoLogDoseLabel(String dose) {
    return 'Dosis integrada: $dose';
  }

  @override
  String autoLogDoseGaps(int count) {
    return '$count laguna(s) de datos más larga(s) durante la medición';
  }

  @override
  String get autoLogDoseOnlyDoseRate =>
      'La dosis solo se puede calcular y guardar a partir de mediciones de tasa de dosis.';

  @override
  String get importPersonDosesCsv => 'Importar dosis (CSV)';

  @override
  String get exportPersonDosesCsv => 'Exportar dosis (CSV)';

  @override
  String get dataManagementSectionTitle => 'Gestión de datos';

  @override
  String get saveDatabaseButton => 'Guardar la base de datos en un archivo';

  @override
  String get loadDatabaseButton => 'Cargar la base de datos desde un archivo';

  @override
  String get clearDatabaseButton => 'Borrar la base de datos';

  @override
  String get companySwitchButton => 'Cambiar de empresa';

  @override
  String get dataManagementHint =>
      'El archivo de copia contiene todos los datos, incluidas las fotos, por lo que sirve para pasar a un teléfono nuevo o para mantener separados los datos de varias empresas.';

  @override
  String get saveDatabaseSubject =>
      'Copia de seguridad de la base de datos de RadRecon';

  @override
  String databaseSavedMessage(String path) {
    return 'Base de datos guardada: $path';
  }

  @override
  String get loadDatabaseConfirmTitle => 'Cargar base de datos';

  @override
  String get loadDatabaseConfirmBody =>
      'Al cargar se sobrescriben todos los datos que hay ahora en este dispositivo. Guárdalos antes si aún los necesitas. ¿Continuar?';

  @override
  String get loadButton => 'Cargar';

  @override
  String databaseLoadedMessage(String name) {
    return 'Cargado: $name';
  }

  @override
  String get clearDatabaseConfirmTitle => 'Borrar base de datos';

  @override
  String get clearDatabaseConfirmBody =>
      'Se eliminarán de forma permanente de este dispositivo todas las inspecciones, puntos de medida, instrumentos, fuentes, personas y fotos. No se puede deshacer: ¡haz antes una copia de seguridad!';

  @override
  String get databaseClearedMessage => 'Base de datos borrada.';

  @override
  String get companySwitchTitle => 'Cambiar de empresa';

  @override
  String get activeCompanyLabel => 'Empresa activa';

  @override
  String get companiesFolderLabel => 'Carpeta de empresas';

  @override
  String get chooseFolderButton => 'Elegir carpeta';

  @override
  String get resetFolderButton => 'Volver a la carpeta predeterminada';

  @override
  String get noCompaniesYet =>
      'Aún no hay empresas guardadas en esta carpeta. La empresa activa se guarda automáticamente en el primer cambio, o crea una nueva / añade un archivo de copia con los botones de arriba.';

  @override
  String companyBackupInfo(String date) {
    return 'Guardado: $date';
  }

  @override
  String get newCompanyButton => 'Nueva empresa';

  @override
  String get newCompanyDialogTitle => 'Crear nueva empresa';

  @override
  String get companyNameLabel => 'Nombre de la empresa';

  @override
  String get companyNameExistsMessage =>
      'Ya existe una empresa con este nombre.';

  @override
  String get createButton => 'Crear';

  @override
  String get addCompanyFromFileButton =>
      'Añadir empresa desde un archivo de copia';

  @override
  String get companySwitchConfirmTitle => 'Cambiar de empresa';

  @override
  String companySwitchConfirmBody(String company, String active) {
    return '¿Cambiar a $company? Los datos actuales se guardan automáticamente como $active.';
  }

  @override
  String get companySwitchAction => 'Cambiar';

  @override
  String companySwitchedMessage(String name) {
    return 'Empresa activa: $name';
  }

  @override
  String get deleteCompanyBackupTitle => 'Eliminar copia de seguridad';

  @override
  String deleteCompanyBackupBody(String name) {
    return '¿Eliminar de la carpeta la copia de seguridad de $name? Los datos cargados actualmente no se ven afectados.';
  }

  @override
  String get importPersonCsv => 'Importar personas (CSV)';

  @override
  String get exportPersonCsv => 'Exportar personas (CSV)';

  @override
  String get privateFolderHint =>
      'La app usa ahora su propia carpeta privada, a la que otras apps no pueden acceder. Elige una carpeta (p. ej. Descargas o Google Drive) para acceder a las copias desde el gestor de archivos.';

  @override
  String get contributorsTitle => 'Colaboradores';

  @override
  String get contributorsThanks =>
      'Gracias a todos los que ayudan a probar, desarrollar, traducir y revisar RadRecon. RadRecon es una iniciativa cívica sin ánimo de lucro creada por voluntarios.';

  @override
  String get contributorsOrganizationsTitle => 'Organizaciones y empresas';

  @override
  String get contributorsPeopleTitle => 'Personas';

  @override
  String get contributorsEmpty => 'La lista aún está vacía. ¡Sé el primero!';

  @override
  String get contributorsLoadError => 'No se pudo cargar la lista.';

  @override
  String get contributorsJoinHint =>
      '¿Quieres aparecer en la lista? Inscríbete como voluntario y dinos cómo quieres figurar:';

  @override
  String get contributorsCopyLink => 'Copiar enlace';

  @override
  String get contributorsLinkCopied => 'Enlace copiado.';

  @override
  String get contributorRoleTesting => 'Pruebas';

  @override
  String get contributorRoleDevelopment => 'Desarrollo';

  @override
  String get contributorRoleReview => 'Revisión experta';

  @override
  String get contributorRoleTranslation => 'Traducción';

  @override
  String get contributorRoleOther => 'Otro';

  @override
  String get regulatoryProfileLabel => 'Perfil normativo';

  @override
  String get regulatoryProfileInternational => 'Internacional (OIEA)';

  @override
  String get regulatoryProfileHungary => 'Hungría (OAH)';

  @override
  String get classificationTitle => 'Clasificación (D, R, exención)';

  @override
  String get classificationDisclaimer =>
      'Cálculo orientativo a partir de tablas de nucleídos y de la actividad actual (corregida por desintegración). La clasificación oficial la determinan la ley aplicable y la autoridad. La clase de laboratorio según MSZ 62-7 es un valor orientativo derivado de la actividad.';

  @override
  String get classificationUnsealedWork =>
      'Trabajo regular con fuentes no encapsuladas';

  @override
  String get classificationOutsideWorkplace =>
      'Uso fuera del lugar de trabajo con radiaciones';

  @override
  String get classificationTotal => 'Total (fuentes seleccionadas)';

  @override
  String get classificationPhysCat => 'Categoría de protección física';

  @override
  String get classificationProtCat => 'Categoría de protección radiológica';

  @override
  String get classificationUnknownCount =>
      'Fuentes sin R (nucleído desconocido)';

  @override
  String get classificationActivity => 'Actividad';

  @override
  String get classificationNotDecayCorrected =>
      'sin corrección por desintegración';

  @override
  String get classificationDInfinite => 'D = ∞ (no contribuye a R)';

  @override
  String get classificationDUnknown =>
      'No hay valor D para este nucleído, no se puede calcular R';

  @override
  String get classificationExemptUnknown =>
      'No hay valores de exención para este nucleído';

  @override
  String get classificationExemptActivity => 'Actividad exenta';

  @override
  String get classificationSpecificConc =>
      'Concentración de exención específica';

  @override
  String get classificationGeneralConc => 'general';

  @override
  String get classificationBelowExempt =>
      'La actividad es igual o inferior a la actividad exenta';

  @override
  String get classificationAboveExempt =>
      'La actividad supera la actividad exenta';

  @override
  String get classificationProtLevel => 'Nivel de protección física';

  @override
  String get classificationAdrConsignmentLimit => 'límite de bulto exento';

  @override
  String get classificationAdrBelow =>
      'la actividad es inferior (no es Clase 7)';

  @override
  String get classificationAdrAbove =>
      'la actividad es superior (también importa la concentración)';

  @override
  String get classificationLabIndustrial => 'Laboratorio industrial';

  @override
  String get classificationLabMedical => 'Laboratorio médico';

  @override
  String get classificationLabAboveIII => '> III';

  @override
  String get classificationLabOps => 'Tipos de operación permitidos';

  @override
  String get classificationLabUnknown =>
      'MSZ 62-7: no hay valor AM para este nucleído';

  @override
  String get autoLogChartTitle => 'Valor medido a lo largo del tiempo';

  @override
  String get gpsAverageButton => 'GPS promediado';

  @override
  String get gpsAverageTitle => 'Promediado de posición';

  @override
  String get gpsAverageHint =>
      'Quédate quieto en un mismo lugar durante la medición. Un tiempo de promediado mayor da un resultado más fiable; a cielo abierto es mejor. Las muestras se ponderan por su precisión y se descartan las posiciones atípicas.';

  @override
  String get gpsAverageStart => 'Iniciar';

  @override
  String get gpsAverageUse => 'Usar';

  @override
  String get gpsAverageSamples => 'Muestras';

  @override
  String get gpsAverageCurrent => 'Precisión actual';

  @override
  String get gpsAverageResult => 'Precisión estimada del promedio';

  @override
  String get modbusAverageButton => 'Medición promediada';

  @override
  String get modbusAverageRunning => 'Promediando';

  @override
  String get modbusAverageDone => 'Listo';

  @override
  String get modbusAverageTooFew =>
      'Se necesitan al menos 2 muestras válidas para calcular la incertidumbre; solo se introdujo el valor.';

  @override
  String get modbusNoChannelForType =>
      'No hay ningún registro Modbus configurado para este tipo de medida en este instrumento.';

  @override
  String get modbusChannelsTitle => 'Magnitudes medidas y registros';

  @override
  String get modbusChannelsHelper =>
      'Un registro y una unidad por tipo de medida. La consulta manual, el promedio y el registro automático leen el registro del tipo seleccionado.';

  @override
  String get modbusAddChannelButton => 'Añadir registro';

  @override
  String get modbusDuplicateChannelType =>
      'Esta magnitud ya tiene un registro. Solo se permite uno por tipo.';

  @override
  String get modbusChannelsRequired =>
      'Introduzca al menos un registro Modbus.';

  @override
  String get measurementErrorLabel => 'Incertidumbre (±)';

  @override
  String get measurementErrorHelper =>
      'En una medición promediada es la incertidumbre típica de la media (1σ); también puede introducirse a mano en valores introducidos manualmente. Se incluye en el protocolo.';

  @override
  String get measurementAveragedLabel => 'Medición promediada';

  @override
  String get csvHeaderValueError => 'Incertidumbre (±)';

  @override
  String get csvHeaderAveraging => 'Promediado (muestras; s)';

  @override
  String get helpManualTitle => 'Ayuda (manual de usuario)';

  @override
  String get helpManualOpenError => 'No se pudo abrir el manual.';

  @override
  String get appVersionLabel => 'Versión';

  @override
  String get appUpdateTitle => 'Nueva versión disponible';

  @override
  String appUpdateAvailableMessage(String version) {
    return 'La versión $version está disponible. Actualiza la aplicación para obtener las últimas mejoras.';
  }

  @override
  String appUpdateRequiredMessage(String version) {
    return 'Esta versión ya no es compatible. Actualiza a la versión $version para continuar.';
  }

  @override
  String get appUpdateLater => 'Más tarde';

  @override
  String get appUpdateNow => 'Actualizar';

  @override
  String get rrRoleSurveyor => 'Encuestador';

  @override
  String get rrRoleVictim => 'Afectado / víctima';

  @override
  String get rrTriageNone => 'Sin clasificar';

  @override
  String get rrTriageRed => 'Rojo – atención inmediata';

  @override
  String get rrTriageYellow => 'Amarillo – atención diferida';

  @override
  String get rrTriageGreen => 'Verde – lesión leve';

  @override
  String get rrTriageBlack => 'Negro – fallecido / sin atención';

  @override
  String get rrConditionInjury => 'Lesión';

  @override
  String get rrConditionIllness => 'Enfermedad';

  @override
  String get rrAffectedPrefix => 'Afectado';

  @override
  String get rrEditStatusTooltip => 'Función, triaje, lesiones';

  @override
  String get rrRoleLabel => 'Función';

  @override
  String get rrTriageCategoryLabel => 'Categoría de triaje';

  @override
  String get rrInjuriesAndIllnesses => 'Lesiones y enfermedades';

  @override
  String get rrDescriptionHint => 'Descripción';

  @override
  String get rrAddItem => 'Añadir elemento';

  @override
  String get rrDeleteTooltip => 'Eliminar';

  @override
  String get rrMeteoSection => 'Meteorología (opcional)';

  @override
  String get rrMetTemp => 'Temperatura del aire (°C)';

  @override
  String get rrMetHumidity => 'Humedad relativa (%)';

  @override
  String get rrMetPressure => 'Presión atmosférica (hPa)';

  @override
  String get rrMetWind => 'Velocidad del viento (m/s)';

  @override
  String get rrMetWindDir => 'Dirección del viento (°)';

  @override
  String get rrMetGust => 'Racha de viento (m/s)';

  @override
  String get rrMetPrecipIntensity => 'Intensidad de precipitación (mm/h)';

  @override
  String get rrMetSolar => 'Radiación solar (W/m²)';

  @override
  String get rrMetCloud => 'Nubosidad (octavos, 0–8)';

  @override
  String get rrMetVisibility => 'Visibilidad (m)';

  @override
  String get rrMetSoil => 'Humedad del suelo (%)';

  @override
  String get rrMetAerosol => 'Concentración de aerosoles (µg/m³)';

  @override
  String get rrPrecipState => 'Estado de precipitación';

  @override
  String get rrPrecipNone => 'Sin precipitación';

  @override
  String get rrPrecipDrizzle => 'Llovizna';

  @override
  String get rrPrecipRain => 'Lluvia';

  @override
  String get rrPrecipSnow => 'Nieve';

  @override
  String get rrPrecipSleet => 'Aguanieve';

  @override
  String get rrPrecipHail => 'Granizo';

  @override
  String get rrMetOther => 'Otra observación';

  @override
  String get rrGasSection => 'Medición de gases';

  @override
  String get rrAddGas => 'Añadir gas';

  @override
  String get rrGasSpecies => 'Compuesto';

  @override
  String get rrGasOther => 'Otro';

  @override
  String get rrGasOtherName => 'Nombre del compuesto';

  @override
  String get rrFormulaLabel => 'Fórmula';

  @override
  String get rrGasConcentration => 'Concentración';

  @override
  String get rrGasUnit => 'Unidad';

  @override
  String get rrInvalidValue => 'Valor no válido';

  @override
  String get rrGasAmmonia => 'Amoníaco';

  @override
  String get rrGasBenzene => 'Benceno';

  @override
  String get rrGasPhosphine => 'Fosfina';

  @override
  String get rrGasPhosgene => 'Fosgeno';

  @override
  String get rrGasHydrogen => 'Hidrógeno';

  @override
  String get rrGasHydrogenCyanide => 'Cianuro de hidrógeno';

  @override
  String get rrGasVoc => 'Compuestos orgánicos volátiles';

  @override
  String get rrGasSulfurDioxide => 'Dióxido de azufre';

  @override
  String get rrGasSulfurHexafluoride => 'Hexafluoruro de azufre';

  @override
  String get rrGasHydrogenSulfide => 'Sulfuro de hidrógeno';

  @override
  String get rrGasChlorine => 'Cloro';

  @override
  String get rrGasMethane => 'Metano';

  @override
  String get rrGasMethanol => 'Metanol';

  @override
  String get rrGasMethylSalicylate => 'Salicilato de metilo';

  @override
  String get rrGasNitricOxide => 'Monóxido de nitrógeno';

  @override
  String get rrGasNitrogenDioxide => 'Dióxido de nitrógeno';

  @override
  String get rrGasNitrogenOxides => 'Óxidos de nitrógeno';

  @override
  String get rrGasOxygen => 'Oxígeno';

  @override
  String get rrGasOzone => 'Ozono';

  @override
  String get rrGasPropane => 'Propano';

  @override
  String get rrGasCarbonDioxide => 'Dióxido de carbono';

  @override
  String get rrGasCarbonMonoxide => 'Monóxido de carbono';

  @override
  String get rrGasToluene => 'Tolueno';

  @override
  String get rrGasTributylPhosphate => 'Fosfato de tributilo';

  @override
  String get measurementTypeMeteorology => 'Meteorología';

  @override
  String get measurementTypeGasMeasurement => 'Medición de gases';

  @override
  String get mapAreaButtonTooltip => 'Marcar área';

  @override
  String get mapAreaListTooltip => 'Áreas marcadas';

  @override
  String get mapAreaNewTitle => 'Nueva área';

  @override
  String get mapAreaNameLabel => 'Nombre (p. ej. Área medida)';

  @override
  String get mapAreaNameRequired => 'Introduzca el nombre del área.';

  @override
  String get mapAreaShapeLabel => 'Forma';

  @override
  String get mapAreaPolygon => 'Polígono';

  @override
  String get mapAreaCircle => 'Círculo';

  @override
  String get mapAreaColorLabel => 'Color';

  @override
  String get mapAreaStartDrawing => 'Dibujar';

  @override
  String get mapAreaHintPolygon => 'Toque las esquinas y luego pulse Listo.';

  @override
  String get mapAreaHintCircle =>
      'Toque el centro y luego un punto del borde para fijar el radio.';

  @override
  String get mapAreaMinPointsError => 'Se necesitan al menos 3 esquinas.';

  @override
  String get mapAreaCircleIncomplete => 'Marque el centro y el radio.';

  @override
  String get mapAreaUndo => 'Deshacer';

  @override
  String get mapAreaDone => 'Listo';

  @override
  String get mapAreaNoAreas => 'No hay áreas marcadas.';

  @override
  String get mapAreaDeleteConfirm => '¿Eliminar el área seleccionada?';

  @override
  String get mapAreaDeleteTooltip => 'Eliminar área';

  @override
  String get unitConverterTitle => 'Conversor de unidades';

  @override
  String get unitConverterCategoryLabel => 'Magnitud';

  @override
  String get unitConverterValueLabel => 'Valor';

  @override
  String get unitConverterFromLabel => 'Unidad de origen';

  @override
  String get unitConverterMolarMassLabel => 'Masa molar (g/mol)';

  @override
  String get unitConverterMolarMassHint =>
      'Para convertir entre concentración másica y volumétrica se necesita la masa molar, p. ej. CO: 28,01. Cálculo a 25 °C, 1 atm.';

  @override
  String get unitConverterNeedsMolarMass =>
      'Introduzca la masa molar para convertir entre unidades de masa y de volumen.';

  @override
  String get unitConverterEnterValue => 'Introduzca un valor.';

  @override
  String get unitConverterTapHint =>
      'Toque una fila: el valor se convierte a esa unidad y pasa a ser la unidad de origen.';

  @override
  String get unitConverterGasNote =>
      'La unidad %LIE de la concentración de gas no se puede convertir, porque depende del límite del gas.';

  @override
  String get unitCatDose => 'Dosis';

  @override
  String get unitCatDoseRate => 'Tasa de dosis';

  @override
  String get unitCatActivity => 'Actividad';

  @override
  String get unitCatActivityConcentration => 'Concentración de actividad';

  @override
  String get unitCatSurfaceContamination => 'Contaminación superficial';

  @override
  String get unitCatCountRate => 'Tasa de conteo';

  @override
  String get unitCatLength => 'Longitud';

  @override
  String get unitCatArea => 'Superficie';

  @override
  String get unitCatVolume => 'Volumen';

  @override
  String get unitCatMass => 'Masa';

  @override
  String get unitCatTemperature => 'Temperatura';

  @override
  String get unitCatPressure => 'Presión';

  @override
  String get unitCatSpeed => 'Velocidad';

  @override
  String get unitCatTime => 'Tiempo';

  @override
  String get unitCatIrradiance => 'Irradiancia';

  @override
  String get unitCatRainRate => 'Intensidad de precipitación';

  @override
  String get unitCatMassConcentration => 'Concentración másica (aerosol)';

  @override
  String get unitCatGasConcentration => 'Concentración de gas';

  @override
  String get unitConverterGasPick => 'Seleccionar gas (rellena la masa molar)';

  @override
  String get decayCalcTitle => 'Calculadora de desintegración';

  @override
  String get decayCalcIsotope => 'Isótopo';

  @override
  String get decayCalcCustom => 'Otro (vida media propia)';

  @override
  String get decayCalcHalfLife => 'Vida media';

  @override
  String get decayCalcInitialActivity => 'Actividad inicial';

  @override
  String get decayCalcElapsed => 'Tiempo transcurrido';

  @override
  String get decayCalcTargetActivity => 'Actividad objetivo';

  @override
  String get decayCalcModeForward => 'Actividad tras el tiempo t';

  @override
  String get decayCalcModeBackward => 'Tiempo hasta la actividad objetivo';

  @override
  String get decayCalcDistance => 'Distancia (m, opcional)';

  @override
  String get decayCalcResultActivity => 'Actividad';

  @override
  String get decayCalcResultRemaining => 'Fracción restante';

  @override
  String get decayCalcResultHalfLives => 'Número de vidas medias';

  @override
  String get decayCalcResultDoseRate => 'Tasa de dosis a la distancia';

  @override
  String get decayCalcResultTime => 'Tiempo necesario';

  @override
  String get decayCalcErrorTarget =>
      'La actividad objetivo debe ser positiva y menor que la inicial.';

  @override
  String get decayCalcNeedsInput => 'Introduzca los números.';

  @override
  String get decayCalcNoHalfLife => 'Introduzca la vida media.';

  @override
  String get decayCalcNote =>
      'Desintegración exponencial pura; no incluye hijos ni otra radiación.';

  @override
  String get doseLimitTitle => 'Límite de dosis anual';

  @override
  String get doseLimitCategoryOccupational => 'Ocupacional';

  @override
  String get doseLimitCategoryPublic => 'Público';

  @override
  String get doseLimitSourceOah => 'Decreto OAH 2/2022 (IV. 29.)';

  @override
  String get doseLimitSourceIaea => 'IAEA GSR Part 3';

  @override
  String get doseLimitUsedLabel => 'utilizado';

  @override
  String get doseLimitStatusOk => 'dentro del límite';

  @override
  String get doseLimitStatusWarning => 'nivel de aviso alcanzado';

  @override
  String get doseLimitStatusExceeded => 'límite superado';

  @override
  String get doseLimitNote =>
      'Comprobación de un año; no se aplica el promedio de cinco años de la AIEA.';

  @override
  String get displayUnitsHint =>
      'La visualización y el protocolo usan estas unidades. Las exportaciones (CSV, ZIP) y las copias de seguridad conservan siempre la unidad almacenada.';

  @override
  String get displayDoseUnitLabel => 'Unidad de dosis personal';

  @override
  String get displayDoseAutoOption =>
      'Automático (µSv, mSv por encima de 1 mSv)';

  @override
  String get displaySurfaceUnitLabel => 'Unidad de contaminación superficial';

  @override
  String get displayTemperatureUnitLabel => 'Unidad de temperatura';

  @override
  String get displayPressureUnitLabel => 'Unidad de presión';

  @override
  String get displayWindUnitLabel => 'Unidad de velocidad del viento';

  @override
  String get protoTitle => 'Acta de medición radiológica de campo';

  @override
  String get protoCompany => 'Empresa';

  @override
  String get protoSurveyName => 'Nombre del levantamiento';

  @override
  String get protoLocation => 'Lugar';

  @override
  String get protoStarted => 'Inicio del levantamiento';

  @override
  String get protoClosed => 'Cierre del levantamiento';

  @override
  String get protoNotes => 'Observaciones';

  @override
  String get protoOngoing => 'en curso';

  @override
  String get protoDate => 'Fecha';

  @override
  String get protoSignature => 'Firma';

  @override
  String get protoSurveyedBy => 'Levantamiento realizado por';

  @override
  String get protoColon => ': ';

  @override
  String get protoDecimalSep => ',';

  @override
  String get protoDateTimeFormat => 'dd/MM/yyyy HH:mm';

  @override
  String get protoDateFormat => 'dd/MM/yyyy';

  @override
  String get protoPointsHeading => 'Puntos de medición';

  @override
  String get protoSourceHeading => 'Análisis de la fuente';

  @override
  String get protoNoSourcePoints =>
      'Ningún punto de medición con fuente asignada o estimación de actividad.';

  @override
  String get protoSourceNote =>
      'Solo se incluyen los puntos de medición con fuente asignada o estimación de actividad. Los valores calculados son solo orientativos.';

  @override
  String get protoDosimeterHeading => 'Dosímetros';

  @override
  String get protoVictimsHeading => 'Personas afectadas (víctimas)';

  @override
  String get protoAreasHeading => 'Zonas marcadas';

  @override
  String get protoMeteoHeading => 'Meteorología';

  @override
  String get protoGasHeading => 'Medición de gases';

  @override
  String get protoPhotosHeading => 'Fotografías';

  @override
  String get protoScreenshotsHeading => 'Capturas de pantalla';

  @override
  String get protoPhotoUnreadable => '(la foto no se puede leer)';

  @override
  String get protoNoDosimeter => 'Ningún dosimetro registrado';

  @override
  String get protoYes => 'sí';

  @override
  String get protoNo => 'no';

  @override
  String get protoColType => 'Tipo';

  @override
  String get protoColValue => 'Valor';

  @override
  String get protoColUnit => 'Unidad';

  @override
  String protoColDistance(String unit) {
    return 'Distancia a la fuente ($unit)';
  }

  @override
  String get protoColInstrument => 'Instrumento';

  @override
  String get protoColGps => 'Coordenadas GPS';

  @override
  String protoColGpsAccuracy(String unit) {
    return 'Precisión GPS ($unit)';
  }

  @override
  String get protoColTime => 'Fecha y hora';

  @override
  String get protoColPhoto => 'Archivo de foto';

  @override
  String get protoColEstActivity =>
      'Actividad estimada (a partir de la medición)';

  @override
  String get protoColAttached => 'Fuente(s) asignada(s)';

  @override
  String get protoColCalcTotal => 'Tasa de dosis calculada';

  @override
  String get protoColMeasured => 'Tasa de dosis medida';

  @override
  String get protoColDiff => 'Desviación';

  @override
  String get protoColIdentifier => 'Identificador';

  @override
  String get protoColWearer => 'Portador';

  @override
  String get protoColReading => 'Lectura (inicio → fin)';

  @override
  String get protoColDose => 'Dosis';

  @override
  String get protoColCounted => 'Computado';

  @override
  String get protoColFormula => 'Fórmula';

  @override
  String get protoColName => 'Nombre';

  @override
  String get protoColTriage => 'Triaje';

  @override
  String get protoColInjuries => 'Lesiones';

  @override
  String get protoColIllnesses => 'Enfermedades';

  @override
  String get protoColAreaName => 'Nombre de la zona';

  @override
  String get protoColShape => 'Forma';

  @override
  String get protoColGeometry => 'Geometría';

  @override
  String get protoColAreaSize => 'Superficie (m²)';

  @override
  String protoColTemp(String unit) {
    return 'Temp. ($unit)';
  }

  @override
  String get protoColHumidity => 'Humedad (%)';

  @override
  String protoColPressure(String unit) {
    return 'Presión ($unit)';
  }

  @override
  String protoColWind(String unit) {
    return 'Viento ($unit)';
  }

  @override
  String get protoColWindDir => 'Dirección del viento (°)';

  @override
  String protoColGust(String unit) {
    return 'Racha ($unit)';
  }

  @override
  String get protoColPrecip => 'Precipitación';

  @override
  String get protoColPrecipIntensity => 'Intensidad de precip. (mm/h)';

  @override
  String get protoColSolar => 'Radiación solar (W/m²)';

  @override
  String get protoColCloud => 'Nubosidad (octavos)';

  @override
  String get protoColVisibility => 'Visibilidad (m)';

  @override
  String get protoColSoil => 'Humedad del suelo (%)';

  @override
  String get protoColAerosol => 'Aerosol (µg/m³)';

  @override
  String get protoColOther => 'Otros';

  @override
  String get protoShapePolygon => 'Polígono';

  @override
  String get protoShapeCircle => 'Círculo';

  @override
  String protoCornerPoints(String count) {
    return '$count vértices';
  }

  @override
  String protoCenterRadius(String lat, String lon, String radius) {
    return 'centro: $lat, $lon; radio: $radius m';
  }

  @override
  String protoPersonDose(String name, String total) {
    return '$name (dosis: $total)';
  }

  @override
  String protoPersonDoseBreakdown(String name, String total, String breakdown) {
    return '$name (dosis: $total – $breakdown)';
  }

  @override
  String protoDoseSession(String dose) {
    return 'medición $dose';
  }

  @override
  String protoDoseDosimeter(String dose) {
    return 'dosímetro $dose';
  }

  @override
  String protoInstrumentWithSerial(String name, String serial) {
    return '$name (nº de serie: $serial)';
  }

  @override
  String protoCalibValidUntil(String date) {
    return 'válido hasta $date';
  }

  @override
  String protoCalibCertificate(String number) {
    return 'certificado: $number';
  }

  @override
  String get protoCalibExpiredAtMeasure =>
      ' – CADUCADO en el momento de la medición';

  @override
  String protoCalibFallback(String date) {
    return 'Calibración válida hasta $date';
  }

  @override
  String get protoUnshielded => 'sin blindaje';

  @override
  String protoShieldedActivity(String activity) {
    return 'blindada: $activity';
  }

  @override
  String protoInputData(String measured, String distance) {
    return 'Datos de entrada: medido $measured, distancia $distance';
  }

  @override
  String get protoShieldingInline => 'blindaje';

  @override
  String protoTransmission(String value) {
    return 'transmisión T = $value';
  }

  @override
  String protoNuclideIdPrefix(String text) {
    return 'Identificación del nucleido: $text';
  }

  @override
  String get protoShotMap => 'Mapa';

  @override
  String get protoShotList => 'Lista de puntos';

  @override
  String protoPhotoCaption(
    String index,
    String type,
    String location,
    String time,
  ) {
    return 'Punto $index · $type · $location · $time';
  }

  @override
  String get mapMeasureTooltip => 'Medición de distancia';

  @override
  String get mapMeasureHint =>
      'Toca dos puntos para trazar una línea. Toca la etiqueta de una línea para seleccionarla, cambiar su color o borrarla.';

  @override
  String get mapMeasureClear => 'Borrar todo';

  @override
  String get mapMeasureDeleteSelected => 'Borrar selección';

  @override
  String get measurementTypeActivity => 'Actividad';

  @override
  String get measurementTypeActivityConcentration =>
      'Concentración de actividad';

  @override
  String get measurementTypeSpectrum => 'Espectro';

  @override
  String get spectrumKindLabel => 'Tipo de espectro';

  @override
  String get spectrumKindAlpha => 'Alfa';

  @override
  String get spectrumKindBeta => 'Beta';

  @override
  String get spectrumKindGamma => 'Gamma';

  @override
  String get spectrumFileButton => 'Seleccionar archivo de espectro (N42)';

  @override
  String get spectrumFileChangeButton => 'Reemplazar el archivo de espectro';

  @override
  String get spectrumFileRequiredError =>
      'Selecciona un archivo de espectro (N42) o haz una foto del espectro.';

  @override
  String get spectrumParseError =>
      'El archivo no se puede leer como espectro N42 (comprimido o con formato incorrecto).';

  @override
  String get spectrumLogScaleLabel => 'Escala logarítmica';

  @override
  String get spectrumChannelAxis => 'Canal';

  @override
  String get spectrumEnergyAxis => 'Energía';

  @override
  String spectrumSummaryText(
    String kind,
    String channels,
    String liveTime,
    String counts,
  ) {
    return '$kind · $channels canales · tiempo vivo $liveTime · $counts cuentas';
  }

  @override
  String get spectrumNoFileLabel => 'Sin archivo de espectro';

  @override
  String get basisKindLabel => 'Base de la muestra';

  @override
  String get basisMass => 'Masa';

  @override
  String get basisVolume => 'Volumen';

  @override
  String get basisArea => 'Superficie';

  @override
  String get basisAmountLabel => 'Cantidad de muestra';

  @override
  String get concentrationCalcTitle =>
      'Calcular la concentración a partir de la actividad total';

  @override
  String get concentrationTotalActivityLabel => 'Actividad total';

  @override
  String get concentrationCalcButton => 'Calcular en el campo';

  @override
  String get concentrationCalcError =>
      'Introduce una actividad total válida y una cantidad de muestra positiva.';

  @override
  String protoSpectrumCaption(String idx, String kind, String location) {
    return 'Espectro n.º $idx ($kind): $location';
  }

  @override
  String protoSpectrumFile(String name) {
    return 'Archivo de espectro: $name';
  }

  @override
  String get spectrumKindNeutron => 'Neutrón';

  @override
  String get basisMassSettingLabel =>
      'Unidad de masa predeterminada (concentración)';

  @override
  String get basisVolumeSettingLabel =>
      'Unidad de volumen predeterminada (concentración)';

  @override
  String get basisAreaSettingLabel =>
      'Unidad de superficie predeterminada (concentración)';

  @override
  String get spectrumChooseTitle =>
      'El archivo contiene varios espectros – elija uno';

  @override
  String get csvHeaderBasis => 'Muestra (cantidad y unidad)';

  @override
  String get csvHeaderSpectrum =>
      'Espectro (tipo; canales; tiempo vivo; cuentas)';

  @override
  String get measurementTypeCountRate => 'Tasa de cuenta';

  @override
  String get radiationAlpha => 'Alfa';

  @override
  String get radiationBeta => 'Beta';

  @override
  String get radiationGamma => 'Gamma';

  @override
  String get radiationNeutron => 'Neutrón';

  @override
  String get radiationKindLabel => 'Tipo de radiación';

  @override
  String get doseQuantityLabel => 'Magnitud';

  @override
  String get doseQuantityH10 =>
      'Tasa de equivalente de dosis ambiental (H*(10))';

  @override
  String get doseQuantityHp => 'Tasa de equivalente de dosis personal (Hp(d))';

  @override
  String get doseQuantityHprime =>
      'Tasa de equivalente de dosis direccional (H\'(d,Ω))';

  @override
  String get doseQuantityKerma => 'Tasa de kerma en aire (K)';

  @override
  String get doseDepthLabel => 'Profundidad (d, mm)';

  @override
  String get csvHeaderRadiation => 'Radiación';

  @override
  String get csvHeaderQuantity => 'Magnitud (dosis)';

  @override
  String get surveyPurposeLabel => 'Finalidad del levantamiento';

  @override
  String get surveyPurposeGeneral => 'General (sin finalidad)';

  @override
  String get purposeWaste => 'Levantamiento de residuos';

  @override
  String get purposeEnvironmental => 'Medición ambiental';

  @override
  String get purposeAccident => 'Inspección de accidente';

  @override
  String get purposeSampling => 'Toma de muestras';

  @override
  String get protocolFieldsTooltip => 'Campos del acta';

  @override
  String get protocolFieldsTitle => 'Campos del acta';

  @override
  String get protocolFieldsWasteSection => 'Datos del bulto de residuos';

  @override
  String get protocolFieldsCustomSection => 'Campos personalizados';

  @override
  String get addCustomFieldButton => 'Añadir campo';

  @override
  String get customFieldNameLabel => 'Nombre del campo';

  @override
  String get customFieldValueLabel => 'Valor';

  @override
  String get registryClassificationTitle => 'Total del registro';

  @override
  String get sourceNotifyLabel => 'Recordatorio de caducidad para esta fuente';

  @override
  String get activityUnknownCalcWarning =>
      'Actividad o fecha de referencia desconocidas: no se muestra la tasa de dosis calculada.';

  @override
  String get surveyClassEmpty =>
      'Este estudio no tiene fuentes. Asigna una fuente a un punto de medición o añádela como fuente encontrada.';

  @override
  String get surveyClassNoRSum =>
      'No hay R calculable: no hay fuentes incluidas, o ninguna con actividad y radionucleido conocidos.';

  @override
  String get surveyClassLowerBound =>
      'Datos incompletos: la categoría es solo una estimación por defecto. Las fuentes que faltan pueden exigir un nivel más estricto.';

  @override
  String get surveyClassIncompleteSource =>
      'Datos incompletos: sin actividad ni radionucleido, por lo que no cuenta en el total.';

  @override
  String get surveyClassCalcDate => 'Fecha de cálculo';

  @override
  String get surveyClassCalcDateDefault => 'Predeterminado: inicio del estudio';

  @override
  String get surveyClassIncluded => 'Incluida en la clasificación del estudio';

  @override
  String get foundSourceButton => 'Añadir fuente encontrada';

  @override
  String get foundSourceTitle => 'Fuente encontrada';

  @override
  String get foundSourceNuclideLabel => 'Radionucleido';

  @override
  String get foundSourceActivityLabel => 'Actividad';

  @override
  String get foundSourceOriginLabel => 'Origen';

  @override
  String get foundSourceAddNuclide => 'Añadir radionucleido';

  @override
  String get foundSourceUnknownHint =>
      'Si la actividad o la composición son desconocidas, dejar vacío. Una fuente así no entra en el total de clasificación, solo se marca.';

  @override
  String get foundSourceOriginMeasurement =>
      'Estimada a partir de la tasa de dosis';

  @override
  String get foundSourceOriginShielded =>
      'Tasa de dosis, corregida por blindaje';

  @override
  String get foundSourceOriginSpectrum => 'Del espectro';

  @override
  String get foundSourceOriginManual => 'Manual';

  @override
  String get foundSourceNuclideRequiredError =>
      'Introduce el nombre del radionucleido o elimina la fila.';

  @override
  String get foundSourceNoDistanceError =>
      'Introduce la distancia a la fuente.';

  @override
  String get removeFieldTooltip => 'Eliminar campo';

  @override
  String get protocolFieldPackageId => 'Identificador del bulto';

  @override
  String get protocolFieldMassKg => 'Masa (kg)';

  @override
  String get protocolFieldOrigin => 'Origen (edificio, sala)';

  @override
  String get protocolFieldHalfLife => 'Categoría de vida media';

  @override
  String get protocolFieldContainer => 'Embalaje';

  @override
  String get protocolFieldStorage => 'Ubicación de almacenamiento';

  @override
  String get protocolFieldBetaWork => 'Trabajo con isótopos beta';

  @override
  String get protocolFieldWipeResult => 'Resultado de la muestra de frotis';

  @override
  String get protocolFieldWasteCategory => 'Clasificación (VLLW / LLW / ILW)';

  @override
  String get protocolFieldMeasuredBy => 'Medido por';

  @override
  String get halfLifeVeryShort => 'Muy corta (< 65 días)';

  @override
  String get halfLifeShortMedium => 'Corta–media (≤ 30 años)';

  @override
  String get halfLifeLong => 'Larga (> 30 años)';

  @override
  String get answerYes => 'Sí';

  @override
  String get answerNo => 'No';

  @override
  String get protoFieldsHeading => 'Datos adicionales';

  @override
  String get protoFieldsColField => 'Campo';

  @override
  String get protoFieldsColValue => 'Valor';

  @override
  String get wasteLimitLabel => 'Límite de kerma en aire (10 cm, 10 mGy/h)';

  @override
  String get wasteLimitNoKerma =>
      'Sin medición de kerma en aire (K), el límite no puede verificarse';

  @override
  String get wasteLimitNoValidPoint =>
      'Ningún punto de kerma en aire medido a 10 cm o menos';

  @override
  String get wasteLimitMaxPrefix => 'máximo';

  @override
  String get wasteLimitOk => 'cumple';

  @override
  String get wasteLimitExceeded => 'no cumple';

  @override
  String get wasteLimitOtherNote => 'los puntos H*(10)/Hp no se comparan';

  @override
  String get wasteIsotopesLabel => 'Nucleidos';

  @override
  String get wasteNoIsotopes => 'No se ha introducido ningún nucleido';

  @override
  String get wasteIsotopeRowLabel => 'Nucleido';

  @override
  String get wasteHalfLifeLe30 => 'T½ ≤ 30 años';

  @override
  String get wasteHalfLifeGt30 => 'T½ > 30 años';

  @override
  String get wasteSLabel => 'Valor S (Σ AK_i / SMEAK_i)';

  @override
  String get wasteSNotComputable =>
      'no calculable (falta masa, actividad o valor SMEAK)';

  @override
  String get wasteCategoryLabel => 'Clasificación (orientativa)';

  @override
  String get isotopesSectionTitle => 'Nucleidos y actividad';

  @override
  String get isotopeNameLabel => 'Nucleido (p. ej. Co-60)';

  @override
  String get isotopeActivityLabel => 'Actividad (Bq)';

  @override
  String get isotopeHalfLifeLabel => 'Vida media';

  @override
  String get addIsotopeButton => 'Añadir nucleido';

  @override
  String get removeIsotopeTooltip => 'Eliminar nucleido';

  @override
  String get purposeDecommissioning =>
      'Desclasificación (fin de la vigilancia)';

  @override
  String get protocolFieldsDecomSection => 'Datos de la desclasificación';

  @override
  String get decomLimitLabel =>
      'Límite de equivalente de dosis ambiental (10 cm, 1 µSv/h)';

  @override
  String get decomLimitNoH10 =>
      'Sin medición de H*(10), el límite no puede verificarse';

  @override
  String get decomLimitNoValidPoint =>
      'Ningún punto H*(10) medido a 10 cm o menos';

  @override
  String get decomLimitOtherNote =>
      'los puntos de otras magnitudes no se comparan';

  @override
  String get decomSurfaceLabel => 'Contaminación superficial (3.1–3.3)';

  @override
  String get decomSurfaceMaxPrefix => 'valor máximo medido';

  @override
  String get decomSurfaceReview =>
      'evaluación necesaria (los límites dependen de la contaminación fija/no fija y del tipo de radiación)';

  @override
  String get decomSurfaceNone =>
      'no se ha medido contaminación superficial (Bq/cm²)';

  @override
  String get decomWorkplaceName => 'Nombre del puesto de trabajo';

  @override
  String get decomWorkplaceAddress => 'Dirección del puesto de trabajo';

  @override
  String get decomUsePermit =>
      'Número de licencia de uso de material radiactivo';

  @override
  String get decomDeconPermit =>
      'Número y titular de la licencia de descontaminación/desmantelamiento';

  @override
  String get decomUseEndDate => 'Fecha de fin de uso del material radiactivo';

  @override
  String get decomWorkplaceDescription =>
      'Descripción del puesto (diseño, calidad de superficies, campanas de extracción, colectores de aguas residuales)';

  @override
  String get decomDeconMethod =>
      'Método de descontaminación y contaminación superficial inicial';

  @override
  String get decomDismantledEquipment =>
      'Equipos desmontados: nombre y cantidad';

  @override
  String get decomWasteRemoved =>
      'Residuos radiactivos: tipo, actividad, cantidad, copia del acta de recepción';

  @override
  String get decomReleasedMaterials =>
      'Materiales liberados: tipo, actividad, cantidad, número de licencia o notificación de liberación, copia del acta de recepción';

  @override
  String get decomTransferredMaterials =>
      'Materiales radiactivos cedidos a otro titular: tipo, actividad, cantidad, copia del acta de cesión';

  @override
  String get decomSurfaceMethod =>
      'Método de medición de la contaminación superficial';

  @override
  String get decomSurfaceInstruments =>
      'Instrumentos de contaminación superficial: tipo, sensibilidad, número de calibración y validez';

  @override
  String get decomDoseInstruments =>
      'Instrumentos de tasa de equivalente de dosis: tipo, número de calibración y validez';

  @override
  String get decomSoilMethod =>
      'Materiales estructurales, paredes, suelo, terreno: método de medición y lugares de muestreo';

  @override
  String get decomMeasuringOrg =>
      'Nombre de la organización que realiza las mediciones';

  @override
  String get decomMeasurers =>
      'Puesto, cualificación profesional y de protección radiológica de quienes miden y evalúan';

  @override
  String get decomSummary =>
      'Evaluación resumida de las condiciones radiológicas del puesto';

  @override
  String get decomAssessor =>
      'Cualificación profesional y de protección radiológica del evaluador, número de licencia de experto';

  @override
  String get decomNoSources =>
      'No hay fuentes radiactivas ni residuos en el puesto (3.7)';

  @override
  String get decomResidualMaterials =>
      'Concentración de actividad de los materiales que permanecen en el puesto (3.8)';

  @override
  String get wasteShortLived => 'de vida corta';

  @override
  String get wasteLongLived => 'de vida larga';

  @override
  String get planGpsFailed => 'No se pudo obtener la posición GPS.';

  @override
  String get planCoordDialogTitle => 'Coordenadas del punto de anclaje';

  @override
  String get planLatLabel => 'Latitud';

  @override
  String get planLonLabel => 'Longitud';

  @override
  String get planInvalidValue => 'Valor no válido.';

  @override
  String get planDistanceLabel => 'Distancia real A–B (m)';

  @override
  String get planCalibrationTitle => 'Calibrar plano';

  @override
  String get planCalibrationHint =>
      '1. Marca el punto A (donde tomas la posición GPS), 2. marca el punto B, 3. introduce la distancia real entre ambos en metros.';

  @override
  String get planPointA => 'Punto A';

  @override
  String get planPointB => 'Punto B';

  @override
  String get planGpsAtAButton => 'GPS en el punto A';

  @override
  String get planManualCoordButton => 'Introducir coordenadas';

  @override
  String get planDistanceButton => 'Distancia A–B';

  @override
  String get planSaveButton => 'Guardar calibración';

  @override
  String get surveyMapModeOnline => 'Mapa en línea';

  @override
  String get surveyMapModePlan => 'Plano sin conexión';

  @override
  String get planImageUnreadable => 'No se pudo leer el plano.';

  @override
  String get planSourceImage => 'Imagen subida';

  @override
  String get planSourceGenerated => 'Fondo generado';

  @override
  String get planBgWidthLabel => 'Anchura (m)';

  @override
  String get planBgHeightLabel => 'Altura (m)';

  @override
  String get planBgColorLabel => 'Color de fondo';

  @override
  String get planColorWhite => 'Blanco';

  @override
  String get planColorLightGrey => 'Gris claro';

  @override
  String get planColorCream => 'Crema';

  @override
  String get planColorLightBlue => 'Azul claro';

  @override
  String get planColorLightGreen => 'Verde claro';

  @override
  String get planCalibrationHintGenerated =>
      'Marca el punto A en el plano (donde tomas la posición GPS) y luego registra sus coordenadas GPS.';

  @override
  String get planLocalModeSwitch => 'Sin GPS (coordenadas locales)';

  @override
  String get planLocalModeHint =>
      'Sin GPS: las posiciones se guardan en metros (X/Y) dentro del plano. La escala procede de la distancia medida o de la hoja generada.';

  @override
  String get planAccuracyLabel => 'Precisión';

  @override
  String get planLocalCoordLabel => 'Coordenadas locales';

  @override
  String get mapPlaceSourceTooltip => 'Colocar fuente';

  @override
  String get mapPlaceSourceCancelTooltip => 'Cancelar colocación';

  @override
  String get mapPlaceSourceTitle => 'Elige una fuente';

  @override
  String get mapPlaceSourceHint => 'Toca el mapa donde está la fuente.';

  @override
  String get mapNoSources => 'No hay fuentes en la lista central.';

  @override
  String get mapSourceRelocate => 'Mover';

  @override
  String get mapSourceClearPosition => 'Borrar posición';

  @override
  String get mapSourceDialogClose => 'Cerrar';

  @override
  String get surveyFilterActive => 'Activas';

  @override
  String get surveyFilterOpen => 'Abiertas';

  @override
  String get surveyFilterClosed => 'Cerradas';

  @override
  String get surveyFilterArchived => 'Archivadas';

  @override
  String get surveyTimeAll => 'Cualquier fecha';

  @override
  String get surveyTimeLast7 => 'Últimos 7 días';

  @override
  String get surveyTimeLast30 => 'Últimos 30 días';

  @override
  String get surveyTimeThisYear => 'Este año';

  @override
  String get surveyTimeCustom => 'Periodo personalizado…';

  @override
  String get surveySortTimeNewest => 'Fecha: más recientes primero';

  @override
  String get surveySortTimeOldest => 'Fecha: más antiguos primero';

  @override
  String get surveySortNameAsc => 'Nombre: A–Z';

  @override
  String get surveySortNameDesc => 'Nombre: Z–A';

  @override
  String get surveyArchiveAction => 'Archivar';

  @override
  String get surveyArchiveConfirmTitle => '¿Archivar esta encuesta?';

  @override
  String get surveyArchiveConfirmMessage =>
      'Una encuesta archivada ya no aparece en la lista predeterminada. Sus datos no cambian y el archivado se puede deshacer en cualquier momento.';

  @override
  String get surveyUnarchiveAction => 'Sacar del archivo';

  @override
  String get measurementFilterAllKinds => 'Todos los tipos';

  @override
  String get measurementFilterSourceOnly => 'Solo posiciones de fuente';

  @override
  String get measurementSortValueHighest => 'Valor: mayor primero';

  @override
  String get measurementSortValueLowest => 'Valor: menor primero';

  @override
  String get measurementCountShown => 'Resultados';

  @override
  String get sourceOnMapListLabel => 'Fuente en el mapa';

  @override
  String get protoPlanHeading => 'Plano';

  @override
  String get protoPlanCaption =>
      'Plano con los puntos de medición (número) y las fuentes colocadas en el mapa (identificador)';

  @override
  String get protoSourcesOnMapHeading => 'Fuentes colocadas en el mapa';

  @override
  String get protoColPosition => 'Posición';

  @override
  String get measurementTypeChemical => 'Sustancia química';

  @override
  String get rrAddChemical => 'Añadir sustancia química';

  @override
  String get rrChemicalSpecies => 'Sustancia química';

  @override
  String get physicalStateLabel => 'Estado físico';

  @override
  String get physStateGas => 'Gas';

  @override
  String get physStateLiquid => 'Líquido';

  @override
  String get physStateSolid => 'Sólido';

  @override
  String get physStateAerosol => 'Aerosol';

  @override
  String get sampleAnalysisTitle => 'Análisis de muestra';

  @override
  String get sampleAnalysisAddButton => 'Añadir análisis';

  @override
  String get sampleAnalysisEmpty => 'Aún no hay análisis de esta muestra.';

  @override
  String get sampleAnalysisTooltip => 'Análisis';

  @override
  String get analysisMethodLabel => 'Método';

  @override
  String get analysisMethodOther => 'Otro';

  @override
  String get analysisInstrumentLabel => 'Instrumento';

  @override
  String get analysisPerformedAtLabel => 'Hora del análisis';

  @override
  String get analysisOperatorLabel => 'Operador';

  @override
  String get analysisResultLabel => 'Resultado / identificación';

  @override
  String get analysisNotesLabel => 'Notas';

  @override
  String get analysisAttachFile => 'Adjuntar archivo';

  @override
  String get analysisFileLabel => 'Archivo adjunto';

  @override
  String get analysisDeleteConfirm =>
      '¿Eliminar este análisis? El archivo adjunto también se eliminará.';

  @override
  String get rrUnitMode => 'Tipo';

  @override
  String get rrUnitRatio => 'Proporción';

  @override
  String get rrUnitMassPerBasis => 'Masa / base';

  @override
  String get rrUnitMass => 'Masa';

  @override
  String get rrUnitBasis => 'Base';

  @override
  String get measurementTypeBiological => 'Material biológico';

  @override
  String get rrAddBioAgent => 'Añadir material biológico';

  @override
  String get rrBioAgentName => 'Denominación';

  @override
  String get rrBioKindLabel => 'Tipo';

  @override
  String get rrBioQuantityLabel => 'Cantidad (texto libre)';

  @override
  String get bioKindBacterium => 'Bacteria';

  @override
  String get bioKindVirus => 'Virus';

  @override
  String get bioKindToxin => 'Toxina';

  @override
  String get bioKindFungus => 'Hongo';

  @override
  String get bioKindOther => 'Otro';

  @override
  String get pcrTargetLabel => 'Objetivo (gen, organismo)';

  @override
  String get pcrOutcomeLabel => 'Resultado PCR';

  @override
  String get pcrCtLabel => 'Valor Ct';

  @override
  String get pcrOutcomePositive => 'Positivo';

  @override
  String get pcrOutcomeNegative => 'Negativo';

  @override
  String get pcrOutcomeInvalid => 'No válido';

  @override
  String get protoBioHeading => 'Materiales biológicos';

  @override
  String get protoSampleAnalysesHeading => 'Análisis de muestras';

  @override
  String get victimDetailsTooltip =>
      'Datos y mapa corporal de la persona herida';

  @override
  String get victimDetailsTitle => 'Persona herida';

  @override
  String get victimSexLabel => 'Sexo';

  @override
  String get victimSexFemale => 'Mujer';

  @override
  String get victimSexMale => 'Hombre';

  @override
  String get victimSexUnknown => 'Desconocido';

  @override
  String get victimAgeLabel => 'Edad (años)';

  @override
  String get victimWeightLabel => 'Peso (kg, aprox.)';

  @override
  String get victimPhantomFront => 'Vista frontal';

  @override
  String get victimPhantomBack => 'Vista posterior';

  @override
  String get victimPhantomHint =>
      'Toca la figura para añadir una marca, toca una marca para editarla.';

  @override
  String get victimMarkerTitleNew => 'Nueva marca';

  @override
  String get victimMarkerTitleEdit => 'Editar marca';

  @override
  String get victimMarkerKindLabel => 'Tipo de marca';

  @override
  String get victimMarkerKindInjury => 'Lesión';

  @override
  String get victimMarkerKindContamination => 'Contaminación';

  @override
  String get victimMarkerIsotopeLabel => 'Isótopo';

  @override
  String get victimMarkerNoteLabel => 'Nota (p. ej. quemadura, fractura)';

  @override
  String get victimMarkerDelete => 'Eliminar marca';

  @override
  String get victimMarkersHeading => 'Marcas';

  @override
  String get victimNoMarkers => 'Todavía no hay marcas.';

  @override
  String get protoHandoverHeading => 'Datos para el traslado hospitalario';

  @override
  String get protoColContamination => 'Contaminación (isotopo)';

  @override
  String get protoColInjuryLocations => 'Ubicazione della lesione';

  @override
  String get victimMarkerChemicalLabel => 'Contaminante químico';

  @override
  String get victimMarkerBioLabel => 'Contaminante biológico';

  @override
  String get victimContaminantHeading => 'Contaminación (opcional)';

  @override
  String get victimHeightLabel => 'Altura (cm)';

  @override
  String get personPhysicalHeading => 'Datos físicos (personas heridas)';

  @override
  String get victimPersonDataHeading => 'Datos personales';

  @override
  String get victimPersonDataHint =>
      'El sexo, la edad, el peso y la altura se editan en la ficha de la persona.';

  @override
  String get personIdentifierLabel => 'Identificador';

  @override
  String get personAddressLabel => 'Dirección';

  @override
  String get lastUsedRoleLabel => 'Último';

  @override
  String get personPatientSheetsHeading => 'Fichas de pacientes';

  @override
  String get personPatientSheetsEmpty => 'Todavía no hay fichas de pacientes.';

  @override
  String get protoIdentityHeading => 'Identificadores de las personas';

  @override
  String get protoPhantomHeading => 'Mapa corporal';

  @override
  String get btnSectionTitle => 'Botones Bluetooth';

  @override
  String get btnEnabledLabel => 'Control con botones Bluetooth';

  @override
  String get btnEnabledHelp =>
      'Un mando Bluetooth con botones multimedia (reproducir, siguiente, anterior) y un mando de teclado o para pasar páginas envían comandos a la app. Solo funcionan mientras la app está en primer plano. En iPhone no se pueden usar los botones de volumen.';

  @override
  String get btnKeyboardSectionTitle => 'Mando de teclado / para pasar páginas';

  @override
  String get btnKeyboardHelp =>
      'Añade una tecla pulsándola en el mando. Cada tecla registrada ejecuta un comando. Reproducir, siguiente y anterior se configuran en los botones de arriba.';

  @override
  String get btnKeyboardAdd => 'Añadir tecla';

  @override
  String get btnKeyboardLearnTitle => 'Pulsa una tecla del mando';

  @override
  String get btnKeyboardLearnBody =>
      'Esperando a que se pulse una tecla. Pulsa Cancelar para detener.';

  @override
  String get btnKeyboardEmpty => 'Aún no se ha añadido ninguna tecla.';

  @override
  String get pointSavedMessage => 'Medición guardada';

  @override
  String get cameraUnavailableError =>
      'La cámara no está disponible. Comprueba el permiso de cámara.';

  @override
  String get saveValidationError => 'Faltan campos o hay datos no válidos.';

  @override
  String get keepScreenOnLabel => 'Pantalla siempre encendida';

  @override
  String get keepScreenOnHelp =>
      'Mientras la app está abierta, la pantalla no se apaga. Consume más batería.';

  @override
  String get btnKeyVolumeUp => 'Volumen arriba';

  @override
  String get btnKeyVolumeDown => 'Volumen abajo';

  @override
  String get btnKeyPlay => 'Reproducir / pausa';

  @override
  String get btnKeyNext => 'Botón siguiente';

  @override
  String get btnKeyPrevious => 'Botón anterior';

  @override
  String get btnCommandNothing => 'Ninguna';

  @override
  String get btnCommandNewPoint => 'Nuevo punto de medición';

  @override
  String get btnCommandTakePhoto => 'Hacer foto';

  @override
  String get btnCommandModbus => 'Consultar valor Modbus';

  @override
  String get btnCommandSavePoint => 'Guardar punto de medición';

  @override
  String get btnCommandSaveAndNew => 'Guardar y nuevo punto';

  @override
  String get btnCommandDiscard => 'Cancelar (sin guardar)';

  @override
  String get btnCommandNextType => 'Siguiente tipo de medición';

  @override
  String get btnCommandPrevType => 'Tipo de medición anterior';

  @override
  String get btnCommandAveraging => 'Iniciar / terminar promedio Modbus';

  @override
  String get btnCommandSourcePosition => 'Posición de la fuente sí/no';

  @override
  String get btnCommandToggleAutoLog => 'Iniciar / detener registro automático';

  @override
  String get discardConfirmHint => 'Pulsa de nuevo en 3 segundos para cancelar';

  @override
  String get modbusChannelQuantityLabel => 'Magnitud';

  @override
  String get modbusAverageRadiationOnly =>
      'El promediado solo está disponible para los tipos de medida de radiación (tasa de dosis, contaminación superficial, tasa de cuentas).';

  @override
  String get autoLogSourcesTitle => 'Canales a registrar';

  @override
  String get autoLogSourcesHelper =>
      'Seleccione qué valores de los instrumentos registrar. Se pueden registrar varios instrumentos a la vez, por ejemplo los CPS de uno y la concentración de gas de otro.';

  @override
  String get autoLogSelectChannel => 'Seleccione al menos un canal.';

  @override
  String get mapColorScaleTitle => 'Magnitud coloreada';

  @override
  String get mapScaleRangeSettings => 'Intervalo de la escala de colores';

  @override
  String get mapScaleAutomatic => 'Automático';

  @override
  String get mapScaleManual => 'Manual';

  @override
  String get mapScaleMinimum => 'Límite inferior';

  @override
  String get mapScaleMaximum => 'Límite superior';

  @override
  String get mapScaleInvalidNumber => 'Introduzca un número válido.';

  @override
  String get mapScaleInvalidRange =>
      'El límite superior debe ser mayor que el inferior.';

  @override
  String get mapScaleHideOutside => 'Ocultar puntos fuera del intervalo';

  @override
  String get mapScaleOutsideHint =>
      'De lo contrario, los puntos fuera del intervalo son grises. Siempre se excluyen de la interpolación.';

  @override
  String get mapScaleOutsideLegend => 'Fuera del intervalo';

  @override
  String get mapInterpolationTitle => 'Capa de interpolación';

  @override
  String get mapInterpolationSubtitle =>
      'Superficie estimada entre los puntos (IDW). No es una medida, solo una estimación.';

  @override
  String get mapInterpolationLegend => 'Estimado (IDW)';

  @override
  String get mapNoScalableValues =>
      'No hay mediciones numéricas coloreables en este estudio.';

  @override
  String get mapToolsTooltip => 'Dibujo y medición';

  @override
  String get mapLayersTooltip => 'Capas';

  @override
  String get mapMeasureStopTooltip => 'Terminar la medición de distancia';

  @override
  String get mapVisibilityTitle => 'Visualización';

  @override
  String get mapPointsLayerTitle => 'Puntos de medición';

  @override
  String get mapAreasLayerTitle => 'Áreas';

  @override
  String get mapSourcesLayerTitle => 'Posiciones de las fuentes';

  @override
  String get mapDistancesLayerTitle => 'Distancias';

  @override
  String get mapToggleAllLabel => 'Activar/desactivar todos';

  @override
  String get mapScaleGroupTypes => 'Tipos de medición';

  @override
  String get mapLineDeleteConfirm => '¿Eliminar esta línea de medición?';

  @override
  String get mapLineDeleteTooltip => 'Eliminar línea de medición';

  @override
  String get mapNoDistanceLines => 'No hay líneas de medición guardadas.';

  @override
  String get personListFieldsTitle => 'Datos mostrados';

  @override
  String get personListFieldExpiry => 'Fechas de caducidad';

  @override
  String get personListFieldContact => 'Teléfono y correo';

  @override
  String get personListFieldAnnualDose => 'Dosis anual';

  @override
  String get personListFieldDoseBreakdown => 'Dosis por fuente';

  @override
  String get personListFieldLimit => 'Uso del límite de dosis';

  @override
  String get personListFieldLastStatus => 'Último estado';

  @override
  String get personFilterAll => 'Todos';

  @override
  String get personFilterExpired => 'Solo caducados';

  @override
  String get modbusToolTitle => 'Asistente Modbus';

  @override
  String get modbusToolEmpty =>
      'Aún no hay registros. Añade uno con el botón «Nuevo registro».';

  @override
  String get modbusToolAddRegister => 'Nuevo registro';

  @override
  String get modbusToolEditRegister => 'Editar registro';

  @override
  String get modbusToolReadAll => 'Leer todo';

  @override
  String get modbusToolRead => 'Leer';

  @override
  String get modbusToolWrite => 'Escribir';

  @override
  String get modbusToolSend => 'Enviar';

  @override
  String get modbusToolNameLabel => 'Nombre';

  @override
  String get modbusToolKindLabel => 'Tipo';

  @override
  String get modbusToolAddressLabel => 'Dirección';

  @override
  String get modbusToolAddressHint =>
      'Dirección de protocolo desde 0, también en hexadecimal (0x10)';

  @override
  String get modbusToolDataTypeLabel => 'Tipo de dato';

  @override
  String get modbusToolByteOrderLabel => 'Orden de bytes';

  @override
  String get modbusToolScaleLabel => 'Factor';

  @override
  String get modbusToolScaleHint => 'Valor mostrado = valor bruto × factor';

  @override
  String get modbusToolNoteHint => 'p. ej. 0 = 2400, 1 = 4800, 2 = 9600';

  @override
  String get modbusToolInvalidAddress => 'Número entero entre 0 y 65535';

  @override
  String get modbusToolInvalidValue => 'Valor no válido o fuera de rango';

  @override
  String get modbusToolValueLabel => 'Nuevo valor';

  @override
  String get modbusToolWriteWarning =>
      'El comando se envía al instrumento de inmediato. Al cambiar los parámetros de comunicación (velocidad, paridad, ID Modbus) la conexión puede interrumpirse.';

  @override
  String modbusToolWriteOk(String name) {
    return 'Escrito: $name';
  }

  @override
  String modbusToolWriteError(String code) {
    return 'Error Modbus al escribir: $code';
  }

  @override
  String get modbusToolNotRead => 'Aún no leído';

  @override
  String get modbusToolOn => 'ON';

  @override
  String get modbusToolOff => 'OFF';

  @override
  String get modbusToolExport => 'Guardar en archivo';

  @override
  String get modbusToolImport => 'Cargar desde archivo';

  @override
  String get modbusToolCopyFrom => 'Copiar de otro instrumento';

  @override
  String get modbusToolImportModeTitle =>
      '¿Qué hacer con los registros existentes?';

  @override
  String get modbusToolImportAppend => 'Añadir a los existentes';

  @override
  String get modbusToolImportReplace => 'Reemplazar los existentes';

  @override
  String modbusToolImported(int count) {
    return '$count registros añadidos';
  }

  @override
  String get modbusToolImportInvalid =>
      'El archivo no contiene registros Modbus.';

  @override
  String get modbusToolNoOtherSource =>
      'Ningún otro instrumento tiene registros guardados.';

  @override
  String get modbusToolPollTitle => 'Consulta periódica';

  @override
  String get modbusToolPollInterval => 'Intervalo (s)';

  @override
  String get modbusToolPollStart => 'Iniciar';

  @override
  String get modbusToolPollStop => 'Detener';

  @override
  String modbusToolPollSamples(int count) {
    return '$count consultas';
  }

  @override
  String get modbusToolPollSave => 'Guardar consultas';

  @override
  String get modbusToolPollSelectHint =>
      'Marca las filas que quieres consultar.';

  @override
  String get modbusToolTimeColumn => 'Hora';

  @override
  String get pingButton => 'Ping';

  @override
  String pingOkResult(int ms) {
    return 'Accesible ($ms ms)';
  }

  @override
  String pingFailedResult(String error) {
    return 'No accesible: $error';
  }

  @override
  String get pingTimeoutResult => 'Sin respuesta (tiempo agotado)';

  @override
  String get scanUnitIdsButton => 'Buscar';

  @override
  String get scanDialogTitle => 'Búsqueda de Unit ID';

  @override
  String get scanFromLabel => 'Primer ID';

  @override
  String get scanToLabel => 'Último ID';

  @override
  String get scanRangeHint => 'Rango válido: 1–247';

  @override
  String get scanRangeInvalid =>
      'Introduce un número entre 1 y 247; el primero no puede ser mayor que el último.';

  @override
  String get scanStartButton => 'Iniciar';

  @override
  String get scanStopButton => 'Detener';

  @override
  String get scanRestartButton => 'Nueva búsqueda';

  @override
  String scanProgress(int done, int total) {
    return '$done / $total comprobados';
  }

  @override
  String scanFoundItem(int id) {
    return 'Unit ID $id – ha respondido';
  }

  @override
  String get scanNoneFound =>
      'Ningún ID ha respondido. Comprueba la dirección IP, el puerto y la dirección del canal de medida.';

  @override
  String get scanMultipleHint =>
      'Han respondido varios ID. En conexiones TCP directas el equipo suele responder a cualquier ID; comprueba el valor correcto en su documentación.';

  @override
  String get scanCancelled => 'Detenido.';

  @override
  String scanProbeChannel(int address) {
    return 'La búsqueda consulta la dirección del canal de medida (registro holding $address).';
  }

  @override
  String get scanProbeDefault =>
      'No hay canal de medida definido, así que la búsqueda consulta el registro holding 0 y la coil 0. Si el instrumento no responde, define un canal de medida y repite la búsqueda.';

  @override
  String get autoLogPositionTitle => 'Posición por instrumento';

  @override
  String get autoLogPositionHelper =>
      'Los puntos de cada instrumento usan esta posición.';

  @override
  String get autoLogPositionSourceLabel => 'Origen de la posición';

  @override
  String get autoLogPositionPhone => 'GPS del teléfono';

  @override
  String get autoLogPositionFixed => 'Coordenada fija';

  @override
  String get autoLogPositionModbus => 'GPS del instrumento (Modbus)';

  @override
  String get autoLogPositionFixedNotSet => 'Sin coordenadas';

  @override
  String get autoLogPositionPickMap => 'En el mapa';

  @override
  String get autoLogPositionType => 'Escribir';

  @override
  String get autoLogCoordinatesTitle => 'Introducir coordenadas';

  @override
  String get autoLogLatLabel => 'Latitud (°)';

  @override
  String get autoLogLonLabel => 'Longitud (°)';

  @override
  String get autoLogCoordinatesInvalid =>
      'La latitud debe estar entre −90 y 90, y la longitud entre −180 y 180.';

  @override
  String autoLogPositionModbusError(String name) {
    return '$name: el GPS Modbus no está activado.';
  }

  @override
  String autoLogPositionFixedError(String name) {
    return '$name: no hay coordenada fija.';
  }

  @override
  String get autoLogDistanceNeedsMoving =>
      'El modo distancia necesita al menos un instrumento con GPS del teléfono o Modbus.';

  @override
  String autoLogNoPosition(String name) {
    return 'Sin posición para $name. El punto se omite.';
  }

  @override
  String get autoLogDoseSourceLabel =>
      'Fuente de dosis guardada en las personas';

  @override
  String get autoLogDoseSourceHelper =>
      'Solo la dosis de este instrumento se guarda en las personas. Las demás solo se muestran durante la medición.';

  @override
  String autoLogDoseSourceLine(String channel, String dose) {
    return 'Dosis acumulada ($channel): $dose';
  }

  @override
  String get autoLogDoseSavedMark =>
      ' · se guarda para las personas al detener';

  @override
  String get mapTimeFilterTooltip => 'Filtro de tiempo';

  @override
  String get mapTimeFilterStart => 'Inicio';

  @override
  String get mapTimeFilterEnd => 'Fin';

  @override
  String get mapTimeFilterPlay => 'Reproducir';

  @override
  String get mapTimeFilterPause => 'Pausa';

  @override
  String get mapTimeFilterReset => 'Intervalo completo';

  @override
  String mapTimeFilterCount(int count) {
    return '$count puntos en el periodo seleccionado';
  }

  @override
  String get mapTimeFilterNoSpan => 'Todos los puntos son del mismo momento.';

  @override
  String get mapTimeFilterStepBack => 'Un instante atrás';

  @override
  String get mapTimeFilterStepForward => 'Un instante adelante';

  @override
  String get mapTimeFilterSingleMoment => 'Solo el instante actual';

  @override
  String get timelapseMenuTooltip => 'Exportar periodo (GIF / PNG)';

  @override
  String get timelapseDialogTitle => 'Exportar periodo';

  @override
  String get timelapseFormatLabel => 'Formato';

  @override
  String get timelapseResolutionLabel => 'Resolución (ancho)';

  @override
  String get timelapseFormatGif => 'GIF';

  @override
  String get timelapseFormatZip => 'PNG (ZIP)';

  @override
  String get timelapseModeLabel => 'Fotogramas';

  @override
  String get timelapseModeMoment => 'Por instante de medición';

  @override
  String get timelapseModeStep => 'Paso de tiempo fijo';

  @override
  String get timelapseStepLabel => 'Paso (segundos de medición)';

  @override
  String get timelapseDelayLabel => 'Retardo por imagen (ms)';

  @override
  String timelapseFrameCount(int count) {
    return '$count fotogramas';
  }

  @override
  String timelapseTooMany(int max) {
    return 'Como máximo $max fotogramas. Aumenta el paso o reduce el periodo.';
  }

  @override
  String get timelapseStart => 'Exportar';

  @override
  String get timelapseNoPoints => 'No hay puntos de medición para exportar.';

  @override
  String get timelapseNoFrames => 'No se generaron fotogramas.';

  @override
  String timelapseProgress(int done, int total) {
    return 'Fotograma $done / $total';
  }

  @override
  String get timelapseEncoding => 'Codificando…';

  @override
  String get timelapseExporting => 'Exportación en curso';

  @override
  String timelapseFailed(String error) {
    return 'La exportación falló: $error';
  }

  @override
  String get timelapseCancelled => 'Exportación cancelada.';

  @override
  String get warningLevelLabel => 'Nivel de aviso';

  @override
  String get alarmLevelLabel => 'Nivel de alarma';

  @override
  String warningAboveAlarmError(String type) {
    return '$type: el nivel de aviso debe ser inferior al nivel de alarma.';
  }

  @override
  String get autoLogAlarmExceeded => 'Nivel de alarma superado';

  @override
  String get autoLogWarningExceeded => 'Nivel de aviso superado';

  @override
  String get autoLogStatusMeasuring => 'Midiendo';

  @override
  String get autoLogStatusStopped => 'Medición detenida';

  @override
  String get autoLogChartNow => 'ahora';

  @override
  String get extDisplayTitle => 'Pantallas externas';

  @override
  String get extDisplayEnable => 'Mostrar la medición en pantallas';

  @override
  String get extDisplayEnableHint =>
      'El valor actual del canal mostrado en la medición automática se envía a las pantallas de la lista.';

  @override
  String get extDisplayLayoutTitle => 'Imagen en la pantalla';

  @override
  String get extDisplayLayoutValueBars => 'Valor y barras';

  @override
  String get extDisplayLayoutValueBarsHint =>
      'Arriba el valor, debajo las últimas 16 mediciones en barras.';

  @override
  String get extDisplayLayoutBigValue => 'Valor grande';

  @override
  String get extDisplayLayoutBigValueHint =>
      'Solo el valor, con cifras de doble altura.';

  @override
  String get extDisplayLayoutScroll => 'Texto desplazable';

  @override
  String get extDisplayLayoutScrollHint =>
      'El valor y su unidad recorren la pantalla.';

  @override
  String get extDisplayColorLabel => 'Color normal';

  @override
  String get extDisplayColorHint =>
      'Amarillo en el nivel de aviso, rojo en el nivel de alarma.';

  @override
  String get extDisplayAlarmTitle => 'Por encima del nivel de alarma';

  @override
  String get extDisplayAlarmBlink => 'Hacer parpadear el valor';

  @override
  String get extDisplayAlarmBeep => 'Hacer sonar el zumbador';

  @override
  String get extDisplayAlarmBeepHint =>
      'El zumbador de la pantalla LED pita brevemente, una pantalla de teléfono vibra. Suena cuando el valor supera el nivel de alarma.';

  @override
  String get extDisplayListTitle => 'Pantallas';

  @override
  String get extDisplayPortBusy =>
      'El puerto 6328 está ocupado y no llegan las respuestas de las pantallas. Seguramente Timer Sidekick o Match Sidekick está abierto en este teléfono: ciérralo o, en Timer Sidekick, pon Ajustes > En segundo plano en Automático o Siempre se detiene, y vuelve a abrir esta página.';

  @override
  String get extDisplaySearch => 'Buscar';

  @override
  String get extDisplayAddIp => 'Introducir IP';

  @override
  String get extDisplayIpLabel => 'Dirección IP';

  @override
  String get extDisplayIpInvalid => 'Dirección IP no válida.';

  @override
  String get extDisplayEmpty =>
      'Aún no hay pantallas. Enciende la pantalla en la misma wifi y pulsa Buscar.';

  @override
  String get extDisplayKindPhone => 'teléfono';

  @override
  String get extDisplayKindLed => 'pantalla LED';

  @override
  String get extDisplayStatusOnline => 'disponible';

  @override
  String get extDisplayStatusOffline => 'no disponible';

  @override
  String get extDisplayStatusLocked => 'protegida con contraseña';

  @override
  String get extDisplayHasPassword => 'desbloqueada';

  @override
  String get extDisplayTest => 'Imagen de prueba';

  @override
  String get extDisplayUnlock => 'Desbloquear con contraseña';

  @override
  String get extDisplayUnlockButton => 'Desbloquear';

  @override
  String get extDisplayUnlockHint =>
      'La contraseña de la pantalla que pusiste en Timer Sidekick o Match Sidekick.';

  @override
  String get extDisplayPasswordLabel => 'Contraseña';

  @override
  String get extDisplayUnlocking => 'Desbloqueando…';

  @override
  String get extDisplayUnlocked => 'Pantalla desbloqueada.';

  @override
  String get extDisplayWrongPassword => 'Contraseña incorrecta.';

  @override
  String get extDisplayNoId =>
      'No se puede leer el identificador de la pantalla. Hace falta el firmware 1.1.18 o posterior, y la pantalla debe estar disponible.';

  @override
  String extDisplayPasswordTooShort(int min) {
    return 'La contraseña tiene al menos $min caracteres.';
  }

  @override
  String get extDisplayNoAnswer =>
      'La pantalla no respondió. La contraseña queda guardada y funcionará cuando la pantalla esté disponible.';

  @override
  String get extDisplayForgetKey => 'Olvidar contraseña';

  @override
  String get extDisplayRemove => 'Eliminar';

  @override
  String get extDisplayFirmwareHint =>
      'Las pantallas LED muestran la medición y el aviso con el firmware 1.1.20 o posterior (en el menú ⋮ de la pantalla: Actualizar firmware). Si la pantalla está configurada sin contraseña con la clave común de Timer Sidekick/Match Sidekick, RadRecon no puede controlarla: ponle una contraseña allí y desbloquéala aquí con la misma.';

  @override
  String get phoneDisplayTitle => 'Teléfono como pantalla';

  @override
  String get phoneDisplayPassword => 'Contraseña de la pantalla';

  @override
  String get phoneDisplayPasswordHint =>
      'Con contraseña, solo puede enviar aquí un RadRecon que la conozca. Introduce la misma contraseña en el teléfono que controla al desbloquear.';

  @override
  String get phoneDisplayPasswordRemove => 'Quitar contraseña';

  @override
  String get phoneDisplayPasswordSet => 'Contraseña establecida.';

  @override
  String get phoneDisplayPasswordRemoved => 'Contraseña quitada.';

  @override
  String get phoneDisplayPortBusy =>
      'El puerto 6327 está ocupado: otra app (Timer Sidekick o Match Sidekick) está en modo pantalla en este teléfono. Sal de ese modo o cierra la app.';

  @override
  String phoneDisplayConnected(String ip) {
    return 'Controlada por $ip';
  }

  @override
  String get phoneDisplayWaiting =>
      'Esperando un controlador… En el otro teléfono: Pantallas externas → Buscar.';

  @override
  String get phoneDisplayOwnIp => 'Dirección propia';

  @override
  String get phoneDisplayHint =>
      'Toca para ocultar el texto. La pantalla no se apaga mientras esta página esté abierta.';

  @override
  String get signTitle => 'Pantalla de aviso';

  @override
  String get signIconLabel => 'Señal';

  @override
  String get signIconNone => 'Ninguna';

  @override
  String get signIconRadiation => 'Peligro de radiación';

  @override
  String get signIconBiohazard => 'Riesgo biológico';

  @override
  String get signIconChemical => 'Producto químico';

  @override
  String get signIconToxic => 'Sustancia tóxica';

  @override
  String get signIconWarning => 'Advertencia general';

  @override
  String get signIconNoEntry => 'Prohibido el paso';

  @override
  String get signIconInfo => 'Información';

  @override
  String get signTextLabel => 'Texto';

  @override
  String get signTextHint => 'Un mensaje para las personas en el lugar';

  @override
  String get signPreset1 => 'Peligro de radiación – prohibido el paso';

  @override
  String get signPreset2 => 'Zona restringida';

  @override
  String get signPreset3 => 'Solo con equipo de protección';

  @override
  String get signPreset4 => 'Punto de reunión';

  @override
  String get signPreset5 => 'Medición en curso, espere';

  @override
  String get signModeLabel => 'Qué mostrar';

  @override
  String get signModeIcon => 'Solo la señal';

  @override
  String get signModeText => 'Solo el texto';

  @override
  String get signModeAlternate => 'Alternando';

  @override
  String get signColorLabel => 'Color del texto';

  @override
  String get signBlink => 'Hacer parpadear la señal';

  @override
  String get signDisplaysLabel => 'Pantallas';

  @override
  String get signNoDisplays =>
      'Aún no hay pantallas. Búscalas en la página Pantallas externas.';

  @override
  String get signManageDisplays => 'Gestionar pantallas';

  @override
  String get signShow => 'Mostrar';

  @override
  String get signStop => 'Quitar';

  @override
  String signShown(int count) {
    return 'El aviso está en $count pantalla(s).';
  }

  @override
  String get signStopped => 'Aviso quitado.';

  @override
  String get signNoTarget => 'Selecciona al menos una pantalla.';

  @override
  String signActiveHint(int count) {
    return 'Visible en $count pantalla(s). En ellas la medición se detiene hasta que lo quites.';
  }

  @override
  String get signFirmwareHint =>
      'Las pantallas LED necesitan el firmware 1.1.20 o posterior. La pantalla LED escribe los acentos de la mayoría de los idiomas europeos; las letras que faltan se sustituyen.';

  @override
  String get firmwareMenu => 'Actualizar firmware';

  @override
  String get firmwareTitle => 'Firmware de la pantalla';

  @override
  String get firmwareRecheck => 'Comprobar de nuevo';

  @override
  String firmwareInstalled(String version) {
    return 'Versión instalada: $version';
  }

  @override
  String get firmwareUnknown => 'No se puede leer la versión de la pantalla.';

  @override
  String firmwareAvailable(String version) {
    return 'Versión disponible: $version';
  }

  @override
  String get firmwareLatestUnknown =>
      'No se puede descargar la versión disponible.';

  @override
  String get firmwareUpToDate => 'La pantalla está actualizada.';

  @override
  String get firmwareBusyNow =>
      'Hay un cronómetro o una prueba en marcha en la pantalla. Detenlo antes de actualizar.';

  @override
  String get firmwareStart => 'Iniciar actualización';

  @override
  String get firmwareDownloading => 'Descargando…';

  @override
  String get firmwareUploading => 'Enviando a la pantalla…';

  @override
  String get firmwareRestarting => 'La pantalla se reinicia…';

  @override
  String firmwareDone(String version) {
    return 'Actualizada a $version.';
  }

  @override
  String firmwareFailed(String message) {
    return 'La actualización falló: $message';
  }

  @override
  String get firmwareHint =>
      'La pantalla solo acepta firmware Sidekick firmado. No apagues la pantalla durante la actualización y quédate en esta página.';

  @override
  String get displayNameLabel => 'Nombre (por ejemplo Entrada)';

  @override
  String displayFirmwareVersion(String version) {
    return 'firmware $version';
  }

  @override
  String displayBattery(int percent, String volts) {
    return 'Batería: ~$percent % ($volts V)';
  }

  @override
  String get displayBatteryLow =>
      'La batería está por debajo del límite, cárgala.';

  @override
  String get displayLockedHint =>
      'La pantalla está protegida con contraseña y RadRecon aún no la conoce. Desbloquéala con su contraseña.';

  @override
  String get displaySectionPicture => 'Imagen';

  @override
  String get displayPowerLabel => 'Imagen encendida';

  @override
  String get displayPowerHint =>
      'Apagada, la pantalla queda oscura pero sigue en la red y se puede volver a encender en cualquier momento.';

  @override
  String displayBrightness(int percent) {
    return 'Brillo: $percent %';
  }

  @override
  String get displayOrientationLabel => 'Rotación';

  @override
  String get displayOrientationUp => 'Arriba';

  @override
  String get displayOrientationRight => 'Derecha';

  @override
  String get displayOrientationDown => 'Al revés';

  @override
  String get displayOrientationLeft => 'Izquierda';

  @override
  String get displaySettingsSavedHint =>
      'La pantalla recuerda el brillo y la rotación y arranca con ellos tras reiniciarse.';

  @override
  String get displayBuzzerTest => 'Probar zumbador';

  @override
  String get displaySectionAccess => 'Acceso';

  @override
  String get displayKeyForgotten => 'Contraseña olvidada.';

  @override
  String get displayOffShort => 'apagada';

  @override
  String get signSpeed => 'Velocidad de desplazamiento';

  @override
  String get signTextSize => 'Tamaño de letra';

  @override
  String get signTextSizeSmall => 'pequeña';

  @override
  String get signTextSizeTall => 'alta';

  @override
  String get signTextSizeLarge => 'grande';

  @override
  String get autoLogEventsTitle => 'Eventos';

  @override
  String get autoLogEventsClear => 'Borrar eventos';

  @override
  String autoLogEventsShowAll(int count) {
    return 'Los $count eventos';
  }

  @override
  String get autoLogEventsShowLess => 'Menos';

  @override
  String autoLogEventStart(int count) {
    return 'Medición iniciada, $count canales';
  }

  @override
  String autoLogEventStop(int count) {
    return 'Medición detenida, $count puntos registrados';
  }

  @override
  String autoLogEventAlarm(String channel, String value) {
    return 'Nivel de alarma superado: $channel, $value';
  }

  @override
  String autoLogEventWarning(String channel, String value) {
    return 'Nivel de aviso superado: $channel, $value';
  }

  @override
  String autoLogEventNormal(String channel, String value) {
    return 'De vuelta a normal: $channel, $value';
  }

  @override
  String autoLogEventReadError(String instrument, String message) {
    return 'Error de lectura: $instrument: $message';
  }

  @override
  String autoLogEventRecovered(String instrument, int count) {
    return 'Conexión restablecida: $instrument (tras $count lecturas fallidas)';
  }

  @override
  String get autoLogEventWifiBound =>
      'La wifi no tiene internet: el tráfico del instrumento sigue por la wifi, no por los datos móviles.';

  @override
  String get autoLogFullScreen => 'Instrumento a pantalla completa';

  @override
  String get autoLogFullScreenExit => 'Salir de pantalla completa';

  @override
  String get navDocuments => 'Docs';

  @override
  String get navWarningSign => 'Mostrar';

  @override
  String get navExtDisplays => 'Pantallas';

  @override
  String get navPhoneDisplay => 'Pantalla teléfono';

  @override
  String get phoneDisplayNormalStyle => 'Vista de teléfono';

  @override
  String get phoneDisplayLedStyle => 'Vista LED';

  @override
  String get signPresetAdd => 'Añadir';

  @override
  String get signPresetEditTitle => 'Texto frecuente';

  @override
  String get signPresetEditHint =>
      'Toca para usarlo, × lo borra, mantén pulsado para editarlo.';

  @override
  String signPresetDeleted(String text) {
    return 'Borrado: $text';
  }

  @override
  String get signPresetUndo => 'Deshacer';

  @override
  String get autoLogEventsCopy => 'Copiar al portapapeles';

  @override
  String get autoLogEventsCopied => 'Eventos copiados al portapapeles.';

  @override
  String get autoLogEventsShare => 'Enviar (correo, mensaje, archivo)';

  @override
  String get autoLogEventsFileTitle =>
      'RadRecon – eventos del registro automático';

  @override
  String get navFullScreen => 'Instrumento';

  @override
  String get navSaveAndNew => 'Guardar + nuevo';

  @override
  String get navAutoLog => 'Registro auto';

  @override
  String get navProtocol => 'Informe';

  @override
  String get navSearching => 'Buscando…';

  @override
  String get navAddIp => 'Dirección IP';

  @override
  String get navNewCompany => 'Nueva empresa';

  @override
  String get navCompanyFromFile => 'Desde archivo';

  @override
  String get extDisplayLayoutValueUnit => 'Valor y unidad';

  @override
  String get extDisplayLayoutValueUnitHint =>
      'El valor en grande y debajo la unidad (p. ej. nSv/h).';

  @override
  String autoLogEventFirstValue(String value) {
    return 'Primer valor recibido: $value';
  }

  @override
  String get autoLogAvgSwitch => 'Guardado promediado';

  @override
  String get autoLogAvgSwitchHint =>
      'Guarda el promedio con su incertidumbre en lugar de cada lectura. Quédate quieto mientras promedia.';

  @override
  String get autoLogAvgFixed => 'Tiempo fijo';

  @override
  String get autoLogAvgPrecision => 'Precisión objetivo';

  @override
  String get autoLogAvgSecondsLabel => 'Tiempo de promedio (segundos)';

  @override
  String get autoLogAvgTargetLabel => 'Incertidumbre objetivo (k=2), %';

  @override
  String get autoLogAvgMaxLabel => 'Como máximo (segundos)';

  @override
  String autoLogAvgInvalid(int seconds) {
    return 'El tiempo de promedio debe ser de al menos $seconds segundos (5 s y el doble del intervalo), la incertidumbre objetivo entre 0,5 y 100 %.';
  }

  @override
  String get autoLogAvgStayStill => 'Promediando: ¡no muevas el instrumento!';

  @override
  String autoLogAvgProgress(int elapsed, int total, int count) {
    return 'Promedio: $elapsed / $total s · $count lecturas';
  }

  @override
  String autoLogAvgUncertainty(String percent) {
    return 'Incertidumbre ahora: ±$percent % (k=2)';
  }

  @override
  String get autoLogAvgUncertaintyPending =>
      'Incertidumbre: aún faltan lecturas';

  @override
  String autoLogAvgStartFixed(int seconds) {
    return 'Guardado promediado: un punto promedio cada $seconds segundos';
  }

  @override
  String autoLogAvgStartTarget(String percent, int seconds) {
    return 'Guardado promediado: hasta ±$percent % (k=2), como máximo $seconds s';
  }

  @override
  String autoLogAvgSaved(String channel, String value, int count, int seconds) {
    return 'Promedio guardado ($channel): $value (1σ, n=$count, $seconds s)';
  }

  @override
  String autoLogAvgTargetMissed(int seconds) {
    return 'No se alcanzó la precisión objetivo en $seconds s; el promedio se guardó igualmente.';
  }

  @override
  String autoLogAvgMoved(String instrument, int meters) {
    return 'Movimiento durante el promedio: $instrument, unos $meters m';
  }

  @override
  String autoLogAvgMovedNote(int meters) {
    return 'Movimiento de unos $meters m durante el promedio';
  }

  @override
  String get simShot => 'Tiempo de posesión';

  @override
  String get simGame => 'Tiempo de juego';

  @override
  String get simScore => 'Marcador';

  @override
  String get simExclusions => 'Expulsiones';

  @override
  String get simTimeout => 'Tiempo muerto';

  @override
  String get simLap => 'Tiempo por vuelta';

  @override
  String get simTotal => 'Tiempo total';

  @override
  String get simLaps => 'Vueltas';

  @override
  String get simTimeOfDay => 'Hora';

  @override
  String get bgSectionTitle => 'En segundo plano';

  @override
  String get bgAutomatic => 'Automático (predeterminado)';

  @override
  String get bgAutomaticHint =>
      'Un registro automático en curso sigue recogiendo datos y actualizando las pantallas en segundo plano. Sin registro, el puerto de las pantallas se libera para que Timer Sidekick o Match Sidekick en el mismo teléfono puedan alcanzarlas.';

  @override
  String get bgAlwaysStop => 'Siempre se detiene';

  @override
  String get bgAlwaysStopHint =>
      'El registro automático se detiene cuando la app pasa a segundo plano o se bloquea la pantalla, y el puerto de las pantallas se libera.';

  @override
  String get bgAlwaysRun => 'Sigue siempre';

  @override
  String get bgAlwaysRunHint =>
      'El puerto de las pantallas no se libera en segundo plano. Timer Sidekick y Match Sidekick en el mismo teléfono no podrán alcanzar las pantallas.';

  @override
  String get bgPhoneNote =>
      'El teléfono puede suspender una app en segundo plano al cabo de un rato, sobre todo un iPhone. Para un registro largo, mantén la app en primer plano.';

  @override
  String get signPreview => 'Vista previa';

  @override
  String get signPreviewTooltip =>
      'Ver el cartel a pantalla completa en este teléfono antes de enviarlo';

  @override
  String get signPreviewHint =>
      'Así se verá en las pantallas. Toca para cerrar.';

  @override
  String get displaysPurpose =>
      'Muestra avisos para las personas en el lugar en pantallas LED o teléfonos en modo pantalla de la misma red LAN o Wi-Fi; durante el registro automático muestran el valor medido.';

  @override
  String get ocrProfiles => 'Perfiles de cámara';

  @override
  String get ocrProfile => 'Perfil';

  @override
  String get ocrProfileTitle => 'Perfil de cámara';

  @override
  String get ocrProfilesEmpty =>
      'Aún no hay perfiles de cámara. Añada uno para la pantalla de un instrumento y la aplicación leerá el valor de la imagen.';

  @override
  String get ocrNewProfile => 'Nuevo perfil';

  @override
  String get ocrGeneric => 'Cámara (genérica)';

  @override
  String get ocrDuplicate => 'Duplicar';

  @override
  String ocrCopyName(String name) {
    return '$name (copia)';
  }

  @override
  String get ocrDeleteTitle => 'Eliminar perfil';

  @override
  String ocrDeleteBody(String name) {
    return '¿Eliminar este perfil: $name? Las mediciones registradas con él se conservan.';
  }

  @override
  String get ocrSettingsTitle => 'Ajustes de la cámara';

  @override
  String get ocrUnitApp => 'Solo el número, con la unidad de la aplicación';

  @override
  String get ocrNumberOnlyHelper =>
      'Se ignoran las letras de la pantalla. Si se ve claramente otra unidad, el valor no se acepta.';

  @override
  String get ocrIssueUnitDiffers =>
      'La pantalla muestra una unidad distinta de la configurada.';

  @override
  String get ocrTabCamera => 'Vista previa';

  @override
  String get ocrTabSettings => 'Ajustes';

  @override
  String get ocrProfileName => 'Nombre del perfil';

  @override
  String get ocrManufacturer => 'Fabricante (opcional)';

  @override
  String get ocrModel => 'Modelo (opcional)';

  @override
  String get ocrInstrumentHelper =>
      'Los puntos se guardan con este instrumento y su calibración.';

  @override
  String get ocrRoiValue => 'Valor';

  @override
  String get ocrRoiUnit => 'Unidad';

  @override
  String get ocrUnitPlace => 'Dónde aparece la unidad';

  @override
  String get ocrUnitTogether => 'Junto al valor';

  @override
  String get ocrUnitSeparate => 'En un área separada';

  @override
  String get ocrUnitAlternating => 'Alternando con el valor';

  @override
  String get ocrUnitManual => 'Solo el número, con una unidad fijada';

  @override
  String get ocrConfiguredUnit => 'Unidad configurada';

  @override
  String get ocrConfiguredUnitHelper =>
      'La medición recibe los valores en esta unidad. Otra unidad reconocida solo se convierte con un factor conocido.';

  @override
  String get ocrAliasHelper =>
      'Si una unidad siempre se lee de otra forma (por ejemplo pSv/h en lugar de µSv/h), asígnela aquí a la correcta.';

  @override
  String get ocrAliasAdd => 'Añadir grafía';

  @override
  String get ocrAliasText => 'Texto reconocido';

  @override
  String get ocrSectionRecognition => 'Reconocimiento';

  @override
  String get ocrDisplayType => 'Tipo de pantalla';

  @override
  String get ocrDisplayDotMatrix => 'Matriz de puntos';

  @override
  String get ocrDisplayOther => 'Otra';

  @override
  String get ocrMethod => 'Método de reconocimiento';

  @override
  String get ocrMethodHelper =>
      'Siete segmentos para dígitos LCD y LED segmentados; general para pantallas gráficas o de matriz de puntos.';

  @override
  String get ocrMethodAuto => 'Ambos, deben coincidir';

  @override
  String get ocrMethodGeneral => 'Reconocimiento de texto general';

  @override
  String get ocrMethodSevenSegment => 'Siete segmentos';

  @override
  String get ocrDecimalSeparator => 'Separador decimal en la pantalla';

  @override
  String get ocrDecimalAuto => 'Automático';

  @override
  String get ocrDecimalDot => 'Punto (1.23)';

  @override
  String get ocrDecimalComma => 'Coma (1,23)';

  @override
  String get ocrDecimalNone => 'Ninguno, números enteros';

  @override
  String get ocrDecimals => 'Número de decimales (opcional)';

  @override
  String get ocrDecimalsHelper =>
      'Indíquelo solo si el instrumento muestra siempre el mismo número de decimales. Protege contra un punto decimal perdido.';

  @override
  String get ocrRangeMin => 'Mínimo esperado';

  @override
  String get ocrRangeMax => 'Máximo esperado';

  @override
  String get ocrRangeInvalid => 'El mínimo debe ser menor que el máximo.';

  @override
  String get ocrMinConfidence => 'Confianza mínima';

  @override
  String get ocrStableFrames => 'Lecturas coincidentes necesarias';

  @override
  String get ocrFrequency => 'Frecuencia de reconocimiento';

  @override
  String get ocrFrequencyHelper =>
      'Si la pantalla se actualiza cada segundo, la frecuencia debe superar el número de lecturas coincidentes; si no, el valor nunca será estable.';

  @override
  String get ocrSectionImage => 'Imagen';

  @override
  String get ocrRotation => 'Rotación de la imagen';

  @override
  String get ocrBrightness => 'Brillo';

  @override
  String get ocrContrast => 'Contraste';

  @override
  String get ocrDenoise => 'Reducción de ruido';

  @override
  String get ocrAcquisitionMode => 'Modo de registro';

  @override
  String get ocrAcquisitionHelper =>
      'El intervalo se ajusta en el registro automático. El guardado promediado y el registro por distancia siguen siempre su propio ritmo.';

  @override
  String get ocrModeTime => 'A intervalos';

  @override
  String get ocrModeChange => 'Al cambiar';

  @override
  String get ocrModeCombined => 'A intervalos y al cambiar';

  @override
  String get ocrChangeThreshold => 'Cambio significativo mínimo';

  @override
  String get ocrChangeHelper => '0 registra cada cambio estable.';

  @override
  String get ocrStatusStarting => 'Iniciando cámara…';

  @override
  String get ocrStatusSearching => 'Buscando la pantalla';

  @override
  String get ocrStatusConfirming => 'Comprobando, no se mueva';

  @override
  String get ocrStatusStable => 'Lectura estable';

  @override
  String get ocrStatusUncertain => 'Lectura incierta';

  @override
  String get ocrStatusUnknownUnit => 'Unidad desconocida';

  @override
  String get ocrStatusInvalid => 'Lectura no válida';

  @override
  String get ocrStatusPaused => 'En pausa';

  @override
  String get ocrStatusCameraError => 'Error de cámara';

  @override
  String get ocrStatusEngineError => 'Error de reconocimiento de texto';

  @override
  String get ocrIssueNoNumber =>
      'No hay ningún número legible en el área marcada.';

  @override
  String get ocrIssueMultiple =>
      'Se ven varios números. Reduzca el área a un solo valor.';

  @override
  String get ocrIssueAmbiguous => 'Carácter ambiguo en el número.';

  @override
  String get ocrIssueIncomplete => 'El número está incompleto.';

  @override
  String get ocrIssueSeparator =>
      'El separador decimal es ambiguo. Fíjelo en el perfil.';

  @override
  String get ocrIssueSeparatorMissing =>
      'Probablemente falta el separador decimal. Compruebe la pantalla.';

  @override
  String get ocrIssueOverRange =>
      'El instrumento indica fuera de rango o un error.';

  @override
  String get ocrIssueUnitMissing =>
      'No se ve la unidad. Márquela o fíjela manualmente.';

  @override
  String get ocrIssueUnitUnknown =>
      'La unidad no se puede identificar o convertir.';

  @override
  String get ocrIssueOutOfRange =>
      'El valor está fuera del rango esperado. Confírmelo si es correcto.';

  @override
  String get ocrIssueLowConfidence =>
      'Confianza baja. Acérquese o mejore la iluminación.';

  @override
  String get ocrIssueDisagree => 'Los dos métodos leen valores distintos.';

  @override
  String get ocrNoValidReading =>
      'no hay lectura estable reciente de la pantalla';

  @override
  String ocrConfidenceValue(int percent) {
    return 'Confianza: $percent %';
  }

  @override
  String get ocrRawText => 'Texto reconocido';

  @override
  String get ocrVerifyNotice =>
      'Compruebe siempre las lecturas de la cámara en la pantalla del instrumento, sobre todo en protección radiológica y operaciones NRBQ.';

  @override
  String get ocrCorrect => 'Corregir';

  @override
  String get ocrCorrectTitle => 'Corregir o confirmar el valor';

  @override
  String get ocrCorrectInvalid => 'Introduzca un número y elija una unidad.';

  @override
  String get ocrTorch => 'Linterna';

  @override
  String get ocrRetry => 'Reintentar';

  @override
  String get ocrPause => 'Pausar';

  @override
  String get ocrResume => 'Reanudar';

  @override
  String get ocrAim => 'Ajustar el área';

  @override
  String get ocrScanButton => 'Leer de la pantalla';

  @override
  String get ocrScanTitle => 'Leer pantalla';

  @override
  String get ocrUseValue => 'Usar este valor';

  @override
  String ocrNoteRead(String text, String confidence) {
    return 'Leído con la cámara: «$text», confianza $confidence';
  }

  @override
  String ocrNoteCorrected(String text) {
    return 'Leído con la cámara, confirmado o corregido a mano; texto reconocido: «$text»';
  }

  @override
  String ocrNoteAveraged(int count, String confidence) {
    return 'Media de $count lecturas de cámara, confianza mínima $confidence';
  }

  @override
  String get navPhoto => 'Foto';

  @override
  String get ocrStatusHeld => 'Listo, valor retenido';

  @override
  String get ocrReset => 'Restaurar valores predeterminados';

  @override
  String get ocrResetDone =>
      'Valores predeterminados restaurados. Guarde para conservarlos.';

  @override
  String get ocrSaveAsNew => 'Guardar como nuevo perfil';

  @override
  String get ocrProfileSaved => 'Perfil guardado';

  @override
  String get ocrUnsavedTitle => '¿Guardar los cambios?';

  @override
  String get ocrDiscard => 'Descartar';

  @override
  String get ocrHintSwitch => 'Ofrecer el otro reconocimiento';

  @override
  String get ocrHintSwitchHelper =>
      'Cuando no se obtiene un valor. Vale para todos los perfiles.';

  @override
  String get ocrTryOther => 'Probar con';

  @override
  String get ocrReadAgain => 'Leer de nuevo';
}
