// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'RadRecon';

  @override
  String get instrumentsTooltip => 'Instruments';

  @override
  String get searchHint => 'Search';

  @override
  String get searchNoResults => 'No matching results';

  @override
  String get alertThresholdsTooltip => 'Alert thresholds';

  @override
  String get noSurveysYet => 'No surveys yet. Start one with the + button.';

  @override
  String get newSurveyButton => 'New survey';

  @override
  String get newSurveyDialogTitle => 'New survey';

  @override
  String get surveyNameLabel => 'Name';

  @override
  String get surveyLocationLabel => 'Location (optional)';

  @override
  String get editSurveyDetailsTooltip => 'Edit name and location';

  @override
  String get editSurveyDetailsTitle => 'Edit survey details';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get deletePointTooltip => 'Delete measurement point';

  @override
  String get deletePointTitle => 'Delete measurement point';

  @override
  String get deletePointBody =>
      'Delete this measurement point? Its source assignments and change log will be deleted too. This cannot be undone.';

  @override
  String get startButton => 'Start';

  @override
  String surveyDefaultTitle(String date) {
    return 'Survey – $date';
  }

  @override
  String get noLocationPlaceholder => '—';

  @override
  String get doseUnitSectionTitle => 'Dose rate default unit';

  @override
  String get doseUnitSectionHint =>
      'These units are preselected for new measurements. When recording, another one can be picked from a list, no typing needed, and the entered number is converted automatically when the unit changes. The dose rate alert threshold is converted too.';

  @override
  String get unitsSectionTitle => 'Units';

  @override
  String get activityUnitLabel => 'Activity default unit';

  @override
  String get decimalSeparatorLabel => 'Decimal separator in the protocol';

  @override
  String get decimalSeparatorHint =>
      'Numbers in the protocol (Word and PDF) use this separator. GPS coordinates always use a dot.';

  @override
  String get decimalSeparatorAuto => 'According to the app language';

  @override
  String get decimalSeparatorComma => 'Comma (1,5)';

  @override
  String get decimalSeparatorDot => 'Point (1.5)';

  @override
  String get distanceUnitLabel => 'Distance default unit';

  @override
  String get activityPlainLabel => 'Activity';

  @override
  String get measuredDoseRatePlainLabel => 'Measured dose rate';

  @override
  String get distanceFromSourcePlainLabel => 'Distance from source';

  @override
  String get sourceDistancePlainLabel => 'Distance from measurement point';

  @override
  String get activityAtManufacturePlainLabel => 'Activity at manufacture';

  @override
  String get invalidDistancePlainError => 'Enter a valid, positive distance.';

  @override
  String get invalidActivityPlainError => 'Enter a valid activity.';

  @override
  String get invalidDoseRatePlainError => 'Enter a valid dose rate.';

  @override
  String get distanceFromSourceShortLabel => 'Distance from source';

  @override
  String get calculatedActivityResultLabel => 'Calculated activity';

  @override
  String get distanceIntervalPlainLabel => 'Distance interval';

  @override
  String get modbusQuantityLabel => 'What the register returns';

  @override
  String get modbusRegisterUnitLabel => 'Register unit';

  @override
  String get modbusQuantityHelper =>
      'When recording, the app converts the value to the default unit chosen in Settings.';

  @override
  String get autoLogTypeFromInstrument =>
      'Auto-logging records the quantity configured for the instrument.';

  @override
  String get nuclideIdSectionTitle => 'Nuclide identification';

  @override
  String get nuclideStatusNone => 'Not specified';

  @override
  String get nuclideStatusIdentified => 'Identified nuclide(s)';

  @override
  String get nuclideStatusUnknown => 'Unknown';

  @override
  String get nuclideStatusOther => 'Other (not in the list)';

  @override
  String get nuclideStatusMixture => 'Presumably multiple sources (mixture)';

  @override
  String get nuclideKnownListLabel => 'Nuclides from the list';

  @override
  String get nuclideCustomLabel => 'Other nuclide name';

  @override
  String get nuclideAddButton => 'Add';

  @override
  String get nuclideRequiredError =>
      'Enter at least one nuclide, or choose Unknown.';

  @override
  String get csvHeaderNuclides => 'Nuclide identification';

  @override
  String get nuclideDoneButton => 'Done';

  @override
  String get unshieldedActivityLabel => 'Activity (unshielded)';

  @override
  String get shieldingSectionTitle => 'Shielding (optional)';

  @override
  String get shieldingHint =>
      'If the source is behind shielding, enter its material and thickness - the app will also estimate the actual activity of the shielded source.';

  @override
  String get shieldingMaterialLabel => 'Shielding material';

  @override
  String get shieldingNoneOption => 'No shielding';

  @override
  String get shieldingThicknessLabel => 'Shielding thickness';

  @override
  String get shieldingThicknessError => 'Enter a positive thickness';

  @override
  String get shieldedActivityLabel =>
      'Estimated activity of the shielded source';

  @override
  String get shieldingDisclaimer =>
      'Approximate estimate: attenuation is modelled with half-value layers (each HVL of thickness halves the dose rate) using indicative HVL values. Scattered radiation (buildup), source geometry and the spectrum are simplified, so the result tends to overestimate the activity. Verify against an authoritative source for official protocols.';

  @override
  String get shieldingMaterialLead => 'Lead';

  @override
  String get shieldingMaterialSteel => 'Steel (iron)';

  @override
  String get shieldingMaterialConcrete => 'Concrete';

  @override
  String get shieldingMaterialTungsten => 'Tungsten';

  @override
  String get shieldingMaterialAluminium => 'Aluminium';

  @override
  String get shieldingMaterialWater => 'Water';

  @override
  String get csvUnshieldedNote => 'unshielded';

  @override
  String get csvShieldedSourceNote => 'shielded source';

  @override
  String get shieldingAddLayer => 'Add layer';

  @override
  String get shieldingLayerLabel => 'Layer';

  @override
  String get shieldingRemoveLayer => 'Remove layer';

  @override
  String get doseRateUnshieldedLabel => 'Dose rate (unshielded)';

  @override
  String get doseRateShieldedLabel => 'Dose rate behind the shielding';

  @override
  String get calibrationSectionTitle => 'Verification and calibration';

  @override
  String get calibrationKindVerification => 'Verification';

  @override
  String get calibrationKindCalibration => 'Calibration';

  @override
  String get calibrationAddButton => 'Add record';

  @override
  String get calibrationDialogTitle => 'Verification / calibration record';

  @override
  String get calibrationKindLabel => 'Type';

  @override
  String get calibrationPerformedOnLabel => 'Date performed';

  @override
  String get calibrationValidUntilLabel => 'Valid until';

  @override
  String get calibrationCertificateLabel => 'Certificate number';

  @override
  String get calibrationPerformedByLabel => 'Performed by (lab / authority)';

  @override
  String get calibrationAttachFile => 'Attach certificate';

  @override
  String get calibrationRemoveFile => 'Remove attachment';

  @override
  String get calibrationOpenFile => 'Open / share certificate';

  @override
  String get calibrationEmptyList => 'No records yet.';

  @override
  String get calibrationStatusValid => 'Valid';

  @override
  String get calibrationStatusSoon => 'Expires soon';

  @override
  String get calibrationStatusExpired => 'EXPIRED';

  @override
  String get calibrationStatusUnknown => 'No data';

  @override
  String get calibrationExpiredWarning =>
      'Warning: the selected instrument\'s verification/calibration has expired. Valid until:';

  @override
  String get calibrationSoonWarning =>
      'Warning: the selected instrument\'s verification/calibration expires soon. Valid until:';

  @override
  String get calibrationUnknownWarning =>
      'The selected instrument has no verification/calibration data.';

  @override
  String get calibrationSaveAnywayTitle => 'Expired verification/calibration';

  @override
  String get calibrationSaveAnywayBody =>
      'The measurement was taken with an instrument whose verification/calibration has expired; the protocol will flag this. Save anyway?';

  @override
  String get calibrationSaveAnywayConfirm => 'Save anyway';

  @override
  String get calibrationValidUntilBeforeError =>
      'Validity cannot be before the date performed';

  @override
  String get csvHeaderInstrumentCalibration =>
      'Instrument verification/calibration';

  @override
  String get personPhoneLabel => 'Phone number';

  @override
  String get personEmailLabel => 'Email address';

  @override
  String get personAddEmail => 'Add email address';

  @override
  String get personRemoveEmail => 'Remove email';

  @override
  String get personEmailInvalidError => 'Invalid email address';

  @override
  String get personCertificatesTitle => 'Certificates';

  @override
  String get personCertificateAdd => 'Add certificate';

  @override
  String get personCertificateDialogTitle => 'Certificate';

  @override
  String get personCertificateNameLabel =>
      'Name (e.g. radiation protection exam)';

  @override
  String get personCertificateNumberLabel => 'Certificate number';

  @override
  String get personCertificateIssuerLabel => 'Issuer';

  @override
  String get personCertificateIssuedLabel => 'Issue date';

  @override
  String get personCertificateNameRequired => 'Enter the certificate name';

  @override
  String get personCertificateValidBeforeError =>
      'Validity cannot be before the issue date';

  @override
  String get personCertificatesEmpty => 'No certificates yet.';

  @override
  String get sourceCertificateTitle => 'Source certificate';

  @override
  String get sourceCertificateAttach => 'Attach certificate';

  @override
  String get sourceCertificateEmpty => 'No certificate attached.';

  @override
  String get companyDocumentsTooltip => 'Company documents and permits';

  @override
  String get companyDocumentNew => 'New document';

  @override
  String get companyDocumentEdit => 'Edit document';

  @override
  String get companyDocumentTitleLabel => 'Document name';

  @override
  String get companyDocumentIdentifierLabel =>
      'Identifier (file / permit number)';

  @override
  String get companyDocumentIssuerLabel => 'Issuer / authority';

  @override
  String get companyDocumentIssuedLabel => 'Issue / effective date';

  @override
  String get companyDocumentValidUntilLabel => 'Valid / review due until';

  @override
  String get companyDocumentFilesTitle => 'Attached files';

  @override
  String get companyDocumentAttach => 'Attach file';

  @override
  String get companyDocumentsEmpty => 'No documents yet.';

  @override
  String get companyDocumentDeleteTitle => 'Delete document';

  @override
  String get companyDocumentDeleteConfirm => 'Delete this document?';

  @override
  String get companyDocSuggestionsLabel => 'Common documents';

  @override
  String get companyDocSuggestRadiationPolicy =>
      'Workplace radiation protection policy';

  @override
  String get companyDocSuggestRadiationDescription =>
      'Radiation protection description';

  @override
  String get companyDocSuggestPhysicalProtection => 'Physical protection plan';

  @override
  String get companyDocSuggestEmergencyPlan => 'Emergency response plan';

  @override
  String get companyDocSuggestOfficialLicense => 'Official licence';

  @override
  String get nuclideEditButton => 'Edit nuclides';

  @override
  String get languageSectionTitle => 'Language';

  @override
  String get languageSystemOption => 'Phone language';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get appearanceSectionTitle => 'Appearance';

  @override
  String get autoLogChartPointsLabel => 'Auto log: chart points';

  @override
  String get autoLogChartPointsHint =>
      'The chart shows at most this many of the latest samples.';

  @override
  String get autoLogChartPointsAll => 'All';

  @override
  String get autoLogChartSourceLabel => 'Chart channel';

  @override
  String get autoLogChartResetTooltip => 'Restart chart';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'System';

  @override
  String get alertThresholdExplanation =>
      'Above the warning level, the automatic measurement display and its bars turn yellow. Above the alarm level they turn red, and when a measurement is recorded the app alerts you with a sound and a pop-up. Leave a level empty to not use it.';

  @override
  String get noThresholdSetHint => 'No threshold set';

  @override
  String get saveButton => 'Save';

  @override
  String get settingsSavedMessage => 'Settings saved.';

  @override
  String get measurementTypeDoseRate => 'Dose rate';

  @override
  String get measurementTypeSurfaceContamination => 'Surface contamination';

  @override
  String get measurementTypeCps => 'Count rate (cps)';

  @override
  String get measurementTypeNeutronCps => 'Neutron count rate (cps)';

  @override
  String get measurementTypeSample => 'Sampling';

  @override
  String get instrumentDeleteTitle => 'Delete instrument';

  @override
  String instrumentDeleteConfirm(String name) {
    return 'Delete \"$name\"? Past measurements linked to it are kept — only the instrument reference is removed from them.';
  }

  @override
  String get deleteButton => 'Delete';

  @override
  String get noInstrumentsYet =>
      'No instruments yet. Add one with the + button.';

  @override
  String get noCalibrationData => 'No calibration data';

  @override
  String nextCalibrationOn(String date) {
    return 'Next calibration: $date';
  }

  @override
  String get noSerialNumber => 'no serial number';

  @override
  String get newInstrumentButton => 'New instrument';

  @override
  String get editInstrumentTitle => 'Edit instrument';

  @override
  String get instrumentNameLabel => 'Instrument name / type';

  @override
  String get requiredFieldError => 'Required';

  @override
  String get serialNumberLabel => 'Serial number';

  @override
  String get nextCalibrationLabel => 'Next calibration date';

  @override
  String get notSetLabel => 'Not set';

  @override
  String get calibrationFactorLabel => 'Calibration factor';

  @override
  String get modbusConnectedLabel => 'Reachable over WiFi Modbus/TCP';

  @override
  String get modbusHostLabel => 'IP address / host';

  @override
  String get modbusPortLabel => 'Port (e.g. 502)';

  @override
  String get modbusUnitIdLabel => 'Modbus Unit ID (slave address)';

  @override
  String get modbusRegisterAddressLabel => 'Register address (e.g. 294)';

  @override
  String get modbusRegisterAddressHelper =>
      'Starting holding register of the measured value (float32)';

  @override
  String get modbusGpsEnabledLabel => 'Read GPS position over Modbus';

  @override
  String get modbusGpsLatAddressLabel =>
      'Latitude register (float32, default 426)';

  @override
  String get modbusGpsLonAddressLabel =>
      'Longitude register (float32, default 428)';

  @override
  String get pickPositionTitle => 'Pick a position';

  @override
  String get confirmPositionButton => 'Confirm position';

  @override
  String get isotopeCalculatorTitle => 'Isotope calculator';

  @override
  String get gammaConstantsDisclaimer =>
      'The Γ-constants are for reference only. For an official protocol, verify them against an authoritative source before documenting the result.';

  @override
  String get isotopeLabel => 'Isotope';

  @override
  String get modeDoseFromActivity => 'Activity to\ndose rate';

  @override
  String get modeActivityFromDose => 'Dose rate to\nactivity';

  @override
  String get distanceFromSourceLabel => 'Distance from source (m)';

  @override
  String get activityLabel => 'Activity (MBq)';

  @override
  String get measuredDoseRateLabel => 'Measured dose rate (µSv/h)';

  @override
  String get calculateButton => 'Calculate';

  @override
  String get invalidDistanceError => 'Enter a valid, positive distance (m).';

  @override
  String get invalidActivityError => 'Enter a valid activity (MBq).';

  @override
  String get invalidDoseRateError => 'Enter a valid dose rate (µSv/h).';

  @override
  String calculationErrorMessage(String error) {
    return 'Calculation error: $error';
  }

  @override
  String calculatedDoseRateResult(String uSvH, String nSvH) {
    return 'Calculated dose rate: $uSvH µSv/h\n($nSvH nSv/h)';
  }

  @override
  String calculatedActivityResult(String mbq, String gbq) {
    return 'Calculated activity: $mbq MBq\n($gbq GBq)';
  }

  @override
  String get distanceToolTitle => 'Distance measurement';

  @override
  String get locationServiceDisabledError =>
      'Location services are turned off.';

  @override
  String get locationPermissionDeniedError => 'Location permission denied.';

  @override
  String gpsErrorMessage(String error) {
    return 'GPS error: $error';
  }

  @override
  String get selectTargetFirstError => 'Select the target point first.';

  @override
  String get noGpsPositionError =>
      'No GPS position. Refresh, or choose a starting point.';

  @override
  String get selectStartPointError => 'Choose a starting point.';

  @override
  String get selectTargetPointError => 'Choose the target point.';

  @override
  String get startFromCurrentPositionLabel => 'Start from: my current position';

  @override
  String get noPositionFetchedYet => 'Not fetched yet';

  @override
  String get refreshGpsButton => 'Refresh GPS';

  @override
  String get startPointLabel => 'Starting point';

  @override
  String get targetPointLabel => 'Target point';

  @override
  String get liveTrackingLabel => 'Live tracking';

  @override
  String get liveTrackingSubtitle =>
      'Continuously updates distance and bearing as you walk.';

  @override
  String get calculateDistanceButton => 'Calculate';

  @override
  String get liveTrackingRunningHint =>
      'Live tracking is running — walk in the direction of the arrow.';

  @override
  String get sourceSearchTitle => 'Source search';

  @override
  String get measurementTypeLabel => 'Measurement type';

  @override
  String pointsRecordedForType(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count points recorded',
      one: '$count point recorded',
    );
    return '$_temp0 for this type within this survey.';
  }

  @override
  String get lowConfidenceWarning =>
      'Few points (< 4) — the estimate is unreliable; take more measurements at different spots in the search area.';

  @override
  String gradientEstimateLabel(String value, String unit) {
    return 'Estimated gradient: $value $unit/m';
  }

  @override
  String get directionEstimateHint =>
      'The measured value is estimated to increase in this direction.';

  @override
  String get sourceSearchDisclaimer =>
      'The suggested direction is based on a simple linear gradient estimate from the points recorded so far in this survey. It can be inaccurate with noisy field data, few points, or when the real source is far relative to the surveyed area\'s size. For guidance only — it does not replace professional judgment.';

  @override
  String get newMeasurementButton => 'New measurement';

  @override
  String get mapTitle => 'Map';

  @override
  String get noPointsRecordedYet => 'No measurement points recorded yet.';

  @override
  String get saveScreenshotTooltip => 'Save screenshot for the protocol';

  @override
  String get screenshotSavedMessage =>
      'Map saved — it will be attached when exporting the protocol.';

  @override
  String screenshotErrorMessage(String error) {
    return 'Screenshot error: $error';
  }

  @override
  String valueLabel(String value, String unit) {
    return 'Value: $value $unit';
  }

  @override
  String distanceFromSourceValue(String value) {
    return 'Distance from source: $value m';
  }

  @override
  String timestampLabel(String value) {
    return 'Time: $value';
  }

  @override
  String get sourcePositionLabel => 'Source position';

  @override
  String get editButton => 'Edit';

  @override
  String get closeSurveyTitle => 'Close survey';

  @override
  String get closeSurveyConfirm =>
      'Once closed, the protocol will show today\'s date as the end time. Points aren\'t locked by this — you can still edit them later.';

  @override
  String get closeSurveyButton => 'Close';

  @override
  String get surveyClosedMessage => 'Survey closed.';

  @override
  String get listScreenshotSavedMessage =>
      'List screenshot saved — it will be attached when exporting the protocol.';

  @override
  String exportErrorMessage(String error) {
    return 'Export error: $error';
  }

  @override
  String importErrorMessage(String error) {
    return 'Import error: $error';
  }

  @override
  String protocolShareSubject(String title) {
    return 'Protocol – $title';
  }

  @override
  String dataExportSubject(String title) {
    return 'Measurement points (data) – $title';
  }

  @override
  String csvExportSubject(String title) {
    return 'Measurement points (CSV) – $title';
  }

  @override
  String get importDoneTitle => 'Import complete';

  @override
  String importedPointsMessage(int points, int instruments, int sources) {
    return '$points points imported.\n$instruments new instruments created.\n$sources new radiation sources created.';
  }

  @override
  String get okButton => 'OK';

  @override
  String get toolsTooltip => 'Tools';

  @override
  String get autoLogMenuItem => 'Automatic logging';

  @override
  String get captureListScreenshotMenuItem => 'Save list screenshot';

  @override
  String get protocolFormatTitle => 'Protocol format';

  @override
  String get protocolFormatWord => 'Word (.docx)';

  @override
  String get protocolFormatPdf => 'PDF';

  @override
  String get protocolIncludeImages => 'Images in the protocol';

  @override
  String get protocolShrinkImages => 'Shrink images (max. 1600 px)';

  @override
  String get protocolAutoRotate => 'Auto-rotate images (EXIF)';

  @override
  String get pointCopyTooltip => 'Copy: new measurement at the same location';

  @override
  String pointGroupLabel(String index, String total) {
    return '$index/$total measurements';
  }

  @override
  String get sessionDoseLabel => 'Survey dose';

  @override
  String get dosimeterDoseLabel => 'Dosimeter';

  @override
  String get dosimeterValueLabel => 'Evaluated dose';

  @override
  String get includeInAnnualLabel => 'Counts toward the annual dose';

  @override
  String get notCountedInAnnualLabel => 'not counted in the annual dose';

  @override
  String get calcDoseFromPointsButton => 'Calculate from points';

  @override
  String get calcDoseNeedTwoPoints => 'At least 2 dose-rate points are needed.';

  @override
  String calcDoseResultInfo(int count) {
    return 'Calculated from $count points (linear interpolation)';
  }

  @override
  String get dosimetersButton => 'Dosimeters';

  @override
  String get addDosimeterButton => 'Add dosimeter';

  @override
  String get dosimeterKindEpdGamma => 'EPD gamma (electronic)';

  @override
  String get dosimeterKindEpdNeutron => 'EPD neutron (electronic)';

  @override
  String get dosimeterKindTlOfficial => 'TL/OSL passive (official)';

  @override
  String get dosimeterKindTlWorkplace => 'TL/OSL passive (workplace)';

  @override
  String get dosimeterTypeLabel => 'Type';

  @override
  String get dosimeterIdentifierLabel => 'Identifier';

  @override
  String get dosimeterPersonLabel => 'Worn by';

  @override
  String get dosimeterNobody => 'Not assigned';

  @override
  String get dosimeterStartLabel => 'Start reading';

  @override
  String get dosimeterEndLabel => 'End reading';

  @override
  String get dosimeterEndBeforeStartError =>
      'The end reading cannot be lower than the start reading.';

  @override
  String get noDosimetersYet => 'No dosimeters for this survey yet.';

  @override
  String get dosimeterEditTitle => 'Dosimeter';

  @override
  String get dosimeterNoReading => 'no reading';

  @override
  String get dosimeterDeleteTitle => 'Delete dosimeter';

  @override
  String get dosimeterDeleteMessage => 'Delete this dosimeter entry?';

  @override
  String get exportProtocolMenuItem => 'Export protocol';

  @override
  String get exportJsonMenuItem => 'Export points (data, ZIP)';

  @override
  String get exportCsvMenuItem => 'Export points (table, CSV)';

  @override
  String get importJsonMenuItem => 'Import points (ZIP / JSON)';

  @override
  String get newPointButton => 'New point';

  @override
  String sampleTakenListLabel(String date) {
    return 'Sampling · $date';
  }

  @override
  String get unknownModbusError => 'Unknown Modbus error.';

  @override
  String get noValidPositionError => 'No valid position given.';

  @override
  String get thresholdExceededTitle => 'Alert threshold exceeded';

  @override
  String thresholdExceededMessage(
    String value,
    String unit,
    String type,
    String threshold,
  ) {
    return 'The measured value ($value $unit) reaches or exceeds the threshold set for $type ($threshold $unit).';
  }

  @override
  String get newPointTitle => 'New measurement point';

  @override
  String get editPointTitle => 'Edit point';

  @override
  String get locationLabelFieldLabel => 'Location name';

  @override
  String get measuredValueLabel => 'Measured value';

  @override
  String get numberRequiredError => 'Enter a number';

  @override
  String get unitLabel => 'Unit';

  @override
  String get instrumentLabel => 'Instrument';

  @override
  String get addInstrumentTooltip => 'Add new instrument';

  @override
  String get queryingLabel => 'Querying...';

  @override
  String modbusQueryButton(String name) {
    return 'Modbus query ($name)';
  }

  @override
  String get sourcePositionSwitchLabel =>
      'This is the source position (max value)';

  @override
  String get sampleTakenSwitchLabel => 'A physical sample was taken here';

  @override
  String get sampleContainerLabel => 'Container ID';

  @override
  String get sampleAmountLabel => 'Amount';

  @override
  String get sampleUnitLabel => 'Unit';

  @override
  String get sampleUnitOther => 'Other';

  @override
  String get sampleUnitCustomLabel => 'Unit name';

  @override
  String get sampleAmountInvalid => 'Enter a number (e.g. 2.5 or 2,5)';

  @override
  String get sampleMethodLabel => 'Sampling method';

  @override
  String get notesLabel => 'Notes';

  @override
  String get takePhotoLabel => 'Take photo';

  @override
  String get retakePhotoLabel => 'Replace photo';

  @override
  String get chooseFromGalleryLabel => 'Choose from gallery';

  @override
  String get positionLabel => 'Position';

  @override
  String get latitudeLabel => 'Latitude';

  @override
  String get longitudeLabel => 'Longitude';

  @override
  String get invalidValueError => 'Invalid';

  @override
  String get liveGpsButton => 'Live GPS';

  @override
  String get onMapButton => 'On the map';

  @override
  String get autoLogDisclaimer =>
      'Logging only runs while this screen is open. If the phone locks or you switch apps, the measurement pauses — you\'ll need to restart it when you come back.';

  @override
  String get noModbusInstrumentMessage =>
      'No instrument reachable over Modbus/TCP is set up. Add one in the Instruments list (WiFi Modbus/TCP switch on, IP, Unit ID and register address filled in).';

  @override
  String get triggerModeTime => 'Time-based';

  @override
  String get triggerModeDistance => 'Distance-based';

  @override
  String get intervalSecondsLabel => 'Interval (seconds)';

  @override
  String get distanceIntervalLabel => 'Distance interval (meters)';

  @override
  String get connectingLabel => 'Connecting...';

  @override
  String get stopButton => 'Stop';

  @override
  String get loggingRunningLabel => 'Logging running...';

  @override
  String get loggingStoppedLabel => 'Logging stopped';

  @override
  String capturedPointsLabel(int count) {
    return 'Points recorded: $count';
  }

  @override
  String lastValueLabel(String value, String unit) {
    return 'Last value: $value $unit';
  }

  @override
  String failedReadingsLabel(int count) {
    return 'Failed readings: $count';
  }

  @override
  String lastErrorSuffix(String error) {
    return ' (last error: $error)';
  }

  @override
  String get intervalMinError => 'The interval must be at least 1 second.';

  @override
  String get distanceMinError => 'The distance must be at least 1 meter.';

  @override
  String modbusConnectErrorMessage(String error) {
    return 'Modbus connection error: $error';
  }

  @override
  String get csvHeaderSerialNumber => 'No.';

  @override
  String get csvHeaderLocation => 'Location';

  @override
  String get csvHeaderType => 'Type';

  @override
  String get csvHeaderValue => 'Value';

  @override
  String get csvHeaderUnit => 'Unit';

  @override
  String get csvHeaderDistanceFromSource => 'Distance from source';

  @override
  String get csvHeaderInstrument => 'Instrument';

  @override
  String get csvHeaderGpsLatitude => 'GPS latitude';

  @override
  String get csvHeaderGpsLongitude => 'GPS longitude';

  @override
  String get csvHeaderGpsAccuracy => 'GPS accuracy';

  @override
  String get csvHeaderTimestamp => 'Timestamp';

  @override
  String get csvHeaderSample => 'Sampling';

  @override
  String get csvHeaderNotes => 'Notes';

  @override
  String get csvHeaderEstimatedActivity =>
      'Estimated activity (from measurement)';

  @override
  String get csvHeaderAttachedSources => 'Attached source(s)';

  @override
  String get csvHeaderCalculatedDoseRate => 'Calculated dose rate';

  @override
  String get csvHeaderDoseRateDifference => 'Difference';

  @override
  String get csvYes => 'yes';

  @override
  String get csvNo => 'no';

  @override
  String get importUnknownTypeWarning =>
      'Unknown measurement type skipped for one point.';

  @override
  String get importMissingGpsWarning =>
      'A point was skipped due to a missing GPS coordinate.';

  @override
  String get manageSourcesLabel => 'Manage radioactive source(s)';

  @override
  String sourcesCountLabel(int count) {
    return '$count source(s)';
  }

  @override
  String get radiationSourcesTitle => 'Sources';

  @override
  String get newSourceButton => 'Add source';

  @override
  String get newSourceTitle => 'New source';

  @override
  String get editSourceTitle => 'Edit source';

  @override
  String get noSourcesRecordedYet => 'No sources attached to this point yet.';

  @override
  String get sourcesTooltip => 'Sources';

  @override
  String get pointSourcesTitle => 'Source(s) at this point';

  @override
  String get attachSourceButton => 'Attach source';

  @override
  String get pickSourceTitle => 'Select source';

  @override
  String get noSourcesToAttach =>
      'No sources available yet — add one first in the main Sources list.';

  @override
  String get noSourcesYet => 'No sources added yet. Add one with the + button.';

  @override
  String get enterDistanceDialogTitle => 'Enter distance';

  @override
  String get detachSourceConfirmTitle => 'Detach source';

  @override
  String detachSourceConfirmMessage(String identifier) {
    return 'Detach source \"$identifier\" from this point? The source stays in your registry — only this link is removed.';
  }

  @override
  String get detachButton => 'Detach';

  @override
  String get totalCalculatedDoseRateLabel =>
      'Total calculated dose rate (all sources)';

  @override
  String sourcesUnknownNuclideSkippedNote(int count) {
    return '$count source(s) have an unknown nuclide and are excluded from the total.';
  }

  @override
  String get sourceIdentifierLabel => 'Unique identifier';

  @override
  String get nuclideLabel => 'Nuclide';

  @override
  String get customNuclideOption => 'Other (manual entry)';

  @override
  String get customNuclideNameLabel => 'Nuclide name';

  @override
  String get activityAtManufactureLabel => 'Activity at manufacture (MBq)';

  @override
  String get activityErrorPercentLabel => 'Activity uncertainty (±%)';

  @override
  String get manufactureDateLabel => 'Manufacture date';

  @override
  String get serviceLifeExpiryDateLabel => 'Service life expiry';

  @override
  String get nextInspectionDateLabel => 'Next inspection date';

  @override
  String get sourceDistanceLabel => 'Distance from measurement point (m)';

  @override
  String get asOfDateLabel => 'Activity as-of date';

  @override
  String get currentActivityResultLabel => 'Current activity';

  @override
  String get calculatedDoseRateResultLabel => 'Calculated dose rate';

  @override
  String get measuredDoseRateResultLabel => 'Measured dose rate (at point)';

  @override
  String get doseRateDifferenceResultLabel =>
      'Difference (measured − calculated)';

  @override
  String get unknownNuclideDecayWarning =>
      'Unknown nuclide: no stored half-life or gamma constant, so current activity and calculated dose rate can\'t be determined. The source data can still be saved, but the comparison is skipped.';

  @override
  String get noMeasuredValueForComparisonNote =>
      'No measured value recorded for this point — comparison isn\'t possible.';

  @override
  String unrecognizedUnitForComparisonNote(String unit) {
    return 'The measurement unit ($unit) can\'t be converted automatically — comparison isn\'t possible.';
  }

  @override
  String get sourceExpiredWarning => 'The source\'s service life has expired.';

  @override
  String get deleteSourceConfirmTitle => 'Delete source';

  @override
  String deleteSourceConfirmMessage(String identifier) {
    return 'Delete the source \"$identifier\" from the registry? This also removes it from every point it\'s attached to. This can\'t be undone.';
  }

  @override
  String get sourceCalculationDisclaimer =>
      'Calculated values are for reference only, based on standard gamma constants and half-lives. Verify against an authoritative source for official records.';

  @override
  String get estimatedActivityFromMeasurementLabel =>
      'Estimated activity (from measured value)';

  @override
  String get personsTooltip => 'Persons';

  @override
  String get personsTitle => 'Persons';

  @override
  String get newPersonButton => 'Add person';

  @override
  String get newPersonTitle => 'New person';

  @override
  String get editPersonTitle => 'Edit person';

  @override
  String get noPersonsYet => 'No persons added yet. Add one with the + button.';

  @override
  String get personNameLabel => 'Name';

  @override
  String get medicalExamExpiryDateLabel => 'Medical exam expiry';

  @override
  String get trainingExpiryDateLabel => 'Training expiry';

  @override
  String get deletePersonConfirmTitle => 'Delete person';

  @override
  String deletePersonConfirmMessage(String name) {
    return 'Delete \"$name\" from the registry? This also removes them from every survey they\'re attached to. This can\'t be undone.';
  }

  @override
  String get sessionPersonsTitle => 'Personnel on this survey';

  @override
  String get noPersonsAttachedYet => 'No persons assigned to this survey yet.';

  @override
  String get attachPersonButton => 'Assign person';

  @override
  String get pickPersonTitle => 'Select person';

  @override
  String get noPersonsToAttach =>
      'No person available to add yet — add one first in the main Persons list.';

  @override
  String get detachPersonConfirmTitle => 'Remove person';

  @override
  String detachPersonConfirmMessage(String name) {
    return 'Remove \"$name\" from this survey? The person stays in your registry — only this assignment is removed.';
  }

  @override
  String get expiryNotificationsSectionTitle => 'Expiry notifications';

  @override
  String get expiryNotificationsSwitchTitle => 'Notify about expiry dates';

  @override
  String get expiryNotificationsSwitchSubtitle =>
      'For upcoming expiry dates of sources (service life, inspection) and persons (medical exam, training), sent at 8:00 in the morning.';

  @override
  String get expiryLeadTimeLabel => 'How far ahead to notify';

  @override
  String get expiryLeadSameDay => 'On the day';

  @override
  String get expiryLeadOneDay => '1 day before';

  @override
  String get expiryLeadTwoDays => '2 days before';

  @override
  String get expiryLeadOneWeek => '1 week before';

  @override
  String get expiryLeadTwoWeeks => '2 weeks before';

  @override
  String expiryLeadMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months before',
      one: '1 month before',
    );
    return '$_temp0';
  }

  @override
  String get expiryNotificationsPermissionDenied =>
      'Notifications are blocked in your phone settings. Allow RadRecon notifications there.';

  @override
  String get expiryNotificationTitleToday => 'Expires today';

  @override
  String get expiryNotificationTitleUpcoming => 'Expires soon';

  @override
  String get expiryNotificationChannelName => 'Expiry notifications';

  @override
  String get expiryNotificationChannelDescription =>
      'Upcoming expiry dates of sources and persons';

  @override
  String get importRegistryCsv => 'Import CSV';

  @override
  String get exportRegistryCsv => 'Export CSV';

  @override
  String get registryCsvExportSubject => 'RadRecon registry data (CSV)';

  @override
  String get duplicatePolicyTitle => 'When a matching record exists';

  @override
  String get duplicateReplace => 'Replace existing record';

  @override
  String get duplicateSkip => 'Skip matching record';

  @override
  String get duplicateKeep => 'Import as a duplicate';

  @override
  String registryImportSummary(int imported, int replaced, int skipped) {
    return 'Imported: $imported, replaced: $replaced, skipped: $skipped';
  }

  @override
  String get modbusTestConnectionButton => 'Test connection';

  @override
  String get modbusTestingLabel => 'Testing...';

  @override
  String get modbusTestSuccessTitle => 'Connection successful';

  @override
  String get modbusTestFailureTitle => 'Connection failed';

  @override
  String modbusTestValue(String value) {
    return 'Value: $value';
  }

  @override
  String modbusTestPosition(String lat, String lon) {
    return 'Lat: $lat, Lon: $lon';
  }

  @override
  String missingFieldMessage(String field) {
    return 'Please fill in: $field';
  }

  @override
  String get errorTitle => 'Error';

  @override
  String modbusReadErrorWithCode(String code) {
    return 'Modbus error during reading: $code';
  }

  @override
  String get instrumentDidNotSendValidValue =>
      'The instrument did not send a valid value.';

  @override
  String get gpsPositionReadFailed =>
      'Failed to read GPS position from the instrument.';

  @override
  String get instrumentIPAddressNotSet => 'Instrument IP address not set.';

  @override
  String get modbusUnitIdNotSet => 'Modbus Unit ID not set.';

  @override
  String get registerAddressNotSet => 'Register address not set.';

  @override
  String get failedToConnectToInstrument =>
      'Failed to connect to the instrument.';

  @override
  String connectionErrorWithDetails(String error) {
    return 'Connection error: $error';
  }

  @override
  String get modbusAccessIncomplete =>
      'Modbus access details for the instrument are incomplete (IP, Unit ID, register address).';

  @override
  String get noDisplayableContentForScreenshot =>
      'No displayable content for the screenshot.';

  @override
  String get failedToConvertScreenshotToPng =>
      'Failed to convert the screenshot to PNG.';

  @override
  String get doseSourceOnline => 'Online (from detector)';

  @override
  String get doseSourceManual => 'Manual';

  @override
  String get doseSourcePassive => 'Passive dosimetry';

  @override
  String annualDoseLabel(int year) {
    return 'Dose in $year';
  }

  @override
  String get doseYearLabel => 'Year';

  @override
  String doseBreakdownLabel(String online, String manual, String passive) {
    return 'online $online · manual $manual · passive $passive';
  }

  @override
  String personDosesTitle(String name) {
    return 'Doses – $name';
  }

  @override
  String get personDosesTooltip => 'Manage doses';

  @override
  String get noDosesYet => 'No dose entries for this year yet.';

  @override
  String get addPassiveDoseButton => 'Add passive dosimetry';

  @override
  String get newPassiveDoseTitle => 'New passive dosimetry';

  @override
  String get editDoseTitle => 'Edit dose';

  @override
  String get doseValueLabel => 'Dose';

  @override
  String get dosePeriodStartLabel => 'Evaluation period start';

  @override
  String get dosePeriodEndLabel => 'Evaluation period end';

  @override
  String get dosePeriodEndBeforeStartError => 'End cannot be before start.';

  @override
  String get doseTotalLabel => 'Total';

  @override
  String get doseDeleteConfirmTitle => 'Delete dose entry';

  @override
  String get doseDeleteConfirmMessage =>
      'Delete this dose entry? This cannot be undone.';

  @override
  String sessionDoseDialogTitle(String name) {
    return 'Dose of $name';
  }

  @override
  String get onlineDoseLabel => 'Online dose';

  @override
  String get manualDoseLabel => 'Manual dose';

  @override
  String get closeSurveyDosesTitle => 'Review doses';

  @override
  String get closeSurveyDosesHint =>
      'Before closing, review or correct each participant dose.';

  @override
  String autoLogDoseSaved(int count, String dose) {
    return 'Dose saved for $count person(s): $dose';
  }

  @override
  String autoLogDoseNoPersons(String dose) {
    return 'Measured dose ($dose) was not saved because no person is attached to this survey.';
  }

  @override
  String autoLogDoseLabel(String dose) {
    return 'Integrated dose: $dose';
  }

  @override
  String autoLogDoseGaps(int count) {
    return '$count longer data gap(s) during measurement';
  }

  @override
  String get autoLogDoseOnlyDoseRate =>
      'Dose can only be calculated and saved from dose rate measurements.';

  @override
  String get importPersonDosesCsv => 'Import doses (CSV)';

  @override
  String get exportPersonDosesCsv => 'Export doses (CSV)';

  @override
  String get dataManagementSectionTitle => 'Data management';

  @override
  String get saveDatabaseButton => 'Save database to file';

  @override
  String get loadDatabaseButton => 'Load database from file';

  @override
  String get clearDatabaseButton => 'Clear database';

  @override
  String get companySwitchButton => 'Switch company';

  @override
  String get dataManagementHint =>
      'The backup file contains all data including photos, so it can be used to move to a new phone or to keep several companies\' data separate.';

  @override
  String get saveDatabaseSubject => 'RadRecon database backup';

  @override
  String databaseSavedMessage(String path) {
    return 'Database saved: $path';
  }

  @override
  String get loadDatabaseConfirmTitle => 'Load database';

  @override
  String get loadDatabaseConfirmBody =>
      'Loading overwrites all data currently on this device. Save it first if you still need it. Continue?';

  @override
  String get loadButton => 'Load';

  @override
  String databaseLoadedMessage(String name) {
    return 'Loaded: $name';
  }

  @override
  String get clearDatabaseConfirmTitle => 'Clear database';

  @override
  String get clearDatabaseConfirmBody =>
      'All surveys, measurement points, instruments, sources, people and photos will be permanently deleted from this device. This cannot be undone — make a backup first!';

  @override
  String get databaseClearedMessage => 'Database cleared.';

  @override
  String get companySwitchTitle => 'Switch company';

  @override
  String get activeCompanyLabel => 'Active company';

  @override
  String get companiesFolderLabel => 'Companies folder';

  @override
  String get chooseFolderButton => 'Choose folder';

  @override
  String get resetFolderButton => 'Back to default folder';

  @override
  String get noCompaniesYet =>
      'No saved companies in this folder yet. The active company is saved automatically on the first switch, or create a new one / add a backup file with the buttons above.';

  @override
  String companyBackupInfo(String date) {
    return 'Saved: $date';
  }

  @override
  String get newCompanyButton => 'New company';

  @override
  String get newCompanyDialogTitle => 'Create new company';

  @override
  String get companyNameLabel => 'Company name';

  @override
  String get companyNameExistsMessage =>
      'A company with this name already exists.';

  @override
  String get createButton => 'Create';

  @override
  String get addCompanyFromFileButton => 'Add company from backup file';

  @override
  String get companySwitchConfirmTitle => 'Switch company';

  @override
  String companySwitchConfirmBody(String company, String active) {
    return 'Switch to $company? Current data is saved automatically under $active.';
  }

  @override
  String get companySwitchAction => 'Switch';

  @override
  String companySwitchedMessage(String name) {
    return 'Active company: $name';
  }

  @override
  String get deleteCompanyBackupTitle => 'Delete backup';

  @override
  String deleteCompanyBackupBody(String name) {
    return 'Delete the backup of $name from the folder? Data currently loaded is not affected.';
  }

  @override
  String get importPersonCsv => 'Import persons (CSV)';

  @override
  String get exportPersonCsv => 'Export persons (CSV)';

  @override
  String get privateFolderHint =>
      'The app is currently using its own private folder, which other apps cannot access. Choose a folder (e.g. Downloads or Google Drive) to reach the backups from your file manager.';

  @override
  String get contributorsTitle => 'Contributors';

  @override
  String get contributorsThanks =>
      'Thank you to everyone who helps test, develop, translate and review RadRecon. RadRecon is a nonprofit civic initiative built by volunteers.';

  @override
  String get contributorsOrganizationsTitle => 'Organizations and companies';

  @override
  String get contributorsPeopleTitle => 'People';

  @override
  String get contributorsEmpty => 'The list is still empty. Be the first!';

  @override
  String get contributorsLoadError => 'The list could not be loaded.';

  @override
  String get contributorsJoinHint =>
      'Want to be listed? Sign up as a volunteer and tell us how you want to appear:';

  @override
  String get contributorsCopyLink => 'Copy link';

  @override
  String get contributorsLinkCopied => 'Link copied.';

  @override
  String get contributorRoleTesting => 'Testing';

  @override
  String get contributorRoleDevelopment => 'Development';

  @override
  String get contributorRoleReview => 'Expert review';

  @override
  String get contributorRoleTranslation => 'Translation';

  @override
  String get contributorRoleOther => 'Other';

  @override
  String get regulatoryProfileLabel => 'Regulatory profile';

  @override
  String get regulatoryProfileInternational => 'International (IAEA)';

  @override
  String get regulatoryProfileHungary => 'Hungary (OAH)';

  @override
  String get classificationTitle => 'Classification (D, R, exemption)';

  @override
  String get classificationDisclaimer =>
      'Indicative calculation from nuclide tables and the current (decay-corrected) activity. The official classification is determined by the applicable law and the regulator. The MSZ 62-7 laboratory class is an indicative value derived from the activity.';

  @override
  String get classificationUnsealedWork => 'Regular work with unsealed sources';

  @override
  String get classificationOutsideWorkplace =>
      'Use outside the radiation workplace';

  @override
  String get classificationTotal => 'Total (selected sources)';

  @override
  String get classificationPhysCat => 'Physical protection category';

  @override
  String get classificationProtCat => 'Radiation protection category';

  @override
  String get classificationUnknownCount =>
      'Sources without R (unknown nuclide)';

  @override
  String get classificationActivity => 'Activity';

  @override
  String get classificationNotDecayCorrected => 'not decay-corrected';

  @override
  String get classificationDInfinite => 'D = ∞ (does not contribute to R)';

  @override
  String get classificationDUnknown =>
      'No D value for this nuclide, R cannot be calculated';

  @override
  String get classificationExemptUnknown =>
      'No exemption values for this nuclide';

  @override
  String get classificationExemptActivity => 'Exempt activity';

  @override
  String get classificationSpecificConc => 'Specific exemption concentration';

  @override
  String get classificationGeneralConc => 'general';

  @override
  String get classificationBelowExempt =>
      'Activity is at or below the exempt activity';

  @override
  String get classificationAboveExempt =>
      'Activity is above the exempt activity';

  @override
  String get classificationProtLevel => 'Physical protection level';

  @override
  String get classificationAdrConsignmentLimit => 'exempt consignment limit';

  @override
  String get classificationAdrBelow => 'activity is below it (not Class 7)';

  @override
  String get classificationAdrAbove =>
      'activity is above it (concentration also matters)';

  @override
  String get classificationLabIndustrial => 'Industrial lab';

  @override
  String get classificationLabMedical => 'Medical lab';

  @override
  String get classificationLabAboveIII => '> III';

  @override
  String get classificationLabOps => 'Permitted operation types';

  @override
  String get classificationLabUnknown =>
      'MSZ 62-7: no AM value for this nuclide';

  @override
  String get autoLogChartTitle => 'Measured value over time';

  @override
  String get gpsAverageButton => 'Averaged GPS';

  @override
  String get gpsAverageTitle => 'Position averaging';

  @override
  String get gpsAverageHint =>
      'Stand still in one spot during the measurement. A longer averaging time gives a more reliable result; open sky works best. Samples are weighted by their accuracy and outlier positions are dropped.';

  @override
  String get gpsAverageStart => 'Start';

  @override
  String get gpsAverageUse => 'Use';

  @override
  String get gpsAverageSamples => 'Samples';

  @override
  String get gpsAverageCurrent => 'Current accuracy';

  @override
  String get gpsAverageResult => 'Estimated accuracy of the average';

  @override
  String get modbusAverageButton => 'Averaging measurement';

  @override
  String get modbusAverageRunning => 'Averaging';

  @override
  String get modbusAverageDone => 'Done';

  @override
  String get modbusAverageTooFew =>
      'At least 2 valid samples are needed to calculate the uncertainty; only the value was entered.';

  @override
  String get modbusNoChannelForType =>
      'No Modbus register is set up for this measurement type on this instrument.';

  @override
  String get modbusChannelsTitle => 'Measured quantities and registers';

  @override
  String get modbusChannelsHelper =>
      'Set one register and unit per measurement type. Manual query, averaging and auto-logging read the register of the selected type.';

  @override
  String get modbusAddChannelButton => 'Add register';

  @override
  String get modbusDuplicateChannelType =>
      'This quantity already has a register. Only one register per type is allowed.';

  @override
  String get modbusChannelsRequired => 'Enter at least one Modbus register.';

  @override
  String get measurementErrorLabel => 'Uncertainty (±)';

  @override
  String get measurementErrorHelper =>
      'For an averaged measurement this is the standard uncertainty of the mean (1σ); it can also be entered by hand for manually entered values. It is included in the protocol.';

  @override
  String get measurementAveragedLabel => 'Averaged measurement';

  @override
  String get csvHeaderValueError => 'Uncertainty (±)';

  @override
  String get csvHeaderAveraging => 'Averaging (samples; s)';

  @override
  String get helpManualTitle => 'Help (user manual)';

  @override
  String get helpManualOpenError => 'The manual could not be opened.';

  @override
  String get appVersionLabel => 'Version';

  @override
  String get appUpdateTitle => 'New version available';

  @override
  String appUpdateAvailableMessage(String version) {
    return 'Version $version is available. Update the app for the latest fixes and features.';
  }

  @override
  String appUpdateRequiredMessage(String version) {
    return 'This version is no longer supported. Update to version $version to continue.';
  }

  @override
  String get appUpdateLater => 'Later';

  @override
  String get appUpdateNow => 'Update';

  @override
  String get rrRoleSurveyor => 'Surveyor';

  @override
  String get rrRoleVictim => 'Affected person / victim';

  @override
  String get rrTriageNone => 'Not triaged';

  @override
  String get rrTriageRed => 'Red – immediate care';

  @override
  String get rrTriageYellow => 'Yellow – delayed care';

  @override
  String get rrTriageGreen => 'Green – minor injury';

  @override
  String get rrTriageBlack => 'Black – deceased / no treatment';

  @override
  String get rrConditionInjury => 'Injury';

  @override
  String get rrConditionIllness => 'Illness';

  @override
  String get rrAffectedPrefix => 'Affected';

  @override
  String get rrEditStatusTooltip => 'Role, triage, injuries';

  @override
  String get rrRoleLabel => 'Role';

  @override
  String get rrTriageCategoryLabel => 'Triage category';

  @override
  String get rrInjuriesAndIllnesses => 'Injuries and illnesses';

  @override
  String get rrDescriptionHint => 'Description';

  @override
  String get rrAddItem => 'Add item';

  @override
  String get rrDeleteTooltip => 'Delete';

  @override
  String get rrMeteoSection => 'Meteorology (optional)';

  @override
  String get rrMetTemp => 'Air temperature (°C)';

  @override
  String get rrMetHumidity => 'Relative humidity (%)';

  @override
  String get rrMetPressure => 'Air pressure (hPa)';

  @override
  String get rrMetWind => 'Wind speed (m/s)';

  @override
  String get rrMetWindDir => 'Wind direction (°)';

  @override
  String get rrMetGust => 'Wind gust (m/s)';

  @override
  String get rrMetPrecipIntensity => 'Precipitation intensity (mm/h)';

  @override
  String get rrMetSolar => 'Solar radiation (W/m²)';

  @override
  String get rrMetCloud => 'Cloud cover (oktas, 0–8)';

  @override
  String get rrMetVisibility => 'Visibility (m)';

  @override
  String get rrMetSoil => 'Soil moisture (%)';

  @override
  String get rrMetAerosol => 'Aerosol concentration (µg/m³)';

  @override
  String get rrPrecipState => 'Precipitation state';

  @override
  String get rrPrecipNone => 'No precipitation';

  @override
  String get rrPrecipDrizzle => 'Drizzle';

  @override
  String get rrPrecipRain => 'Rain';

  @override
  String get rrPrecipSnow => 'Snow';

  @override
  String get rrPrecipSleet => 'Sleet';

  @override
  String get rrPrecipHail => 'Hail';

  @override
  String get rrMetOther => 'Other observation';

  @override
  String get rrGasSection => 'Gas measurement';

  @override
  String get rrAddGas => 'Add gas';

  @override
  String get rrGasSpecies => 'Compound';

  @override
  String get rrGasOther => 'Other';

  @override
  String get rrGasOtherName => 'Compound name';

  @override
  String get rrFormulaLabel => 'Formula';

  @override
  String get rrGasConcentration => 'Concentration';

  @override
  String get rrGasUnit => 'Unit';

  @override
  String get rrInvalidValue => 'Invalid value';

  @override
  String get rrGasAmmonia => 'Ammonia';

  @override
  String get rrGasBenzene => 'Benzene';

  @override
  String get rrGasPhosphine => 'Phosphine';

  @override
  String get rrGasPhosgene => 'Phosgene';

  @override
  String get rrGasHydrogen => 'Hydrogen';

  @override
  String get rrGasHydrogenCyanide => 'Hydrogen cyanide';

  @override
  String get rrGasVoc => 'Volatile organic compounds';

  @override
  String get rrGasSulfurDioxide => 'Sulfur dioxide';

  @override
  String get rrGasSulfurHexafluoride => 'Sulfur hexafluoride';

  @override
  String get rrGasHydrogenSulfide => 'Hydrogen sulfide';

  @override
  String get rrGasChlorine => 'Chlorine';

  @override
  String get rrGasMethane => 'Methane';

  @override
  String get rrGasMethanol => 'Methanol';

  @override
  String get rrGasMethylSalicylate => 'Methyl salicylate';

  @override
  String get rrGasNitricOxide => 'Nitric oxide';

  @override
  String get rrGasNitrogenDioxide => 'Nitrogen dioxide';

  @override
  String get rrGasNitrogenOxides => 'Nitrogen oxides';

  @override
  String get rrGasOxygen => 'Oxygen';

  @override
  String get rrGasOzone => 'Ozone';

  @override
  String get rrGasPropane => 'Propane';

  @override
  String get rrGasCarbonDioxide => 'Carbon dioxide';

  @override
  String get rrGasCarbonMonoxide => 'Carbon monoxide';

  @override
  String get rrGasToluene => 'Toluene';

  @override
  String get rrGasTributylPhosphate => 'Tributyl phosphate';

  @override
  String get measurementTypeMeteorology => 'Meteorology';

  @override
  String get measurementTypeGasMeasurement => 'Gas measurement';

  @override
  String get mapAreaButtonTooltip => 'Mark area';

  @override
  String get mapAreaListTooltip => 'Marked areas';

  @override
  String get mapAreaNewTitle => 'New area';

  @override
  String get mapAreaNameLabel => 'Name (e.g. Surveyed area)';

  @override
  String get mapAreaNameRequired => 'Enter the area name.';

  @override
  String get mapAreaShapeLabel => 'Shape';

  @override
  String get mapAreaPolygon => 'Polygon';

  @override
  String get mapAreaCircle => 'Circle';

  @override
  String get mapAreaColorLabel => 'Colour';

  @override
  String get mapAreaStartDrawing => 'Draw';

  @override
  String get mapAreaHintPolygon => 'Tap the corners, then press Done.';

  @override
  String get mapAreaHintCircle =>
      'Tap the centre, then a point on the edge to set the radius.';

  @override
  String get mapAreaMinPointsError => 'At least 3 corners are needed.';

  @override
  String get mapAreaCircleIncomplete => 'Mark both the centre and the radius.';

  @override
  String get mapAreaUndo => 'Undo';

  @override
  String get mapAreaDone => 'Done';

  @override
  String get mapAreaNoAreas => 'No marked areas.';

  @override
  String get mapAreaDeleteConfirm => 'Delete the selected area?';

  @override
  String get mapAreaDeleteTooltip => 'Delete area';

  @override
  String get unitConverterTitle => 'Unit converter';

  @override
  String get unitConverterCategoryLabel => 'Quantity';

  @override
  String get unitConverterValueLabel => 'Value';

  @override
  String get unitConverterFromLabel => 'Source unit';

  @override
  String get unitConverterMolarMassLabel => 'Molar mass (g/mol)';

  @override
  String get unitConverterMolarMassHint =>
      'Converting between mass and volume concentration needs the gas\'s molar mass, e.g. CO: 28.01. Calculated at 25 °C, 1 atm.';

  @override
  String get unitConverterNeedsMolarMass =>
      'Enter the molar mass to convert between mass and volume units.';

  @override
  String get unitConverterEnterValue => 'Enter a value.';

  @override
  String get unitConverterTapHint =>
      'Tap a row: the value is converted to that unit and it becomes the source unit.';

  @override
  String get unitConverterGasNote =>
      'The %LEL unit of gas concentration cannot be converted, because it depends on the gas\'s limit.';

  @override
  String get unitCatDose => 'Dose';

  @override
  String get unitCatDoseRate => 'Dose rate';

  @override
  String get unitCatActivity => 'Activity';

  @override
  String get unitCatActivityConcentration => 'Activity concentration';

  @override
  String get unitCatSurfaceContamination => 'Surface contamination';

  @override
  String get unitCatCountRate => 'Count rate';

  @override
  String get unitCatLength => 'Length';

  @override
  String get unitCatArea => 'Area';

  @override
  String get unitCatVolume => 'Volume';

  @override
  String get unitCatMass => 'Mass';

  @override
  String get unitCatTemperature => 'Temperature';

  @override
  String get unitCatPressure => 'Pressure';

  @override
  String get unitCatSpeed => 'Speed';

  @override
  String get unitCatTime => 'Time';

  @override
  String get unitCatIrradiance => 'Irradiance';

  @override
  String get unitCatRainRate => 'Precipitation rate';

  @override
  String get unitCatMassConcentration => 'Mass concentration (aerosol)';

  @override
  String get unitCatGasConcentration => 'Gas concentration';

  @override
  String get unitConverterGasPick => 'Select gas (fills in the molar mass)';

  @override
  String get decayCalcTitle => 'Decay calculator';

  @override
  String get decayCalcIsotope => 'Isotope';

  @override
  String get decayCalcCustom => 'Other (custom half-life)';

  @override
  String get decayCalcHalfLife => 'Half-life';

  @override
  String get decayCalcInitialActivity => 'Initial activity';

  @override
  String get decayCalcElapsed => 'Elapsed time';

  @override
  String get decayCalcTargetActivity => 'Target activity';

  @override
  String get decayCalcModeForward => 'Activity after time t';

  @override
  String get decayCalcModeBackward => 'Time to target activity';

  @override
  String get decayCalcDistance => 'Distance (m, optional)';

  @override
  String get decayCalcResultActivity => 'Activity';

  @override
  String get decayCalcResultRemaining => 'Remaining fraction';

  @override
  String get decayCalcResultHalfLives => 'Number of half-lives';

  @override
  String get decayCalcResultDoseRate => 'Dose rate at the distance';

  @override
  String get decayCalcResultTime => 'Required time';

  @override
  String get decayCalcErrorTarget =>
      'The target activity must be positive and lower than the initial activity.';

  @override
  String get decayCalcNeedsInput => 'Enter the numbers.';

  @override
  String get decayCalcNoHalfLife => 'Enter the half-life.';

  @override
  String get decayCalcNote =>
      'Pure exponential decay; daughter nuclides and other radiation are not included.';

  @override
  String get doseLimitTitle => 'Annual dose limit';

  @override
  String get doseLimitCategoryOccupational => 'Occupational';

  @override
  String get doseLimitCategoryPublic => 'Public';

  @override
  String get doseLimitSourceOah => 'OAH decree 2/2022 (IV. 29.)';

  @override
  String get doseLimitSourceIaea => 'IAEA GSR Part 3';

  @override
  String get doseLimitUsedLabel => 'used';

  @override
  String get doseLimitStatusOk => 'within limit';

  @override
  String get doseLimitStatusWarning => 'warning level reached';

  @override
  String get doseLimitStatusExceeded => 'limit exceeded';

  @override
  String get doseLimitNote =>
      'Single-year check; the IAEA five-year averaging is not applied.';

  @override
  String get displayUnitsHint =>
      'The display and the protocol use these units. Data exports (CSV, ZIP) and backups always keep the stored units.';

  @override
  String get displayDoseUnitLabel => 'Personal dose unit';

  @override
  String get displayDoseAutoOption => 'Automatic (µSv, mSv above 1 mSv)';

  @override
  String get displaySurfaceUnitLabel => 'Surface contamination unit';

  @override
  String get displayTemperatureUnitLabel => 'Temperature unit';

  @override
  String get displayPressureUnitLabel => 'Pressure unit';

  @override
  String get displayWindUnitLabel => 'Wind speed unit';

  @override
  String get protoTitle => 'Field radiation survey report';

  @override
  String get protoCompany => 'Company';

  @override
  String get protoSurveyName => 'Survey name';

  @override
  String get protoLocation => 'Location';

  @override
  String get protoStarted => 'Survey started';

  @override
  String get protoClosed => 'Survey closed';

  @override
  String get protoNotes => 'Notes';

  @override
  String get protoOngoing => 'ongoing';

  @override
  String get protoDate => 'Date';

  @override
  String get protoSignature => 'Signature';

  @override
  String get protoSurveyedBy => 'Surveyed by';

  @override
  String get protoColon => ': ';

  @override
  String get protoDecimalSep => '.';

  @override
  String get protoDateTimeFormat => 'yyyy-MM-dd HH:mm';

  @override
  String get protoDateFormat => 'yyyy-MM-dd';

  @override
  String get protoPointsHeading => 'Measurement points';

  @override
  String get protoSourceHeading => 'Source analysis';

  @override
  String get protoNoSourcePoints =>
      'No measurement point with an assigned source or activity estimate.';

  @override
  String get protoSourceNote =>
      'Only measurement points with an assigned source or activity estimate are listed. Calculated values are for information only.';

  @override
  String get protoDosimeterHeading => 'Dosimeters';

  @override
  String get protoVictimsHeading => 'Affected persons (casualties)';

  @override
  String get protoAreasHeading => 'Marked areas';

  @override
  String get protoMeteoHeading => 'Meteorology';

  @override
  String get protoGasHeading => 'Gas measurement';

  @override
  String get protoPhotosHeading => 'Photos';

  @override
  String get protoScreenshotsHeading => 'Screenshots';

  @override
  String get protoPhotoUnreadable => '(photo cannot be read)';

  @override
  String get protoNoDosimeter => 'No dosimeter recorded';

  @override
  String get protoYes => 'yes';

  @override
  String get protoNo => 'no';

  @override
  String get protoColType => 'Type';

  @override
  String get protoColValue => 'Value';

  @override
  String get protoColUnit => 'Unit';

  @override
  String protoColDistance(String unit) {
    return 'Distance from source ($unit)';
  }

  @override
  String get protoColInstrument => 'Instrument';

  @override
  String get protoColGps => 'GPS coordinates';

  @override
  String protoColGpsAccuracy(String unit) {
    return 'GPS accuracy ($unit)';
  }

  @override
  String get protoColTime => 'Time';

  @override
  String get protoColPhoto => 'Photo file';

  @override
  String get protoColEstActivity => 'Estimated activity (from measurement)';

  @override
  String get protoColAttached => 'Assigned source(s)';

  @override
  String get protoColCalcTotal => 'Calculated dose rate';

  @override
  String get protoColMeasured => 'Measured dose rate';

  @override
  String get protoColDiff => 'Deviation';

  @override
  String get protoColIdentifier => 'Identifier';

  @override
  String get protoColWearer => 'Wearer';

  @override
  String get protoColReading => 'Reading (start → end)';

  @override
  String get protoColDose => 'Dose';

  @override
  String get protoColCounted => 'Counted';

  @override
  String get protoColFormula => 'Formula';

  @override
  String get protoColName => 'Name';

  @override
  String get protoColTriage => 'Triage';

  @override
  String get protoColInjuries => 'Injuries';

  @override
  String get protoColIllnesses => 'Illnesses';

  @override
  String get protoColAreaName => 'Area name';

  @override
  String get protoColShape => 'Shape';

  @override
  String get protoColGeometry => 'Geometry';

  @override
  String get protoColAreaSize => 'Area (m²)';

  @override
  String protoColTemp(String unit) {
    return 'Temp. ($unit)';
  }

  @override
  String get protoColHumidity => 'Humidity (%)';

  @override
  String protoColPressure(String unit) {
    return 'Pressure ($unit)';
  }

  @override
  String protoColWind(String unit) {
    return 'Wind ($unit)';
  }

  @override
  String get protoColWindDir => 'Wind direction (°)';

  @override
  String protoColGust(String unit) {
    return 'Gust ($unit)';
  }

  @override
  String get protoColPrecip => 'Precipitation';

  @override
  String get protoColPrecipIntensity => 'Precip. rate (mm/h)';

  @override
  String get protoColSolar => 'Solar radiation (W/m²)';

  @override
  String get protoColCloud => 'Cloud cover (oktas)';

  @override
  String get protoColVisibility => 'Visibility (m)';

  @override
  String get protoColSoil => 'Soil moisture (%)';

  @override
  String get protoColAerosol => 'Aerosol (µg/m³)';

  @override
  String get protoColOther => 'Other';

  @override
  String get protoShapePolygon => 'Polygon';

  @override
  String get protoShapeCircle => 'Circle';

  @override
  String protoCornerPoints(String count) {
    return '$count corner points';
  }

  @override
  String protoCenterRadius(String lat, String lon, String radius) {
    return 'centre: $lat, $lon; radius: $radius m';
  }

  @override
  String protoPersonDose(String name, String total) {
    return '$name (dose: $total)';
  }

  @override
  String protoPersonDoseBreakdown(String name, String total, String breakdown) {
    return '$name (dose: $total – $breakdown)';
  }

  @override
  String protoDoseSession(String dose) {
    return 'survey $dose';
  }

  @override
  String protoDoseDosimeter(String dose) {
    return 'dosimeter $dose';
  }

  @override
  String protoInstrumentWithSerial(String name, String serial) {
    return '$name (S/N: $serial)';
  }

  @override
  String protoCalibValidUntil(String date) {
    return 'valid until $date';
  }

  @override
  String protoCalibCertificate(String number) {
    return 'certificate: $number';
  }

  @override
  String get protoCalibExpiredAtMeasure => ' – EXPIRED at time of measurement';

  @override
  String protoCalibFallback(String date) {
    return 'Calibration valid until $date';
  }

  @override
  String get protoUnshielded => 'unshielded';

  @override
  String protoShieldedActivity(String activity) {
    return 'shielded: $activity';
  }

  @override
  String protoInputData(String measured, String distance) {
    return 'Input data: measured $measured, distance $distance';
  }

  @override
  String get protoShieldingInline => 'shielding';

  @override
  String protoTransmission(String value) {
    return 'transmission T = $value';
  }

  @override
  String protoNuclideIdPrefix(String text) {
    return 'Nuclide identification: $text';
  }

  @override
  String get protoShotMap => 'Map';

  @override
  String get protoShotList => 'Point list';

  @override
  String protoPhotoCaption(
    String index,
    String type,
    String location,
    String time,
  ) {
    return 'Point $index · $type · $location · $time';
  }

  @override
  String get mapMeasureTooltip => 'Distance measurement';

  @override
  String get mapMeasureHint =>
      'Tap two points to draw a line. Tap a line’s label to select it, then change its colour or delete it.';

  @override
  String get mapMeasureClear => 'Delete all';

  @override
  String get mapMeasureDeleteSelected => 'Delete selected';

  @override
  String get measurementTypeActivity => 'Activity';

  @override
  String get measurementTypeActivityConcentration => 'Activity concentration';

  @override
  String get measurementTypeSpectrum => 'Spectrum';

  @override
  String get spectrumKindLabel => 'Spectrum type';

  @override
  String get spectrumKindAlpha => 'Alpha';

  @override
  String get spectrumKindBeta => 'Beta';

  @override
  String get spectrumKindGamma => 'Gamma';

  @override
  String get spectrumFileButton => 'Select spectrum file (N42)';

  @override
  String get spectrumFileChangeButton => 'Replace spectrum file';

  @override
  String get spectrumFileRequiredError =>
      'Select a spectrum file (N42) or take a photo of the spectrum.';

  @override
  String get spectrumParseError =>
      'The file cannot be read as an N42 spectrum (compressed or malformed).';

  @override
  String get spectrumLogScaleLabel => 'Logarithmic scale';

  @override
  String get spectrumChannelAxis => 'Channel';

  @override
  String get spectrumEnergyAxis => 'Energy';

  @override
  String spectrumSummaryText(
    String kind,
    String channels,
    String liveTime,
    String counts,
  ) {
    return '$kind · $channels channels · live time $liveTime · $counts counts';
  }

  @override
  String get spectrumNoFileLabel => 'No spectrum file';

  @override
  String get basisKindLabel => 'Sample basis';

  @override
  String get basisMass => 'Mass';

  @override
  String get basisVolume => 'Volume';

  @override
  String get basisArea => 'Area';

  @override
  String get basisAmountLabel => 'Sample quantity';

  @override
  String get concentrationCalcTitle =>
      'Calculate concentration from total activity';

  @override
  String get concentrationTotalActivityLabel => 'Total activity';

  @override
  String get concentrationCalcButton => 'Calculate into field';

  @override
  String get concentrationCalcError =>
      'Enter a valid total activity and a positive sample quantity.';

  @override
  String protoSpectrumCaption(String idx, String kind, String location) {
    return 'Spectrum #$idx ($kind): $location';
  }

  @override
  String protoSpectrumFile(String name) {
    return 'Spectrum file: $name';
  }

  @override
  String get spectrumKindNeutron => 'Neutron';

  @override
  String get basisMassSettingLabel => 'Default mass unit (concentration)';

  @override
  String get basisVolumeSettingLabel => 'Default volume unit (concentration)';

  @override
  String get basisAreaSettingLabel => 'Default area unit (concentration)';

  @override
  String get spectrumChooseTitle =>
      'The file contains several spectra – choose one';

  @override
  String get csvHeaderBasis => 'Sample (quantity and unit)';

  @override
  String get csvHeaderSpectrum =>
      'Spectrum (type; channels; live time; counts)';

  @override
  String get measurementTypeCountRate => 'Count rate';

  @override
  String get radiationAlpha => 'Alpha';

  @override
  String get radiationBeta => 'Beta';

  @override
  String get radiationGamma => 'Gamma';

  @override
  String get radiationNeutron => 'Neutron';

  @override
  String get radiationKindLabel => 'Radiation type';

  @override
  String get doseQuantityLabel => 'Quantity';

  @override
  String get doseQuantityH10 => 'Ambient dose equivalent rate (H*(10))';

  @override
  String get doseQuantityHp => 'Personal dose equivalent rate (Hp(d))';

  @override
  String get doseQuantityHprime =>
      'Directional dose equivalent rate (H\'(d,Ω))';

  @override
  String get doseQuantityKerma => 'Air kerma rate (K)';

  @override
  String get doseDepthLabel => 'Depth (d, mm)';

  @override
  String get csvHeaderRadiation => 'Radiation';

  @override
  String get csvHeaderQuantity => 'Quantity (dose)';

  @override
  String get surveyPurposeLabel => 'Survey purpose';

  @override
  String get surveyPurposeGeneral => 'General (no purpose)';

  @override
  String get purposeWaste => 'Waste survey';

  @override
  String get purposeEnvironmental => 'Environmental measurement';

  @override
  String get purposeAccident => 'Accident site investigation';

  @override
  String get purposeSampling => 'Sample collection';

  @override
  String get protocolFieldsTooltip => 'Protocol fields';

  @override
  String get protocolFieldsTitle => 'Protocol fields';

  @override
  String get protocolFieldsWasteSection => 'Waste package data';

  @override
  String get protocolFieldsCustomSection => 'Custom fields';

  @override
  String get addCustomFieldButton => 'Add field';

  @override
  String get customFieldNameLabel => 'Field name';

  @override
  String get customFieldValueLabel => 'Value';

  @override
  String get registryClassificationTitle => 'Registry total';

  @override
  String get sourceNotifyLabel => 'Expiry reminder for this source';

  @override
  String get activityUnknownCalcWarning =>
      'The activity or reference date is unknown, so no calculated dose rate is shown.';

  @override
  String get surveyClassEmpty =>
      'This survey has no sources. Assign a source to a measurement point, or add it as a found source.';

  @override
  String get surveyClassNoRSum =>
      'No calculable R: no source is included, or none has a known activity and nuclide.';

  @override
  String get surveyClassLowerBound =>
      'Incomplete data: the category is only a lower estimate. Missing sources may require a stricter level.';

  @override
  String get surveyClassIncompleteSource =>
      'Incomplete data: no activity or nuclide, so it is not counted in the total.';

  @override
  String get surveyClassCalcDate => 'Calculation date';

  @override
  String get surveyClassCalcDateDefault => 'Default: survey start';

  @override
  String get surveyClassIncluded => 'Included in the survey classification';

  @override
  String get foundSourceButton => 'Add found source';

  @override
  String get foundSourceTitle => 'Found source';

  @override
  String get foundSourceNuclideLabel => 'Nuclide';

  @override
  String get foundSourceActivityLabel => 'Activity';

  @override
  String get foundSourceOriginLabel => 'Origin';

  @override
  String get foundSourceAddNuclide => 'Add nuclide';

  @override
  String get foundSourceUnknownHint =>
      'If the activity or composition is unknown, leave it empty. Such a source is not counted in the classification total, only flagged.';

  @override
  String get foundSourceOriginMeasurement => 'Estimated from dose rate';

  @override
  String get foundSourceOriginShielded => 'From dose rate, shielding-corrected';

  @override
  String get foundSourceOriginSpectrum => 'From spectrum';

  @override
  String get foundSourceOriginManual => 'Manual';

  @override
  String get foundSourceNuclideRequiredError =>
      'Enter the nuclide name or remove the row.';

  @override
  String get foundSourceNoDistanceError =>
      'Enter the distance from the source.';

  @override
  String get removeFieldTooltip => 'Remove field';

  @override
  String get protocolFieldPackageId => 'Package ID';

  @override
  String get protocolFieldMassKg => 'Mass (kg)';

  @override
  String get protocolFieldOrigin => 'Origin (building, room)';

  @override
  String get protocolFieldHalfLife => 'Half-life category';

  @override
  String get protocolFieldContainer => 'Packaging';

  @override
  String get protocolFieldStorage => 'Storage location';

  @override
  String get protocolFieldBetaWork => 'Beta-isotope work';

  @override
  String get protocolFieldWipeResult => 'Wipe sample result';

  @override
  String get protocolFieldWasteCategory => 'Classification (VLLW / LLW / ILW)';

  @override
  String get protocolFieldMeasuredBy => 'Measured by';

  @override
  String get halfLifeVeryShort => 'Very short (< 65 days)';

  @override
  String get halfLifeShortMedium => 'Short–medium (≤ 30 years)';

  @override
  String get halfLifeLong => 'Long (> 30 years)';

  @override
  String get answerYes => 'Yes';

  @override
  String get answerNo => 'No';

  @override
  String get protoFieldsHeading => 'Additional data';

  @override
  String get protoFieldsColField => 'Field';

  @override
  String get protoFieldsColValue => 'Value';

  @override
  String get wasteLimitLabel => 'Air kerma limit (10 cm, 10 mGy/h)';

  @override
  String get wasteLimitNoKerma =>
      'No air kerma (K) measurement, limit cannot be checked';

  @override
  String get wasteLimitNoValidPoint =>
      'No air kerma point measured at 10 cm or closer';

  @override
  String get wasteLimitMaxPrefix => 'maximum';

  @override
  String get wasteLimitOk => 'compliant';

  @override
  String get wasteLimitExceeded => 'not compliant';

  @override
  String get wasteLimitOtherNote => 'H*(10)/Hp points are not compared';

  @override
  String get wasteIsotopesLabel => 'Nuclides';

  @override
  String get wasteNoIsotopes => 'No nuclide entered';

  @override
  String get wasteIsotopeRowLabel => 'Nuclide';

  @override
  String get wasteHalfLifeLe30 => 'T½ ≤ 30 years';

  @override
  String get wasteHalfLifeGt30 => 'T½ > 30 years';

  @override
  String get wasteSLabel => 'S value (Σ AK_i / SMEAK_i)';

  @override
  String get wasteSNotComputable =>
      'not computable (missing mass, activity or SMEAK value)';

  @override
  String get wasteCategoryLabel => 'Classification (indicative)';

  @override
  String get isotopesSectionTitle => 'Nuclides and activity';

  @override
  String get isotopeNameLabel => 'Nuclide (e.g. Co-60)';

  @override
  String get isotopeActivityLabel => 'Activity (Bq)';

  @override
  String get isotopeHalfLifeLabel => 'Half-life';

  @override
  String get addIsotopeButton => 'Add nuclide';

  @override
  String get removeIsotopeTooltip => 'Remove nuclide';

  @override
  String get purposeDecommissioning => 'Decommissioning (end of supervision)';

  @override
  String get protocolFieldsDecomSection => 'Decommissioning data';

  @override
  String get decomLimitLabel =>
      'Ambient dose equivalent limit (10 cm, 1 µSv/h)';

  @override
  String get decomLimitNoH10 =>
      'No H*(10) measurement, limit cannot be checked';

  @override
  String get decomLimitNoValidPoint =>
      'No H*(10) point measured at 10 cm or closer';

  @override
  String get decomLimitOtherNote =>
      'points of other quantities are not compared';

  @override
  String get decomSurfaceLabel => 'Surface contamination (3.1–3.3)';

  @override
  String get decomSurfaceMaxPrefix => 'maximum measured value';

  @override
  String get decomSurfaceReview =>
      'assessment required (limits depend on fixed/non-fixed contamination and radiation type)';

  @override
  String get decomSurfaceNone => 'no surface contamination measured (Bq/cm²)';

  @override
  String get decomWorkplaceName => 'Workplace name';

  @override
  String get decomWorkplaceAddress => 'Workplace address';

  @override
  String get decomUsePermit => 'Permit number for use of radioactive material';

  @override
  String get decomDeconPermit =>
      'Decontamination/dismantling permit number and holder';

  @override
  String get decomUseEndDate => 'Date of end of use of radioactive material';

  @override
  String get decomWorkplaceDescription =>
      'Workplace description (layout, surface quality, extraction hoods, waste water collectors)';

  @override
  String get decomDeconMethod =>
      'Decontamination method and initial surface contamination';

  @override
  String get decomDismantledEquipment =>
      'Dismantled equipment: name and quantity';

  @override
  String get decomWasteRemoved =>
      'Radioactive waste: type, activity, quantity, copy of receipt record';

  @override
  String get decomReleasedMaterials =>
      'Released materials: type, activity, quantity, release permit or notification number, copy of receipt record';

  @override
  String get decomTransferredMaterials =>
      'Radioactive materials transferred to another licensee: type, activity, quantity, copy of transfer record';

  @override
  String get decomSurfaceMethod => 'Surface contamination measurement method';

  @override
  String get decomSurfaceInstruments =>
      'Surface contamination instruments: type, sensitivity, calibration number and validity';

  @override
  String get decomDoseInstruments =>
      'Dose equivalent rate instruments: type, calibration number and validity';

  @override
  String get decomSoilMethod =>
      'Structural materials, walls, floor, soil: measurement method and sampling locations';

  @override
  String get decomMeasuringOrg => 'Name of the measuring organisation';

  @override
  String get decomMeasurers =>
      'Job title, professional and radiation protection qualification of measurers and evaluators';

  @override
  String get decomSummary =>
      'Summary assessment of the radiation conditions at the workplace';

  @override
  String get decomAssessor =>
      'Assessor\'s professional and radiation protection qualification, expert licence number';

  @override
  String get decomNoSources =>
      'No radioactive source or waste present at the workplace (3.7)';

  @override
  String get decomResidualMaterials =>
      'Activity concentration of materials remaining at the workplace (3.8)';

  @override
  String get wasteShortLived => 'short-lived';

  @override
  String get wasteLongLived => 'long-lived';

  @override
  String get planGpsFailed => 'Could not get a GPS position.';

  @override
  String get planCoordDialogTitle => 'Anchor point coordinates';

  @override
  String get planLatLabel => 'Latitude';

  @override
  String get planLonLabel => 'Longitude';

  @override
  String get planInvalidValue => 'Invalid value.';

  @override
  String get planDistanceLabel => 'Real distance A–B (m)';

  @override
  String get planCalibrationTitle => 'Calibrate floor plan';

  @override
  String get planCalibrationHint =>
      '1. Mark point A (where you take the GPS fix), 2. mark point B, 3. enter the real distance between them in metres.';

  @override
  String get planPointA => 'Point A';

  @override
  String get planPointB => 'Point B';

  @override
  String get planGpsAtAButton => 'GPS at point A';

  @override
  String get planManualCoordButton => 'Enter coordinates';

  @override
  String get planDistanceButton => 'A–B distance';

  @override
  String get planSaveButton => 'Save calibration';

  @override
  String get surveyMapModeOnline => 'Online map';

  @override
  String get surveyMapModePlan => 'Offline floor plan';

  @override
  String get planImageUnreadable => 'The floor plan could not be read.';

  @override
  String get planSourceImage => 'Uploaded image';

  @override
  String get planSourceGenerated => 'Generated background';

  @override
  String get planBgWidthLabel => 'Width (m)';

  @override
  String get planBgHeightLabel => 'Height (m)';

  @override
  String get planBgColorLabel => 'Background colour';

  @override
  String get planColorWhite => 'White';

  @override
  String get planColorLightGrey => 'Light grey';

  @override
  String get planColorCream => 'Cream';

  @override
  String get planColorLightBlue => 'Light blue';

  @override
  String get planColorLightGreen => 'Light green';

  @override
  String get planCalibrationHintGenerated =>
      'Mark point A on the plan (where you take the GPS fix), then record its GPS coordinates.';

  @override
  String get planLocalModeSwitch => 'No GPS (local coordinates)';

  @override
  String get planLocalModeHint =>
      'No GPS: point positions are stored in metres (X/Y) inside the plan. The scale comes from the measured distance or the generated sheet.';

  @override
  String get planAccuracyLabel => 'Accuracy';

  @override
  String get planLocalCoordLabel => 'Local coordinates';

  @override
  String get mapPlaceSourceTooltip => 'Place source';

  @override
  String get mapPlaceSourceCancelTooltip => 'Cancel placement';

  @override
  String get mapPlaceSourceTitle => 'Choose a source';

  @override
  String get mapPlaceSourceHint => 'Tap the map where the source is.';

  @override
  String get mapNoSources => 'No sources in the central list.';

  @override
  String get mapSourceRelocate => 'Move';

  @override
  String get mapSourceClearPosition => 'Clear position';

  @override
  String get mapSourceDialogClose => 'Close';

  @override
  String get surveyFilterActive => 'Active';

  @override
  String get surveyFilterOpen => 'Open';

  @override
  String get surveyFilterClosed => 'Closed';

  @override
  String get surveyFilterArchived => 'Archived';

  @override
  String get surveyTimeAll => 'Any time';

  @override
  String get surveyTimeLast7 => 'Last 7 days';

  @override
  String get surveyTimeLast30 => 'Last 30 days';

  @override
  String get surveyTimeThisYear => 'This year';

  @override
  String get surveyTimeCustom => 'Custom range…';

  @override
  String get surveySortTimeNewest => 'Date: newest first';

  @override
  String get surveySortTimeOldest => 'Date: oldest first';

  @override
  String get surveySortNameAsc => 'Name: A–Z';

  @override
  String get surveySortNameDesc => 'Name: Z–A';

  @override
  String get surveyArchiveAction => 'Archive';

  @override
  String get surveyArchiveConfirmTitle => 'Archive this survey?';

  @override
  String get surveyArchiveConfirmMessage =>
      'An archived survey no longer appears in the default list. Its data stays unchanged, and archiving can be undone at any time.';

  @override
  String get surveyUnarchiveAction => 'Restore from archive';

  @override
  String get measurementFilterAllKinds => 'All types';

  @override
  String get measurementFilterSourceOnly => 'Source positions only';

  @override
  String get measurementSortValueHighest => 'Value: highest first';

  @override
  String get measurementSortValueLowest => 'Value: lowest first';

  @override
  String get measurementCountShown => 'Results';

  @override
  String get sourceOnMapListLabel => 'Source on map';

  @override
  String get protoPlanHeading => 'Floor plan';

  @override
  String get protoPlanCaption =>
      'Floor plan with measurement points (number) and sources placed on the map (identifier)';

  @override
  String get protoSourcesOnMapHeading => 'Sources placed on the map';

  @override
  String get protoColPosition => 'Position';

  @override
  String get measurementTypeChemical => 'Chemical substance';

  @override
  String get rrAddChemical => 'Add chemical substance';

  @override
  String get rrChemicalSpecies => 'Chemical substance';

  @override
  String get physicalStateLabel => 'Physical state';

  @override
  String get physStateGas => 'Gas';

  @override
  String get physStateLiquid => 'Liquid';

  @override
  String get physStateSolid => 'Solid';

  @override
  String get physStateAerosol => 'Aerosol';

  @override
  String get sampleAnalysisTitle => 'Sample analyses';

  @override
  String get sampleAnalysisAddButton => 'Add analysis';

  @override
  String get sampleAnalysisEmpty => 'No analyses for this sample yet.';

  @override
  String get sampleAnalysisTooltip => 'Analyses';

  @override
  String get analysisMethodLabel => 'Method';

  @override
  String get analysisMethodOther => 'Other';

  @override
  String get analysisInstrumentLabel => 'Instrument';

  @override
  String get analysisPerformedAtLabel => 'Analysis time';

  @override
  String get analysisOperatorLabel => 'Operator';

  @override
  String get analysisResultLabel => 'Result / identification';

  @override
  String get analysisNotesLabel => 'Notes';

  @override
  String get analysisAttachFile => 'Attach file';

  @override
  String get analysisFileLabel => 'Attached file';

  @override
  String get analysisDeleteConfirm =>
      'Delete this analysis? The attached file will be deleted too.';

  @override
  String get rrUnitMode => 'Type';

  @override
  String get rrUnitRatio => 'Ratio';

  @override
  String get rrUnitMassPerBasis => 'Mass / basis';

  @override
  String get rrUnitMass => 'Mass';

  @override
  String get rrUnitBasis => 'Basis';

  @override
  String get measurementTypeBiological => 'Biological material';

  @override
  String get rrAddBioAgent => 'Add biological material';

  @override
  String get rrBioAgentName => 'Name';

  @override
  String get rrBioKindLabel => 'Type';

  @override
  String get rrBioQuantityLabel => 'Quantity (free text)';

  @override
  String get bioKindBacterium => 'Bacterium';

  @override
  String get bioKindVirus => 'Virus';

  @override
  String get bioKindToxin => 'Toxin';

  @override
  String get bioKindFungus => 'Fungus';

  @override
  String get bioKindOther => 'Other';

  @override
  String get pcrTargetLabel => 'Target (gene, organism)';

  @override
  String get pcrOutcomeLabel => 'PCR result';

  @override
  String get pcrCtLabel => 'Ct value';

  @override
  String get pcrOutcomePositive => 'Positive';

  @override
  String get pcrOutcomeNegative => 'Negative';

  @override
  String get pcrOutcomeInvalid => 'Invalid';

  @override
  String get protoBioHeading => 'Biological materials';

  @override
  String get protoSampleAnalysesHeading => 'Sample analyses';

  @override
  String get victimDetailsTooltip => 'Injured person details and body map';

  @override
  String get victimDetailsTitle => 'Injured person';

  @override
  String get victimSexLabel => 'Sex';

  @override
  String get victimSexFemale => 'Female';

  @override
  String get victimSexMale => 'Male';

  @override
  String get victimSexUnknown => 'Unknown';

  @override
  String get victimAgeLabel => 'Age (years)';

  @override
  String get victimWeightLabel => 'Weight (kg, approx.)';

  @override
  String get victimPhantomFront => 'Front view';

  @override
  String get victimPhantomBack => 'Back view';

  @override
  String get victimPhantomHint =>
      'Tap the figure to add a marker, tap a marker to edit it.';

  @override
  String get victimMarkerTitleNew => 'New marker';

  @override
  String get victimMarkerTitleEdit => 'Edit marker';

  @override
  String get victimMarkerKindLabel => 'Marker type';

  @override
  String get victimMarkerKindInjury => 'Injury';

  @override
  String get victimMarkerKindContamination => 'Contamination';

  @override
  String get victimMarkerIsotopeLabel => 'Isotope';

  @override
  String get victimMarkerNoteLabel => 'Note (e.g. burn, fracture)';

  @override
  String get victimMarkerDelete => 'Delete marker';

  @override
  String get victimMarkersHeading => 'Markers';

  @override
  String get victimNoMarkers => 'No markers yet.';

  @override
  String get protoHandoverHeading => 'Hospital handover data';

  @override
  String get protoColContamination => 'Contamination (isotope)';

  @override
  String get protoColInjuryLocations => 'Injury location';

  @override
  String get victimMarkerChemicalLabel => 'Chemical contaminant';

  @override
  String get victimMarkerBioLabel => 'Biological contaminant';

  @override
  String get victimContaminantHeading => 'Contamination (optional)';

  @override
  String get victimHeightLabel => 'Height (cm)';

  @override
  String get personPhysicalHeading => 'Physical data (for injured persons)';

  @override
  String get victimPersonDataHeading => 'Personal data';

  @override
  String get victimPersonDataHint =>
      'Sex, age, weight and height are edited in the person record.';

  @override
  String get personIdentifierLabel => 'Identifier';

  @override
  String get personAddressLabel => 'Address';

  @override
  String get lastUsedRoleLabel => 'Last used';

  @override
  String get personPatientSheetsHeading => 'Patient sheets';

  @override
  String get personPatientSheetsEmpty => 'No patient sheets yet.';

  @override
  String get protoIdentityHeading => 'Identifiers of persons';

  @override
  String get protoPhantomHeading => 'Body map';

  @override
  String get btnSectionTitle => 'Bluetooth buttons';

  @override
  String get btnEnabledLabel => 'Bluetooth button control';

  @override
  String get btnEnabledHelp =>
      'A Bluetooth media-button remote (play, next, previous) and a keyboard or page-turner remote send commands to the app. They only work while the app is in the foreground. On iPhone, the volume buttons cannot be used.';

  @override
  String get btnKeyboardSectionTitle => 'Keyboard / page-turner remote';

  @override
  String get btnKeyboardHelp =>
      'Add a key by pressing it on the remote. Each learned key runs one command. Play, next and previous are set in the buttons above.';

  @override
  String get btnKeyboardAdd => 'Add key';

  @override
  String get btnKeyboardLearnTitle => 'Press a key on the remote';

  @override
  String get btnKeyboardLearnBody =>
      'Waiting for a key press. Tap Cancel to stop.';

  @override
  String get btnKeyboardEmpty => 'No keys added yet.';

  @override
  String get pointSavedMessage => 'Measurement saved';

  @override
  String get cameraUnavailableError =>
      'The camera is not available. Check the camera permission.';

  @override
  String get saveValidationError => 'Some fields are missing or invalid.';

  @override
  String get keepScreenOnLabel => 'Keep screen on';

  @override
  String get keepScreenOnHelp =>
      'While the app is open, the screen does not turn off. Uses more battery.';

  @override
  String get btnKeyVolumeUp => 'Volume up';

  @override
  String get btnKeyVolumeDown => 'Volume down';

  @override
  String get btnKeyPlay => 'Play / pause';

  @override
  String get btnKeyNext => 'Next button';

  @override
  String get btnKeyPrevious => 'Previous button';

  @override
  String get btnCommandNothing => 'None';

  @override
  String get btnCommandNewPoint => 'New measurement point';

  @override
  String get btnCommandTakePhoto => 'Take photo';

  @override
  String get btnCommandModbus => 'Query Modbus value';

  @override
  String get btnCommandSavePoint => 'Save measurement point';

  @override
  String get btnCommandSaveAndNew => 'Save and new point';

  @override
  String get btnCommandDiscard => 'Discard (without saving)';

  @override
  String get btnCommandNextType => 'Next measurement type';

  @override
  String get btnCommandPrevType => 'Previous measurement type';

  @override
  String get btnCommandAveraging => 'Start / finish Modbus averaging';

  @override
  String get btnCommandSourcePosition => 'Source position on/off';

  @override
  String get btnCommandToggleAutoLog => 'Start / stop automatic logging';

  @override
  String get discardConfirmHint => 'Press again within 3 seconds to discard';

  @override
  String get modbusChannelQuantityLabel => 'Quantity';

  @override
  String get modbusAverageRadiationOnly =>
      'Averaging is only available for radiation measurement types (dose rate, surface contamination, count rate).';

  @override
  String get autoLogSourcesTitle => 'Channels to record';

  @override
  String get autoLogSourcesHelper =>
      'Select which instrument values to record. Several instruments can be logged at once, e.g. CPS from one and gas concentration from another.';

  @override
  String get autoLogSelectChannel => 'Select at least one channel.';

  @override
  String get mapColorScaleTitle => 'Colored quantity';

  @override
  String get mapScaleRangeSettings => 'Color scale range';

  @override
  String get mapScaleAutomatic => 'Automatic';

  @override
  String get mapScaleManual => 'Manual';

  @override
  String get mapScaleMinimum => 'Lower bound';

  @override
  String get mapScaleMaximum => 'Upper bound';

  @override
  String get mapScaleInvalidNumber => 'Enter a valid number.';

  @override
  String get mapScaleInvalidRange =>
      'The upper bound must be greater than the lower bound.';

  @override
  String get mapScaleHideOutside => 'Hide points outside the range';

  @override
  String get mapScaleOutsideHint =>
      'When off, points outside the range are gray. They are always excluded from interpolation.';

  @override
  String get mapScaleOutsideLegend => 'Outside range';

  @override
  String get mapInterpolationTitle => 'Interpolation layer';

  @override
  String get mapInterpolationSubtitle =>
      'Estimated surface between the points (IDW). Not a measurement, only an estimate.';

  @override
  String get mapInterpolationLegend => 'Estimated (IDW)';

  @override
  String get mapNoScalableValues =>
      'There are no colorable numeric measurements in this survey.';

  @override
  String get mapToolsTooltip => 'Drawing and measuring';

  @override
  String get mapLayersTooltip => 'Layers';

  @override
  String get mapMeasureStopTooltip => 'Finish distance measurement';

  @override
  String get mapVisibilityTitle => 'Display';

  @override
  String get mapPointsLayerTitle => 'Measurement points';

  @override
  String get mapAreasLayerTitle => 'Areas';

  @override
  String get mapSourcesLayerTitle => 'Source positions';

  @override
  String get mapDistancesLayerTitle => 'Distances';

  @override
  String get mapToggleAllLabel => 'Toggle all';

  @override
  String get mapScaleGroupTypes => 'Measurement types';

  @override
  String get mapLineDeleteConfirm => 'Delete this measurement line?';

  @override
  String get mapLineDeleteTooltip => 'Delete measurement line';

  @override
  String get mapNoDistanceLines => 'No saved measurement lines.';

  @override
  String get personListFieldsTitle => 'Displayed details';

  @override
  String get personListFieldExpiry => 'Expiry dates';

  @override
  String get personListFieldContact => 'Phone and e-mail';

  @override
  String get personListFieldAnnualDose => 'Annual dose';

  @override
  String get personListFieldDoseBreakdown => 'Dose by source';

  @override
  String get personListFieldLimit => 'Dose limit usage';

  @override
  String get personListFieldLastStatus => 'Last status';

  @override
  String get personFilterAll => 'All';

  @override
  String get personFilterExpired => 'Expired only';

  @override
  String get modbusToolTitle => 'Modbus helper';

  @override
  String get modbusToolEmpty =>
      'No registers yet. Add one with the \"New register\" button.';

  @override
  String get modbusToolAddRegister => 'New register';

  @override
  String get modbusToolEditRegister => 'Edit register';

  @override
  String get modbusToolReadAll => 'Read all';

  @override
  String get modbusToolRead => 'Read';

  @override
  String get modbusToolWrite => 'Write';

  @override
  String get modbusToolSend => 'Send';

  @override
  String get modbusToolNameLabel => 'Name';

  @override
  String get modbusToolKindLabel => 'Type';

  @override
  String get modbusToolAddressLabel => 'Address';

  @override
  String get modbusToolAddressHint =>
      'Zero-based protocol address, hex also accepted (0x10)';

  @override
  String get modbusToolDataTypeLabel => 'Data type';

  @override
  String get modbusToolByteOrderLabel => 'Byte order';

  @override
  String get modbusToolScaleLabel => 'Scale';

  @override
  String get modbusToolScaleHint => 'Displayed value = raw value × scale';

  @override
  String get modbusToolNoteHint => 'e.g. 0 = 2400, 1 = 4800, 2 = 9600';

  @override
  String get modbusToolInvalidAddress => 'Whole number between 0 and 65535';

  @override
  String get modbusToolInvalidValue => 'Invalid or out-of-range value';

  @override
  String get modbusToolValueLabel => 'New value';

  @override
  String get modbusToolWriteWarning =>
      'The command is sent to the instrument immediately. Changing communication parameters (baud rate, parity, Modbus ID) may drop the connection.';

  @override
  String modbusToolWriteOk(String name) {
    return 'Written: $name';
  }

  @override
  String modbusToolWriteError(String code) {
    return 'Modbus error while writing: $code';
  }

  @override
  String get modbusToolNotRead => 'Not read yet';

  @override
  String get modbusToolOn => 'ON';

  @override
  String get modbusToolOff => 'OFF';

  @override
  String get modbusToolExport => 'Save to file';

  @override
  String get modbusToolImport => 'Load from file';

  @override
  String get modbusToolCopyFrom => 'Copy from another instrument';

  @override
  String get modbusToolImportModeTitle =>
      'What to do with the existing registers?';

  @override
  String get modbusToolImportAppend => 'Add to existing';

  @override
  String get modbusToolImportReplace => 'Replace existing';

  @override
  String modbusToolImported(int count) {
    return '$count registers added';
  }

  @override
  String get modbusToolImportInvalid =>
      'The file contains no Modbus registers.';

  @override
  String get modbusToolNoOtherSource =>
      'No other instrument has saved registers.';

  @override
  String get modbusToolPollTitle => 'Timed polling';

  @override
  String get modbusToolPollInterval => 'Interval (s)';

  @override
  String get modbusToolPollStart => 'Start';

  @override
  String get modbusToolPollStop => 'Stop';

  @override
  String modbusToolPollSamples(int count) {
    return '$count polls';
  }

  @override
  String get modbusToolPollSave => 'Save polls';

  @override
  String get modbusToolPollSelectHint => 'Tick the rows to poll.';

  @override
  String get modbusToolTimeColumn => 'Time';

  @override
  String get pingButton => 'Ping';

  @override
  String pingOkResult(int ms) {
    return 'Reachable ($ms ms)';
  }

  @override
  String pingFailedResult(String error) {
    return 'Not reachable: $error';
  }

  @override
  String get pingTimeoutResult => 'No response (timeout)';

  @override
  String get scanUnitIdsButton => 'Scan';

  @override
  String get scanDialogTitle => 'Unit ID scan';

  @override
  String get scanFromLabel => 'First ID';

  @override
  String get scanToLabel => 'Last ID';

  @override
  String get scanRangeHint => 'Valid range: 1–247';

  @override
  String get scanRangeInvalid =>
      'Enter a number between 1 and 247; the first must not be larger than the last.';

  @override
  String get scanStartButton => 'Start';

  @override
  String get scanStopButton => 'Stop';

  @override
  String get scanRestartButton => 'New scan';

  @override
  String scanProgress(int done, int total) {
    return '$done / $total checked';
  }

  @override
  String scanFoundItem(int id) {
    return 'Unit ID $id – responded';
  }

  @override
  String get scanNoneFound =>
      'None of the IDs responded. Check the IP address, the port and the measurement channel address.';

  @override
  String get scanMultipleHint =>
      'More than one ID responded. Direct TCP connections often answer any ID, so check the correct value in the instrument’s documentation.';

  @override
  String get scanCancelled => 'Stopped.';

  @override
  String scanProbeChannel(int address) {
    return 'The scan reads the measurement channel’s address (holding register $address).';
  }

  @override
  String get scanProbeDefault =>
      'No measurement channel is set, so the scan asks holding register 0 and coil 0. If the instrument does not answer on these, set a measurement channel and scan again.';

  @override
  String get autoLogPositionTitle => 'Position per instrument';

  @override
  String get autoLogPositionHelper =>
      'Points of each instrument get this position.';

  @override
  String get autoLogPositionSourceLabel => 'Position source';

  @override
  String get autoLogPositionPhone => 'Phone GPS';

  @override
  String get autoLogPositionFixed => 'Fixed coordinate';

  @override
  String get autoLogPositionModbus => 'Instrument GPS (Modbus)';

  @override
  String get autoLogPositionFixedNotSet => 'No coordinates set';

  @override
  String get autoLogPositionPickMap => 'On map';

  @override
  String get autoLogPositionType => 'Enter';

  @override
  String get autoLogCoordinatesTitle => 'Enter coordinates';

  @override
  String get autoLogLatLabel => 'Latitude (°)';

  @override
  String get autoLogLonLabel => 'Longitude (°)';

  @override
  String get autoLogCoordinatesInvalid =>
      'Latitude must be between −90 and 90, longitude between −180 and 180.';

  @override
  String autoLogPositionModbusError(String name) {
    return '$name: Modbus GPS is not enabled.';
  }

  @override
  String autoLogPositionFixedError(String name) {
    return '$name: no fixed coordinate set.';
  }

  @override
  String get autoLogDistanceNeedsMoving =>
      'Distance mode needs at least one instrument using phone or Modbus GPS.';

  @override
  String autoLogNoPosition(String name) {
    return 'No position for $name. The point is skipped.';
  }

  @override
  String get autoLogDoseSourceLabel => 'Dose source saved to persons';

  @override
  String get autoLogDoseSourceHelper =>
      'Only this instrument\'s dose is saved to persons. The others are shown only during measurement.';

  @override
  String autoLogDoseSourceLine(String channel, String dose) {
    return 'Accumulated dose ($channel): $dose';
  }

  @override
  String get autoLogDoseSavedMark => ' · saved to the persons on stop';

  @override
  String get mapTimeFilterTooltip => 'Time filter';

  @override
  String get mapTimeFilterStart => 'Start';

  @override
  String get mapTimeFilterEnd => 'End';

  @override
  String get mapTimeFilterPlay => 'Play';

  @override
  String get mapTimeFilterPause => 'Pause';

  @override
  String get mapTimeFilterReset => 'Full time range';

  @override
  String mapTimeFilterCount(int count) {
    return '$count points in the selected period';
  }

  @override
  String get mapTimeFilterNoSpan => 'All points were taken at the same time.';

  @override
  String get mapTimeFilterStepBack => 'One time step back';

  @override
  String get mapTimeFilterStepForward => 'One time step forward';

  @override
  String get mapTimeFilterSingleMoment => 'Current moment only';

  @override
  String get timelapseMenuTooltip => 'Export period (GIF / PNG)';

  @override
  String get timelapseDialogTitle => 'Export period';

  @override
  String get timelapseFormatLabel => 'Format';

  @override
  String get timelapseResolutionLabel => 'Resolution (width)';

  @override
  String get timelapseFormatGif => 'GIF';

  @override
  String get timelapseFormatZip => 'PNG (ZIP)';

  @override
  String get timelapseModeLabel => 'Frames';

  @override
  String get timelapseModeMoment => 'Per measurement time';

  @override
  String get timelapseModeStep => 'Fixed time step';

  @override
  String get timelapseStepLabel => 'Time step (survey seconds)';

  @override
  String get timelapseDelayLabel => 'Frame delay (ms)';

  @override
  String timelapseFrameCount(int count) {
    return '$count frames';
  }

  @override
  String timelapseTooMany(int max) {
    return 'At most $max frames can be exported. Increase the time step or narrow the period.';
  }

  @override
  String get timelapseStart => 'Export';

  @override
  String get timelapseNoPoints => 'There are no measurement points to export.';

  @override
  String get timelapseNoFrames => 'No frames were captured.';

  @override
  String timelapseProgress(int done, int total) {
    return 'Frame $done / $total';
  }

  @override
  String get timelapseEncoding => 'Encoding…';

  @override
  String get timelapseExporting => 'Export in progress';

  @override
  String timelapseFailed(String error) {
    return 'Export failed: $error';
  }

  @override
  String get timelapseCancelled => 'Export cancelled.';

  @override
  String get warningLevelLabel => 'Warning level';

  @override
  String get alarmLevelLabel => 'Alarm level';

  @override
  String warningAboveAlarmError(String type) {
    return '$type: the warning level must be lower than the alarm level.';
  }

  @override
  String get autoLogAlarmExceeded => 'Alarm level exceeded';

  @override
  String get autoLogWarningExceeded => 'Warning level exceeded';

  @override
  String get autoLogStatusMeasuring => 'Measuring';

  @override
  String get autoLogStatusStopped => 'Measurement stopped';

  @override
  String get autoLogChartNow => 'now';

  @override
  String get extDisplayTitle => 'External displays';

  @override
  String get extDisplayEnable => 'Show the measured value on displays';

  @override
  String get extDisplayEnableHint =>
      'The current value of the channel shown in automatic logging is sent to the displays in the list.';

  @override
  String get extDisplayLayoutTitle => 'Display layout';

  @override
  String get extDisplayLayoutValueBars => 'Value and bars';

  @override
  String get extDisplayLayoutValueBarsHint =>
      'The value on top, the last 16 readings as bars below.';

  @override
  String get extDisplayLayoutBigValue => 'Big value';

  @override
  String get extDisplayLayoutBigValueHint =>
      'The value alone, in double-height digits.';

  @override
  String get extDisplayLayoutScroll => 'Scrolling text';

  @override
  String get extDisplayLayoutScrollHint =>
      'The value and its unit scroll across the display.';

  @override
  String get extDisplayColorLabel => 'Normal colour';

  @override
  String get extDisplayColorHint =>
      'Yellow at the warning level, red at the alarm level.';

  @override
  String get extDisplayAlarmTitle => 'Above the alarm level';

  @override
  String get extDisplayAlarmBlink => 'Blink the value';

  @override
  String get extDisplayAlarmBeep => 'Sound the buzzer';

  @override
  String get extDisplayAlarmBeepHint =>
      'The LED display\'s buzzer beeps briefly, a phone display vibrates. It sounds when the value crosses the alarm level.';

  @override
  String get extDisplayListTitle => 'Displays';

  @override
  String get extDisplayPortBusy =>
      'Port 6328 is in use, so the displays\' replies do not arrive. Timer Sidekick or Match Sidekick is probably running on this phone: close it, or in Timer Sidekick set Settings > In the background to Automatic or Always stops, then open this page again.';

  @override
  String get extDisplaySearch => 'Search';

  @override
  String get extDisplayAddIp => 'Enter IP address';

  @override
  String get extDisplayIpLabel => 'IP address';

  @override
  String get extDisplayIpInvalid => 'Invalid IP address.';

  @override
  String get extDisplayEmpty =>
      'No displays yet. Turn the display on on the same WiFi and tap Search.';

  @override
  String get extDisplayKindPhone => 'phone';

  @override
  String get extDisplayKindLed => 'LED display';

  @override
  String get extDisplayStatusOnline => 'online';

  @override
  String get extDisplayStatusOffline => 'offline';

  @override
  String get extDisplayStatusLocked => 'password protected';

  @override
  String get extDisplayHasPassword => 'unlocked';

  @override
  String get extDisplayTest => 'Test pattern';

  @override
  String get extDisplayUnlock => 'Unlock with password';

  @override
  String get extDisplayUnlockButton => 'Unlock';

  @override
  String get extDisplayUnlockHint =>
      'The display password you set in Timer Sidekick or Match Sidekick.';

  @override
  String get extDisplayPasswordLabel => 'Password';

  @override
  String get extDisplayUnlocking => 'Unlocking…';

  @override
  String get extDisplayUnlocked => 'Display unlocked.';

  @override
  String get extDisplayWrongPassword => 'Wrong password.';

  @override
  String get extDisplayNoId =>
      'The display ID cannot be read. This needs firmware 1.1.18 or later, and the display must be online.';

  @override
  String extDisplayPasswordTooShort(int min) {
    return 'The password must be at least $min characters.';
  }

  @override
  String get extDisplayNoAnswer =>
      'The display did not answer. The password is saved and will work once the display is online.';

  @override
  String get extDisplayForgetKey => 'Forget password';

  @override
  String get extDisplayRemove => 'Remove';

  @override
  String get extDisplayFirmwareHint =>
      'LED displays show the measured value and the warning sign with firmware 1.1.20 or later (in the display\'s ⋮ menu: Firmware update). If the display has no password and uses the shared Timer Sidekick/Match Sidekick key, RadRecon cannot control it: set a password for it in Timer Sidekick or Match Sidekick and unlock it here with the same password.';

  @override
  String get phoneDisplayTitle => 'Phone as display';

  @override
  String get phoneDisplayPassword => 'Display password';

  @override
  String get phoneDisplayPasswordHint =>
      'With a password, only a RadRecon that knows it can send here. Enter the same password on the controlling phone when unlocking.';

  @override
  String get phoneDisplayPasswordRemove => 'Remove password';

  @override
  String get phoneDisplayPasswordSet => 'Password set.';

  @override
  String get phoneDisplayPasswordRemoved => 'Password removed.';

  @override
  String get phoneDisplayPortBusy =>
      'Port 6327 is in use: another app (Timer Sidekick or Match Sidekick) is in display mode on this phone. Leave its display mode or close the app.';

  @override
  String phoneDisplayConnected(String ip) {
    return 'Controlled by $ip';
  }

  @override
  String get phoneDisplayWaiting =>
      'Waiting for a controller… On the other phone: External displays → Search.';

  @override
  String get phoneDisplayOwnIp => 'Own address';

  @override
  String get phoneDisplayHint =>
      'Tap to hide the text. The screen stays on while this page is open.';

  @override
  String get signTitle => 'Warning display';

  @override
  String get signIconLabel => 'Sign';

  @override
  String get signIconNone => 'None';

  @override
  String get signIconRadiation => 'Radiation hazard';

  @override
  String get signIconBiohazard => 'Biohazard';

  @override
  String get signIconChemical => 'Chemical';

  @override
  String get signIconToxic => 'Toxic substance';

  @override
  String get signIconWarning => 'General warning';

  @override
  String get signIconNoEntry => 'No entry';

  @override
  String get signIconInfo => 'Information';

  @override
  String get signTextLabel => 'Text';

  @override
  String get signTextHint => 'A message for the people on site';

  @override
  String get signPreset1 => 'Radiation hazard – no entry';

  @override
  String get signPreset2 => 'Restricted area';

  @override
  String get signPreset3 => 'Protective equipment only';

  @override
  String get signPreset4 => 'Assembly point';

  @override
  String get signPreset5 => 'Measurement in progress, please wait';

  @override
  String get signModeLabel => 'What to show';

  @override
  String get signModeIcon => 'Sign only';

  @override
  String get signModeText => 'Text only';

  @override
  String get signModeAlternate => 'Alternate';

  @override
  String get signColorLabel => 'Text colour';

  @override
  String get signBlink => 'Blink the sign';

  @override
  String get signDisplaysLabel => 'Displays';

  @override
  String get signNoDisplays =>
      'No displays yet. Search for them on the External displays page.';

  @override
  String get signManageDisplays => 'Manage displays';

  @override
  String get signShow => 'Show';

  @override
  String get signStop => 'Take down';

  @override
  String signShown(int count) {
    return 'The sign is on $count display(s).';
  }

  @override
  String get signStopped => 'Sign taken down.';

  @override
  String get signNoTarget => 'Select at least one display.';

  @override
  String signActiveHint(int count) {
    return 'Now shown on $count display(s). The measured value pauses on them until you take it down.';
  }

  @override
  String get signFirmwareHint =>
      'LED displays need firmware 1.1.20 or later. The LED display writes accented letters of most European languages; letters it lacks are replaced.';

  @override
  String get firmwareMenu => 'Firmware update';

  @override
  String get firmwareTitle => 'Display firmware';

  @override
  String get firmwareRecheck => 'Check again';

  @override
  String firmwareInstalled(String version) {
    return 'Installed version: $version';
  }

  @override
  String get firmwareUnknown => 'The display version cannot be read.';

  @override
  String firmwareAvailable(String version) {
    return 'Available version: $version';
  }

  @override
  String get firmwareLatestUnknown =>
      'The available version cannot be downloaded.';

  @override
  String get firmwareUpToDate => 'The display is up to date.';

  @override
  String get firmwareBusyNow =>
      'A timer or a test is running on the display. Stop it before updating.';

  @override
  String get firmwareStart => 'Start update';

  @override
  String get firmwareDownloading => 'Downloading…';

  @override
  String get firmwareUploading => 'Uploading to the display…';

  @override
  String get firmwareRestarting => 'The display is restarting…';

  @override
  String firmwareDone(String version) {
    return 'Updated to $version.';
  }

  @override
  String firmwareFailed(String message) {
    return 'Update failed: $message';
  }

  @override
  String get firmwareHint =>
      'The display accepts only signed Sidekick firmware. Do not switch the display off during the update, and stay on this page.';

  @override
  String get displayNameLabel => 'Name (for example Entrance)';

  @override
  String displayFirmwareVersion(String version) {
    return 'firmware $version';
  }

  @override
  String displayBattery(int percent, String volts) {
    return 'Battery: ~$percent% ($volts V)';
  }

  @override
  String get displayBatteryLow =>
      'The battery is below the set limit, charge it.';

  @override
  String get displayLockedHint =>
      'The display is password protected and RadRecon does not know the password yet. Unlock it with its password.';

  @override
  String get displaySectionPicture => 'Picture';

  @override
  String get displayPowerLabel => 'Picture on';

  @override
  String get displayPowerHint =>
      'When off, the display is dark but stays on the network and can be switched back on at any time.';

  @override
  String displayBrightness(int percent) {
    return 'Brightness: $percent%';
  }

  @override
  String get displayOrientationLabel => 'Rotation';

  @override
  String get displayOrientationUp => 'Up';

  @override
  String get displayOrientationRight => 'Right';

  @override
  String get displayOrientationDown => 'Upside down';

  @override
  String get displayOrientationLeft => 'Left';

  @override
  String get displaySettingsSavedHint =>
      'The display remembers brightness and rotation and starts with them after a restart.';

  @override
  String get displayBuzzerTest => 'Test buzzer';

  @override
  String get displaySectionAccess => 'Access';

  @override
  String get displayKeyForgotten => 'Password forgotten.';

  @override
  String get displayOffShort => 'off';

  @override
  String get signSpeed => 'Scrolling speed';

  @override
  String get signTextSize => 'Letter size';

  @override
  String get signTextSizeSmall => 'small';

  @override
  String get signTextSizeTall => 'tall';

  @override
  String get signTextSizeLarge => 'large';

  @override
  String get autoLogEventsTitle => 'Events';

  @override
  String get autoLogEventsClear => 'Clear events';

  @override
  String autoLogEventsShowAll(int count) {
    return 'All $count events';
  }

  @override
  String get autoLogEventsShowLess => 'Less';

  @override
  String autoLogEventStart(int count) {
    return 'Measurement started, $count channels';
  }

  @override
  String autoLogEventStop(int count) {
    return 'Measurement stopped, $count points recorded';
  }

  @override
  String autoLogEventAlarm(String channel, String value) {
    return 'Alarm level exceeded: $channel, $value';
  }

  @override
  String autoLogEventWarning(String channel, String value) {
    return 'Warning level exceeded: $channel, $value';
  }

  @override
  String autoLogEventNormal(String channel, String value) {
    return 'Back to normal: $channel, $value';
  }

  @override
  String autoLogEventReadError(String instrument, String message) {
    return 'Read error: $instrument: $message';
  }

  @override
  String autoLogEventRecovered(String instrument, int count) {
    return 'Connection restored: $instrument (after $count failed readings)';
  }

  @override
  String get autoLogEventWifiBound =>
      'The WiFi has no internet: instrument traffic stays on WiFi, not on mobile data.';

  @override
  String get autoLogFullScreen => 'Full-screen instrument';

  @override
  String get autoLogFullScreenExit => 'Exit full screen';

  @override
  String get navDocuments => 'Docs';

  @override
  String get navWarningSign => 'Display';

  @override
  String get navExtDisplays => 'Displays';

  @override
  String get navPhoneDisplay => 'Phone display';

  @override
  String get phoneDisplayNormalStyle => 'Phone view';

  @override
  String get phoneDisplayLedStyle => 'LED view';

  @override
  String get signPresetAdd => 'Add';

  @override
  String get signPresetEditTitle => 'Frequent text';

  @override
  String get signPresetEditHint =>
      'Tap to use, × deletes, press and hold to edit.';

  @override
  String signPresetDeleted(String text) {
    return 'Deleted: $text';
  }

  @override
  String get signPresetUndo => 'Undo';

  @override
  String get autoLogEventsCopy => 'Copy to clipboard';

  @override
  String get autoLogEventsCopied => 'Events copied to the clipboard.';

  @override
  String get autoLogEventsShare => 'Send (email, message, file)';

  @override
  String get autoLogEventsFileTitle => 'RadRecon – automatic logging events';

  @override
  String get navFullScreen => 'Instrument';

  @override
  String get navSaveAndNew => 'Save + new';

  @override
  String get navAutoLog => 'Auto log';

  @override
  String get navProtocol => 'Report';

  @override
  String get navSearching => 'Searching…';

  @override
  String get navAddIp => 'IP address';

  @override
  String get navNewCompany => 'New company';

  @override
  String get navCompanyFromFile => 'From file';

  @override
  String get extDisplayLayoutValueUnit => 'Value and unit';

  @override
  String get extDisplayLayoutValueUnitHint =>
      'The value in large digits, its unit below (e.g. nSv/h).';

  @override
  String autoLogEventFirstValue(String value) {
    return 'First value received: $value';
  }

  @override
  String get autoLogAvgSwitch => 'Averaged saving';

  @override
  String get autoLogAvgSwitchHint =>
      'Saves the average with its uncertainty instead of every reading. Stay in one place while averaging.';

  @override
  String get autoLogAvgFixed => 'Fixed time';

  @override
  String get autoLogAvgPrecision => 'Target precision';

  @override
  String get autoLogAvgSecondsLabel => 'Averaging time (seconds)';

  @override
  String get autoLogAvgTargetLabel => 'Target uncertainty (k=2), %';

  @override
  String get autoLogAvgMaxLabel => 'At most (seconds)';

  @override
  String autoLogAvgInvalid(int seconds) {
    return 'The averaging time must be at least $seconds seconds (5 s and twice the interval), the target uncertainty between 0.5 and 100 %.';
  }

  @override
  String get autoLogAvgStayStill => 'Averaging – keep the instrument still!';

  @override
  String autoLogAvgProgress(int elapsed, int total, int count) {
    return 'Averaging: $elapsed / $total s · $count readings';
  }

  @override
  String autoLogAvgUncertainty(String percent) {
    return 'Uncertainty now: ±$percent % (k=2)';
  }

  @override
  String get autoLogAvgUncertaintyPending =>
      'Uncertainty: not enough readings yet';

  @override
  String autoLogAvgStartFixed(int seconds) {
    return 'Averaged saving: one average point every $seconds seconds';
  }

  @override
  String autoLogAvgStartTarget(String percent, int seconds) {
    return 'Averaged saving: until ±$percent % (k=2), at most $seconds s';
  }

  @override
  String autoLogAvgSaved(String channel, String value, int count, int seconds) {
    return 'Average saved ($channel): $value (1σ, n=$count, $seconds s)';
  }

  @override
  String autoLogAvgTargetMissed(int seconds) {
    return 'The target precision was not reached in $seconds s; the average was saved anyway.';
  }

  @override
  String autoLogAvgMoved(String instrument, int meters) {
    return 'Moved while averaging: $instrument, about $meters m';
  }

  @override
  String autoLogAvgMovedNote(int meters) {
    return 'Moved about $meters m while averaging';
  }

  @override
  String get simShot => 'Shot clock';

  @override
  String get simGame => 'Game time';

  @override
  String get simScore => 'Score';

  @override
  String get simExclusions => 'Exclusions';

  @override
  String get simTimeout => 'Timeout';

  @override
  String get simLap => 'Lap time';

  @override
  String get simTotal => 'Total time';

  @override
  String get simLaps => 'Laps';

  @override
  String get simTimeOfDay => 'Time of day';

  @override
  String get bgSectionTitle => 'In the background';

  @override
  String get bgAutomatic => 'Automatic (default)';

  @override
  String get bgAutomaticHint =>
      'A running automatic logging keeps collecting data and updating the displays in the background. Without logging the display port is freed, so Timer Sidekick or Match Sidekick on the same phone can reach the displays.';

  @override
  String get bgAlwaysStop => 'Always stops';

  @override
  String get bgAlwaysStopHint =>
      'Automatic logging stops when the app goes to the background or the screen locks, and the display port is freed.';

  @override
  String get bgAlwaysRun => 'Always keeps running';

  @override
  String get bgAlwaysRunHint =>
      'The display port is not freed in the background. Timer Sidekick and Match Sidekick on the same phone then cannot reach the displays.';

  @override
  String get bgPhoneNote =>
      'The phone may suspend an app in the background after a while, especially an iPhone. For long logging keep the app in the foreground.';

  @override
  String get signPreview => 'Preview';

  @override
  String get signPreviewTooltip =>
      'Show the sign full screen on this phone before sending it';

  @override
  String get signPreviewHint =>
      'This is how it will look on the displays. Tap to close.';

  @override
  String get displaysPurpose =>
      'Put warning information for people on site on LED displays or phones running as displays on the same LAN or Wi-Fi network; during automatic data logging they show the measured value.';

  @override
  String get ocrProfiles => 'Camera profiles';

  @override
  String get ocrProfile => 'Profile';

  @override
  String get ocrProfileTitle => 'Camera profile';

  @override
  String get ocrProfilesEmpty =>
      'No camera profile yet. Add one for an instrument display and the app reads the value from the camera image.';

  @override
  String get ocrNewProfile => 'New profile';

  @override
  String get ocrGeneric => 'Camera (generic)';

  @override
  String get ocrDuplicate => 'Duplicate';

  @override
  String ocrCopyName(String name) {
    return '$name (copy)';
  }

  @override
  String get ocrDeleteTitle => 'Delete profile';

  @override
  String ocrDeleteBody(String name) {
    return 'Delete this profile: $name? Measurements recorded with it are kept.';
  }

  @override
  String get ocrSettingsTitle => 'Camera settings';

  @override
  String get ocrUnitApp => 'Number only, with the app’s unit';

  @override
  String get ocrNumberOnlyHelper =>
      'Letters on the display are ignored. If a clearly different unit is visible, the value is not accepted.';

  @override
  String get ocrIssueUnitDiffers =>
      'The display shows a different unit from the configured one.';

  @override
  String get ocrTabCamera => 'Preview';

  @override
  String get ocrTabSettings => 'Settings';

  @override
  String get ocrProfileName => 'Profile name';

  @override
  String get ocrManufacturer => 'Manufacturer (optional)';

  @override
  String get ocrModel => 'Model (optional)';

  @override
  String get ocrInstrumentHelper =>
      'Points are saved with this instrument and its calibration.';

  @override
  String get ocrRoiValue => 'Value';

  @override
  String get ocrRoiUnit => 'Unit';

  @override
  String get ocrUnitPlace => 'Where the unit is shown';

  @override
  String get ocrUnitTogether => 'Together with the value';

  @override
  String get ocrUnitSeparate => 'In a separate area';

  @override
  String get ocrUnitAlternating => 'Alternating with the value';

  @override
  String get ocrUnitManual => 'Number only, with a set unit';

  @override
  String get ocrConfiguredUnit => 'Configured unit';

  @override
  String get ocrConfiguredUnitHelper =>
      'The measurement receives values in this unit. Another recognized unit is converted only by a known factor.';

  @override
  String get ocrAliasHelper =>
      'If a unit is always read differently (for example pSv/h instead of µSv/h), assign it to the right unit here.';

  @override
  String get ocrAliasAdd => 'Add spelling';

  @override
  String get ocrAliasText => 'Recognized text';

  @override
  String get ocrSectionRecognition => 'Recognition';

  @override
  String get ocrDisplayType => 'Display type';

  @override
  String get ocrDisplayDotMatrix => 'Dot matrix';

  @override
  String get ocrDisplayOther => 'Other';

  @override
  String get ocrMethod => 'Recognition method';

  @override
  String get ocrMethodHelper =>
      'Use seven-segment for segmented LCD and LED digits, and general for dot matrix or graphic displays.';

  @override
  String get ocrMethodAuto => 'Both, must agree';

  @override
  String get ocrMethodGeneral => 'General text recognition';

  @override
  String get ocrMethodSevenSegment => 'Seven-segment';

  @override
  String get ocrDecimalSeparator => 'Decimal separator on the display';

  @override
  String get ocrDecimalAuto => 'Automatic';

  @override
  String get ocrDecimalDot => 'Point (1.23)';

  @override
  String get ocrDecimalComma => 'Comma (1,23)';

  @override
  String get ocrDecimalNone => 'None, whole numbers';

  @override
  String get ocrDecimals => 'Number of decimals (optional)';

  @override
  String get ocrDecimalsHelper =>
      'Set it only if the instrument always shows the same number of decimals. It protects against a lost decimal point.';

  @override
  String get ocrRangeMin => 'Expected minimum';

  @override
  String get ocrRangeMax => 'Expected maximum';

  @override
  String get ocrRangeInvalid => 'The minimum must be below the maximum.';

  @override
  String get ocrMinConfidence => 'Minimum confidence';

  @override
  String get ocrStableFrames => 'Matching readings required';

  @override
  String get ocrFrequency => 'Recognition frequency';

  @override
  String get ocrFrequencyHelper =>
      'If the display updates every second, keep the frequency above the number of matching readings, otherwise the value never becomes stable.';

  @override
  String get ocrSectionImage => 'Image';

  @override
  String get ocrRotation => 'Image rotation';

  @override
  String get ocrBrightness => 'Brightness';

  @override
  String get ocrContrast => 'Contrast';

  @override
  String get ocrDenoise => 'Noise reduction';

  @override
  String get ocrAcquisitionMode => 'Recording mode';

  @override
  String get ocrAcquisitionHelper =>
      'The interval is set in automatic logging. Averaged saving and distance logging always follow their own timing.';

  @override
  String get ocrModeTime => 'At intervals';

  @override
  String get ocrModeChange => 'On change';

  @override
  String get ocrModeCombined => 'At intervals and on change';

  @override
  String get ocrChangeThreshold => 'Smallest significant change';

  @override
  String get ocrChangeHelper => '0 records every stable change.';

  @override
  String get ocrStatusStarting => 'Starting camera…';

  @override
  String get ocrStatusSearching => 'Looking for the display';

  @override
  String get ocrStatusConfirming => 'Checking, hold still';

  @override
  String get ocrStatusStable => 'Stable reading';

  @override
  String get ocrStatusUncertain => 'Uncertain reading';

  @override
  String get ocrStatusUnknownUnit => 'Unknown unit';

  @override
  String get ocrStatusInvalid => 'Invalid reading';

  @override
  String get ocrStatusPaused => 'Paused';

  @override
  String get ocrStatusCameraError => 'Camera error';

  @override
  String get ocrStatusEngineError => 'Text recognition error';

  @override
  String get ocrIssueNoNumber => 'No readable number in the marked area.';

  @override
  String get ocrIssueMultiple =>
      'Several numbers are visible. Narrow the area to a single value.';

  @override
  String get ocrIssueAmbiguous => 'Ambiguous character in the number.';

  @override
  String get ocrIssueIncomplete => 'The number is incomplete.';

  @override
  String get ocrIssueSeparator =>
      'The decimal separator is ambiguous. Set it in the profile.';

  @override
  String get ocrIssueSeparatorMissing =>
      'The decimal separator is probably missing. Check the display.';

  @override
  String get ocrIssueOverRange =>
      'The instrument shows over-range or an error.';

  @override
  String get ocrIssueUnitMissing =>
      'No unit is visible. Mark it or set it manually.';

  @override
  String get ocrIssueUnitUnknown =>
      'The unit cannot be identified or converted.';

  @override
  String get ocrIssueOutOfRange =>
      'The value is outside the expected range. Confirm it if it is correct.';

  @override
  String get ocrIssueLowConfidence =>
      'Low confidence. Move closer or improve the lighting.';

  @override
  String get ocrIssueDisagree => 'The two methods read different values.';

  @override
  String get ocrNoValidReading => 'no recent stable reading from the display';

  @override
  String ocrConfidenceValue(int percent) {
    return 'Confidence: $percent%';
  }

  @override
  String get ocrRawText => 'Recognized text';

  @override
  String get ocrVerifyNotice =>
      'Always verify camera readings against the instrument display, especially in radiation protection and CBRN operations.';

  @override
  String get ocrCorrect => 'Correct';

  @override
  String get ocrCorrectTitle => 'Correct or confirm the value';

  @override
  String get ocrCorrectInvalid => 'Enter a number and choose a unit.';

  @override
  String get ocrTorch => 'Flashlight';

  @override
  String get ocrRetry => 'Retry';

  @override
  String get ocrPause => 'Pause';

  @override
  String get ocrResume => 'Resume';

  @override
  String get ocrAim => 'Adjust area';

  @override
  String get ocrScanButton => 'Read from display';

  @override
  String get ocrScanTitle => 'Read display';

  @override
  String get ocrUseValue => 'Use this value';

  @override
  String ocrNoteRead(String text, String confidence) {
    return 'Read by camera: \"$text\", confidence $confidence';
  }

  @override
  String ocrNoteCorrected(String text) {
    return 'Read by camera, confirmed or corrected by hand; recognized text: \"$text\"';
  }

  @override
  String ocrNoteAveraged(int count, String confidence) {
    return 'Mean of $count camera readings, lowest confidence $confidence';
  }

  @override
  String get navPhoto => 'Photo';

  @override
  String get ocrStatusHeld => 'Done, value held';

  @override
  String get ocrReset => 'Restore defaults';

  @override
  String get ocrResetDone => 'Defaults restored. Save to keep them.';

  @override
  String get ocrSaveAsNew => 'Save as new profile';

  @override
  String get ocrProfileSaved => 'Profile saved';

  @override
  String get ocrUnsavedTitle => 'Save changes?';

  @override
  String get ocrDiscard => 'Discard';

  @override
  String get ocrHintSwitch => 'Offer the other recognition method';

  @override
  String get ocrHintSwitchHelper =>
      'When no value is found. Applies to all profiles.';

  @override
  String get ocrTryOther => 'Try with';

  @override
  String get ocrReadAgain => 'Read again';
}
