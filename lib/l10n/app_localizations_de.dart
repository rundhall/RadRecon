// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appTitle => 'RadRecon';

  @override
  String get instrumentsTooltip => 'Messgeräte';

  @override
  String get searchHint => 'Suchen';

  @override
  String get searchNoResults => 'Keine passenden Ergebnisse';

  @override
  String get alertThresholdsTooltip => 'Alarmschwellen';

  @override
  String get noSurveysYet =>
      'Noch keine Begehungen. Mit der Schaltfläche + starten.';

  @override
  String get newSurveyButton => 'Neue Begehung';

  @override
  String get newSurveyDialogTitle => 'Neue Begehung';

  @override
  String get surveyNameLabel => 'Name';

  @override
  String get surveyLocationLabel => 'Ort (optional)';

  @override
  String get editSurveyDetailsTooltip => 'Name und Ort bearbeiten';

  @override
  String get editSurveyDetailsTitle => 'Begehungsdaten bearbeiten';

  @override
  String get cancelButton => 'Abbrechen';

  @override
  String get deletePointTooltip => 'Messpunkt löschen';

  @override
  String get deletePointTitle => 'Messpunkt löschen';

  @override
  String get deletePointBody =>
      'Diesen Messpunkt wirklich löschen? Die zugehörigen Quellzuordnungen und das Änderungsprotokoll werden ebenfalls gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get startButton => 'Start';

  @override
  String surveyDefaultTitle(String date) {
    return 'Begehung – $date';
  }

  @override
  String get noLocationPlaceholder => '—';

  @override
  String get doseUnitSectionTitle => 'Standardeinheit der Dosisleistung';

  @override
  String get doseUnitSectionHint =>
      'Diese Einheiten sind für neue Messungen vorausgewählt. Bei der Erfassung kann aus einer Liste eine andere gewählt werden, ohne Tippen; die eingegebene Zahl wird beim Wechsel der Einheit automatisch umgerechnet. Auch die Alarmschwelle der Dosisleistung wird umgerechnet.';

  @override
  String get unitsSectionTitle => 'Einheiten';

  @override
  String get activityUnitLabel => 'Standardeinheit der Aktivität';

  @override
  String get decimalSeparatorLabel => 'Dezimaltrennzeichen im Protokoll';

  @override
  String get decimalSeparatorHint =>
      'Zahlen im Protokoll (Word und PDF) verwenden dieses Zeichen. GPS-Koordinaten verwenden immer einen Punkt.';

  @override
  String get decimalSeparatorAuto => 'Nach App-Sprache';

  @override
  String get decimalSeparatorComma => 'Komma (1,5)';

  @override
  String get decimalSeparatorDot => 'Punkt (1.5)';

  @override
  String get distanceUnitLabel => 'Standardeinheit der Entfernung';

  @override
  String get activityPlainLabel => 'Aktivität';

  @override
  String get measuredDoseRatePlainLabel => 'Gemessene Dosisleistung';

  @override
  String get distanceFromSourcePlainLabel => 'Entfernung von der Quelle';

  @override
  String get sourceDistancePlainLabel => 'Entfernung vom Messpunkt';

  @override
  String get activityAtManufacturePlainLabel => 'Aktivität bei der Herstellung';

  @override
  String get invalidDistancePlainError =>
      'Eine gültige, positive Entfernung eingeben.';

  @override
  String get invalidActivityPlainError => 'Eine gültige Aktivität eingeben.';

  @override
  String get invalidDoseRatePlainError =>
      'Eine gültige Dosisleistung eingeben.';

  @override
  String get distanceFromSourceShortLabel => 'Entfernung von der Quelle';

  @override
  String get calculatedActivityResultLabel => 'Berechnete Aktivität';

  @override
  String get distanceIntervalPlainLabel => 'Entfernungsintervall';

  @override
  String get modbusQuantityLabel => 'Was das Register liefert';

  @override
  String get modbusRegisterUnitLabel => 'Einheit des Registers';

  @override
  String get modbusQuantityHelper =>
      'Bei der Erfassung rechnet die App den Wert in die in den Einstellungen gewählte Standardeinheit um.';

  @override
  String get autoLogTypeFromInstrument =>
      'Die automatische Aufzeichnung erfasst die für das Messgerät eingestellte Größe.';

  @override
  String get nuclideIdSectionTitle => 'Nuklididentifikation';

  @override
  String get nuclideStatusNone => 'Nicht angegeben';

  @override
  String get nuclideStatusIdentified => 'Identifizierte(s) Nuklid(e)';

  @override
  String get nuclideStatusUnknown => 'Unbekannt';

  @override
  String get nuclideStatusOther => 'Anderes (nicht in der Liste)';

  @override
  String get nuclideStatusMixture => 'Vermutlich mehrere Quellen (Gemisch)';

  @override
  String get nuclideKnownListLabel => 'Nuklide aus der Liste';

  @override
  String get nuclideCustomLabel => 'Name eines anderen Nuklids';

  @override
  String get nuclideAddButton => 'Hinzufügen';

  @override
  String get nuclideRequiredError =>
      'Mindestens ein Nuklid eingeben oder „Unbekannt“ wählen.';

  @override
  String get csvHeaderNuclides => 'Nuklididentifikation';

  @override
  String get nuclideDoneButton => 'Fertig';

  @override
  String get unshieldedActivityLabel => 'Aktivität (ohne Abschirmung)';

  @override
  String get shieldingSectionTitle => 'Abschirmung (optional)';

  @override
  String get shieldingHint =>
      'Befindet sich die Quelle hinter einer Abschirmung, Material und Dicke eingeben – die App schätzt dann auch die tatsächliche Aktivität der abgeschirmten Quelle.';

  @override
  String get shieldingMaterialLabel => 'Abschirmmaterial';

  @override
  String get shieldingNoneOption => 'Keine Abschirmung';

  @override
  String get shieldingThicknessLabel => 'Dicke der Abschirmung';

  @override
  String get shieldingThicknessError => 'Eine positive Dicke eingeben';

  @override
  String get shieldedActivityLabel =>
      'Geschätzte Aktivität der abgeschirmten Quelle';

  @override
  String get shieldingDisclaimer =>
      'Näherungsschätzung: Die Abschwächung wird mit Halbwertsschichten modelliert (jede Halbwertsschicht halbiert die Dosisleistung) und verwendet Richtwerte. Streustrahlung (Aufbaufaktor), Quellengeometrie und Spektrum sind vereinfacht, daher überschätzt das Ergebnis die Aktivität tendenziell. Für amtliche Protokolle anhand einer maßgeblichen Quelle prüfen.';

  @override
  String get shieldingMaterialLead => 'Blei';

  @override
  String get shieldingMaterialSteel => 'Stahl (Eisen)';

  @override
  String get shieldingMaterialConcrete => 'Beton';

  @override
  String get shieldingMaterialTungsten => 'Wolfram';

  @override
  String get shieldingMaterialAluminium => 'Aluminium';

  @override
  String get shieldingMaterialWater => 'Wasser';

  @override
  String get csvUnshieldedNote => 'ohne Abschirmung';

  @override
  String get csvShieldedSourceNote => 'abgeschirmte Quelle';

  @override
  String get shieldingAddLayer => 'Schicht hinzufügen';

  @override
  String get shieldingLayerLabel => 'Schicht';

  @override
  String get shieldingRemoveLayer => 'Schicht entfernen';

  @override
  String get doseRateUnshieldedLabel => 'Dosisleistung (ohne Abschirmung)';

  @override
  String get doseRateShieldedLabel => 'Dosisleistung hinter der Abschirmung';

  @override
  String get calibrationSectionTitle => 'Prüfung und Kalibrierung';

  @override
  String get calibrationKindVerification => 'Prüfung';

  @override
  String get calibrationKindCalibration => 'Kalibrierung';

  @override
  String get calibrationAddButton => 'Eintrag hinzufügen';

  @override
  String get calibrationDialogTitle => 'Prüf-/Kalibriereintrag';

  @override
  String get calibrationKindLabel => 'Typ';

  @override
  String get calibrationPerformedOnLabel => 'Durchführungsdatum';

  @override
  String get calibrationValidUntilLabel => 'Gültig bis';

  @override
  String get calibrationCertificateLabel => 'Zertifikatsnummer';

  @override
  String get calibrationPerformedByLabel =>
      'Durchgeführt von (Labor / Behörde)';

  @override
  String get calibrationAttachFile => 'Zertifikat anhängen';

  @override
  String get calibrationRemoveFile => 'Anhang entfernen';

  @override
  String get calibrationOpenFile => 'Zertifikat öffnen / teilen';

  @override
  String get calibrationEmptyList => 'Noch keine Einträge.';

  @override
  String get calibrationStatusValid => 'Gültig';

  @override
  String get calibrationStatusSoon => 'Läuft bald ab';

  @override
  String get calibrationStatusExpired => 'ABGELAUFEN';

  @override
  String get calibrationStatusUnknown => 'Keine Daten';

  @override
  String get calibrationExpiredWarning =>
      'Achtung: Die Prüfung/Kalibrierung des gewählten Messgeräts ist abgelaufen. Gültig bis:';

  @override
  String get calibrationSoonWarning =>
      'Achtung: Die Prüfung/Kalibrierung des gewählten Messgeräts läuft bald ab. Gültig bis:';

  @override
  String get calibrationUnknownWarning =>
      'Für das gewählte Messgerät liegen keine Prüf-/Kalibrierdaten vor.';

  @override
  String get calibrationSaveAnywayTitle => 'Abgelaufene Prüfung/Kalibrierung';

  @override
  String get calibrationSaveAnywayBody =>
      'Die Messung wurde mit einem Messgerät durchgeführt, dessen Prüfung/Kalibrierung abgelaufen ist; das Protokoll kennzeichnet dies. Trotzdem speichern?';

  @override
  String get calibrationSaveAnywayConfirm => 'Trotzdem speichern';

  @override
  String get calibrationValidUntilBeforeError =>
      'Die Gültigkeit darf nicht vor dem Durchführungsdatum liegen';

  @override
  String get csvHeaderInstrumentCalibration =>
      'Prüfung/Kalibrierung des Messgeräts';

  @override
  String get personPhoneLabel => 'Telefonnummer';

  @override
  String get personEmailLabel => 'E-Mail-Adresse';

  @override
  String get personAddEmail => 'E-Mail-Adresse hinzufügen';

  @override
  String get personRemoveEmail => 'E-Mail entfernen';

  @override
  String get personEmailInvalidError => 'Ungültige E-Mail-Adresse';

  @override
  String get personCertificatesTitle => 'Zertifikate';

  @override
  String get personCertificateAdd => 'Zertifikat hinzufügen';

  @override
  String get personCertificateDialogTitle => 'Zertifikat';

  @override
  String get personCertificateNameLabel =>
      'Bezeichnung (z. B. Strahlenschutzprüfung)';

  @override
  String get personCertificateNumberLabel => 'Zertifikatsnummer';

  @override
  String get personCertificateIssuerLabel => 'Aussteller';

  @override
  String get personCertificateIssuedLabel => 'Ausstellungsdatum';

  @override
  String get personCertificateNameRequired =>
      'Die Bezeichnung des Zertifikats eingeben';

  @override
  String get personCertificateValidBeforeError =>
      'Die Gültigkeit darf nicht vor dem Ausstellungsdatum liegen';

  @override
  String get personCertificatesEmpty => 'Noch keine Zertifikate.';

  @override
  String get sourceCertificateTitle => 'Quellenzertifikat';

  @override
  String get sourceCertificateAttach => 'Zertifikat anhängen';

  @override
  String get sourceCertificateEmpty => 'Kein Zertifikat angehängt.';

  @override
  String get companyDocumentsTooltip => 'Firmendokumente und Genehmigungen';

  @override
  String get companyDocumentNew => 'Neues Dokument';

  @override
  String get companyDocumentEdit => 'Dokument bearbeiten';

  @override
  String get companyDocumentTitleLabel => 'Name des Dokuments';

  @override
  String get companyDocumentIdentifierLabel =>
      'Kennung (Aktenzeichen / Genehmigungsnummer)';

  @override
  String get companyDocumentIssuerLabel => 'Aussteller / Behörde';

  @override
  String get companyDocumentIssuedLabel => 'Ausstellungs-/Inkrafttretensdatum';

  @override
  String get companyDocumentValidUntilLabel =>
      'Gültig / Überprüfung fällig bis';

  @override
  String get companyDocumentFilesTitle => 'Angehängte Dateien';

  @override
  String get companyDocumentAttach => 'Datei anhängen';

  @override
  String get companyDocumentsEmpty => 'Noch keine Dokumente.';

  @override
  String get companyDocumentDeleteTitle => 'Dokument löschen';

  @override
  String get companyDocumentDeleteConfirm => 'Dieses Dokument löschen?';

  @override
  String get companyDocSuggestionsLabel => 'Häufige Dokumente';

  @override
  String get companyDocSuggestRadiationPolicy =>
      'Strahlenschutzordnung des Arbeitsplatzes';

  @override
  String get companyDocSuggestRadiationDescription =>
      'Strahlenschutzbeschreibung';

  @override
  String get companyDocSuggestPhysicalProtection =>
      'Plan für den physischen Schutz';

  @override
  String get companyDocSuggestEmergencyPlan => 'Notfallplan';

  @override
  String get companyDocSuggestOfficialLicense => 'Behördliche Genehmigung';

  @override
  String get nuclideEditButton => 'Nuklide bearbeiten';

  @override
  String get languageSectionTitle => 'Sprache';

  @override
  String get languageSystemOption => 'Sprache des Telefons';

  @override
  String get settingsTitle => 'Einstellungen';

  @override
  String get appearanceSectionTitle => 'Darstellung';

  @override
  String get autoLogChartPointsLabel => 'Automatische Messung: Diagrammpunkte';

  @override
  String get autoLogChartPointsHint =>
      'Das Diagramm zeigt höchstens so viele der letzten Messwerte.';

  @override
  String get autoLogChartPointsAll => 'Alle';

  @override
  String get autoLogChartSourceLabel => 'Diagrammkanal';

  @override
  String get autoLogChartResetTooltip => 'Diagramm neu starten';

  @override
  String get themeLight => 'Hell';

  @override
  String get themeDark => 'Dunkel';

  @override
  String get themeSystem => 'System';

  @override
  String get alertThresholdExplanation =>
      'Oberhalb der Warnstufe werden die Anzeige der automatischen Messung und ihre Balken gelb. Oberhalb der Alarmstufe werden sie rot, und beim Erfassen einer Messung warnt die App mit Ton und Hinweisfenster. Leer gelassen wird die jeweilige Stufe nicht verwendet.';

  @override
  String get noThresholdSetHint => 'Keine Schwelle festgelegt';

  @override
  String get saveButton => 'Speichern';

  @override
  String get settingsSavedMessage => 'Einstellungen gespeichert.';

  @override
  String get measurementTypeDoseRate => 'Dosisleistung';

  @override
  String get measurementTypeSurfaceContamination => 'Oberflächenkontamination';

  @override
  String get measurementTypeCps => 'Zählrate (cps)';

  @override
  String get measurementTypeNeutronCps => 'Neutronenzählrate (cps)';

  @override
  String get measurementTypeSample => 'Probenahme';

  @override
  String get instrumentDeleteTitle => 'Messgerät löschen';

  @override
  String instrumentDeleteConfirm(String name) {
    return '„$name“ löschen? Frühere Messungen, die damit verknüpft sind, bleiben erhalten – nur der Verweis auf das Messgerät wird entfernt.';
  }

  @override
  String get deleteButton => 'Löschen';

  @override
  String get noInstrumentsYet =>
      'Noch keine Messgeräte. Mit der Schaltfläche + hinzufügen.';

  @override
  String get noCalibrationData => 'Keine Kalibrierdaten';

  @override
  String nextCalibrationOn(String date) {
    return 'Nächste Kalibrierung: $date';
  }

  @override
  String get noSerialNumber => 'keine Seriennummer';

  @override
  String get newInstrumentButton => 'Neues Messgerät';

  @override
  String get editInstrumentTitle => 'Messgerät bearbeiten';

  @override
  String get instrumentNameLabel => 'Name / Typ des Messgeräts';

  @override
  String get requiredFieldError => 'Pflichtfeld';

  @override
  String get serialNumberLabel => 'Seriennummer';

  @override
  String get nextCalibrationLabel => 'Datum der nächsten Kalibrierung';

  @override
  String get notSetLabel => 'Nicht festgelegt';

  @override
  String get calibrationFactorLabel => 'Kalibrierfaktor';

  @override
  String get modbusConnectedLabel => 'Über WLAN per Modbus/TCP erreichbar';

  @override
  String get modbusHostLabel => 'IP-Adresse / Host';

  @override
  String get modbusPortLabel => 'Port (z. B. 502)';

  @override
  String get modbusUnitIdLabel => 'Modbus-Unit-ID (Slave-Adresse)';

  @override
  String get modbusRegisterAddressLabel => 'Registeradresse (z. B. 294)';

  @override
  String get modbusRegisterAddressHelper =>
      'Start-Holding-Register des Messwerts (float32)';

  @override
  String get modbusGpsEnabledLabel => 'GPS-Position über Modbus lesen';

  @override
  String get modbusGpsLatAddressLabel =>
      'Breitengrad-Register (float32, Standard 426)';

  @override
  String get modbusGpsLonAddressLabel =>
      'Längengrad-Register (float32, Standard 428)';

  @override
  String get pickPositionTitle => 'Position wählen';

  @override
  String get confirmPositionButton => 'Position bestätigen';

  @override
  String get isotopeCalculatorTitle => 'Isotopenrechner';

  @override
  String get gammaConstantsDisclaimer =>
      'Die Γ-Konstanten dienen nur als Orientierung. Für ein amtliches Protokoll vor der Dokumentation des Ergebnisses anhand einer maßgeblichen Quelle prüfen.';

  @override
  String get isotopeLabel => 'Isotop';

  @override
  String get modeDoseFromActivity => 'Aktivität zu\nDosisleistung';

  @override
  String get modeActivityFromDose => 'Dosisleistung zu\nAktivität';

  @override
  String get distanceFromSourceLabel => 'Entfernung von der Quelle (m)';

  @override
  String get activityLabel => 'Aktivität (MBq)';

  @override
  String get measuredDoseRateLabel => 'Gemessene Dosisleistung (µSv/h)';

  @override
  String get calculateButton => 'Berechnen';

  @override
  String get invalidDistanceError =>
      'Eine gültige, positive Entfernung (m) eingeben.';

  @override
  String get invalidActivityError => 'Eine gültige Aktivität (MBq) eingeben.';

  @override
  String get invalidDoseRateError =>
      'Eine gültige Dosisleistung (µSv/h) eingeben.';

  @override
  String calculationErrorMessage(String error) {
    return 'Berechnungsfehler: $error';
  }

  @override
  String calculatedDoseRateResult(String uSvH, String nSvH) {
    return 'Berechnete Dosisleistung: $uSvH µSv/h\n($nSvH nSv/h)';
  }

  @override
  String calculatedActivityResult(String mbq, String gbq) {
    return 'Berechnete Aktivität: $mbq MBq\n($gbq GBq)';
  }

  @override
  String get distanceToolTitle => 'Entfernungsmessung';

  @override
  String get locationServiceDisabledError =>
      'Die Ortungsdienste sind ausgeschaltet.';

  @override
  String get locationPermissionDeniedError =>
      'Standortberechtigung verweigert.';

  @override
  String gpsErrorMessage(String error) {
    return 'GPS-Fehler: $error';
  }

  @override
  String get selectTargetFirstError => 'Zuerst den Zielpunkt wählen.';

  @override
  String get noGpsPositionError =>
      'Keine GPS-Position. Aktualisieren oder einen Startpunkt wählen.';

  @override
  String get selectStartPointError => 'Einen Startpunkt wählen.';

  @override
  String get selectTargetPointError => 'Den Zielpunkt wählen.';

  @override
  String get startFromCurrentPositionLabel => 'Start: meine aktuelle Position';

  @override
  String get noPositionFetchedYet => 'Noch nicht abgerufen';

  @override
  String get refreshGpsButton => 'GPS aktualisieren';

  @override
  String get startPointLabel => 'Startpunkt';

  @override
  String get targetPointLabel => 'Zielpunkt';

  @override
  String get liveTrackingLabel => 'Live-Verfolgung';

  @override
  String get liveTrackingSubtitle =>
      'Aktualisiert Entfernung und Peilung laufend beim Gehen.';

  @override
  String get calculateDistanceButton => 'Berechnen';

  @override
  String get liveTrackingRunningHint =>
      'Live-Verfolgung läuft – in Pfeilrichtung gehen.';

  @override
  String get sourceSearchTitle => 'Quellensuche';

  @override
  String get measurementTypeLabel => 'Messtyp';

  @override
  String pointsRecordedForType(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Punkte erfasst',
      one: '$count Punkt erfasst',
    );
    return '$_temp0 für diesen Typ in dieser Begehung.';
  }

  @override
  String get lowConfidenceWarning =>
      'Wenige Punkte (< 4) – die Schätzung ist unzuverlässig; weitere Messungen an verschiedenen Stellen im Suchgebiet durchführen.';

  @override
  String gradientEstimateLabel(String value, String unit) {
    return 'Geschätzter Gradient: $value $unit/m';
  }

  @override
  String get directionEstimateHint =>
      'Der Messwert steigt voraussichtlich in dieser Richtung.';

  @override
  String get sourceSearchDisclaimer =>
      'Die vorgeschlagene Richtung beruht auf einer einfachen linearen Gradientenschätzung aus den bisher in dieser Begehung erfassten Punkten. Bei verrauschten Felddaten, wenigen Punkten oder wenn die tatsächliche Quelle im Verhältnis zur Größe des Messgebiets weit entfernt ist, kann sie ungenau sein. Nur als Orientierung – sie ersetzt nicht die fachliche Beurteilung.';

  @override
  String get newMeasurementButton => 'Neue Messung';

  @override
  String get mapTitle => 'Karte';

  @override
  String get noPointsRecordedYet => 'Noch keine Messpunkte erfasst.';

  @override
  String get saveScreenshotTooltip => 'Screenshot für das Protokoll speichern';

  @override
  String get screenshotSavedMessage =>
      'Karte gespeichert – sie wird beim Export des Protokolls angehängt.';

  @override
  String screenshotErrorMessage(String error) {
    return 'Screenshot-Fehler: $error';
  }

  @override
  String valueLabel(String value, String unit) {
    return 'Wert: $value $unit';
  }

  @override
  String distanceFromSourceValue(String value) {
    return 'Entfernung von der Quelle: $value m';
  }

  @override
  String timestampLabel(String value) {
    return 'Zeit: $value';
  }

  @override
  String get sourcePositionLabel => 'Quellenposition';

  @override
  String get editButton => 'Bearbeiten';

  @override
  String get closeSurveyTitle => 'Begehung abschließen';

  @override
  String get closeSurveyConfirm =>
      'Nach dem Abschluss zeigt das Protokoll das heutige Datum als Endzeit. Die Punkte werden dadurch nicht gesperrt – sie können später noch bearbeitet werden.';

  @override
  String get closeSurveyButton => 'Abschließen';

  @override
  String get surveyClosedMessage => 'Begehung abgeschlossen.';

  @override
  String get listScreenshotSavedMessage =>
      'Listen-Screenshot gespeichert – er wird beim Export des Protokolls angehängt.';

  @override
  String exportErrorMessage(String error) {
    return 'Exportfehler: $error';
  }

  @override
  String importErrorMessage(String error) {
    return 'Importfehler: $error';
  }

  @override
  String protocolShareSubject(String title) {
    return 'Protokoll – $title';
  }

  @override
  String dataExportSubject(String title) {
    return 'Messpunkte (Daten) – $title';
  }

  @override
  String csvExportSubject(String title) {
    return 'Messpunkte (CSV) – $title';
  }

  @override
  String get importDoneTitle => 'Import abgeschlossen';

  @override
  String importedPointsMessage(int points, int instruments, int sources) {
    return '$points Punkte importiert.\n$instruments neue Messgeräte angelegt.\n$sources neue Strahlenquellen angelegt.';
  }

  @override
  String get okButton => 'OK';

  @override
  String get toolsTooltip => 'Werkzeuge';

  @override
  String get autoLogMenuItem => 'Automatische Aufzeichnung';

  @override
  String get captureListScreenshotMenuItem => 'Listen-Screenshot speichern';

  @override
  String get protocolFormatTitle => 'Protokollformat';

  @override
  String get protocolFormatWord => 'Word (.docx)';

  @override
  String get protocolFormatPdf => 'PDF';

  @override
  String get protocolIncludeImages => 'Bilder im Protokoll';

  @override
  String get protocolShrinkImages => 'Bilder verkleinern (max. 1600 px)';

  @override
  String get protocolAutoRotate => 'Bilder automatisch drehen (EXIF)';

  @override
  String get pointCopyTooltip => 'Kopie: neue Messung am gleichen Ort';

  @override
  String pointGroupLabel(String index, String total) {
    return '$index/$total Messungen';
  }

  @override
  String get sessionDoseLabel => 'Messungsdosis';

  @override
  String get dosimeterDoseLabel => 'Dosimeter';

  @override
  String get dosimeterValueLabel => 'Ausgewertete Dosis';

  @override
  String get includeInAnnualLabel => 'Zählt zur Jahresdosis';

  @override
  String get notCountedInAnnualLabel => 'nicht in der Jahresdosis';

  @override
  String get calcDoseFromPointsButton => 'Aus Messpunkten berechnen';

  @override
  String get calcDoseNeedTwoPoints =>
      'Mindestens 2 Dosisleistungspunkte sind nötig.';

  @override
  String calcDoseResultInfo(int count) {
    return 'Aus $count Punkten berechnet (lineare Interpolation)';
  }

  @override
  String get dosimetersButton => 'Dosimeter';

  @override
  String get addDosimeterButton => 'Dosimeter hinzufügen';

  @override
  String get dosimeterKindEpdGamma => 'EPD Gamma (elektronisch)';

  @override
  String get dosimeterKindEpdNeutron => 'EPD Neutron (elektronisch)';

  @override
  String get dosimeterKindTlOfficial => 'TL/OSL passiv (amtlich)';

  @override
  String get dosimeterKindTlWorkplace => 'TL/OSL passiv (Arbeitsplatz)';

  @override
  String get dosimeterTypeLabel => 'Typ';

  @override
  String get dosimeterIdentifierLabel => 'Kennung';

  @override
  String get dosimeterPersonLabel => 'Träger';

  @override
  String get dosimeterNobody => 'Nicht zugewiesen';

  @override
  String get dosimeterStartLabel => 'Anfangsstand';

  @override
  String get dosimeterEndLabel => 'Endstand';

  @override
  String get dosimeterEndBeforeStartError =>
      'Der Endstand darf nicht kleiner als der Anfangsstand sein.';

  @override
  String get noDosimetersYet =>
      'Für diese Messung gibt es noch keine Dosimeter.';

  @override
  String get dosimeterEditTitle => 'Dosimeter';

  @override
  String get dosimeterNoReading => 'keine Angabe';

  @override
  String get dosimeterDeleteTitle => 'Dosimeter löschen';

  @override
  String get dosimeterDeleteMessage => 'Diesen Dosimetereintrag löschen?';

  @override
  String get exportProtocolMenuItem => 'Protokoll exportieren';

  @override
  String get exportJsonMenuItem => 'Punkte exportieren (Daten, ZIP)';

  @override
  String get exportCsvMenuItem => 'Punkte exportieren (Tabelle, CSV)';

  @override
  String get importJsonMenuItem => 'Punkte importieren (ZIP / JSON)';

  @override
  String get newPointButton => 'Neuer Punkt';

  @override
  String sampleTakenListLabel(String date) {
    return 'Probenahme · $date';
  }

  @override
  String get unknownModbusError => 'Unbekannter Modbus-Fehler.';

  @override
  String get noValidPositionError => 'Keine gültige Position angegeben.';

  @override
  String get thresholdExceededTitle => 'Alarmschwelle überschritten';

  @override
  String thresholdExceededMessage(
    String value,
    String unit,
    String type,
    String threshold,
  ) {
    return 'Der Messwert ($value $unit) erreicht oder überschreitet die für $type eingestellte Schwelle ($threshold $unit).';
  }

  @override
  String get newPointTitle => 'Neuer Messpunkt';

  @override
  String get editPointTitle => 'Punkt bearbeiten';

  @override
  String get locationLabelFieldLabel => 'Ortsname';

  @override
  String get measuredValueLabel => 'Messwert';

  @override
  String get numberRequiredError => 'Eine Zahl eingeben';

  @override
  String get unitLabel => 'Einheit';

  @override
  String get instrumentLabel => 'Messgerät';

  @override
  String get addInstrumentTooltip => 'Neues Messgerät hinzufügen';

  @override
  String get queryingLabel => 'Abfrage läuft...';

  @override
  String modbusQueryButton(String name) {
    return 'Modbus-Abfrage ($name)';
  }

  @override
  String get sourcePositionSwitchLabel =>
      'Dies ist die Quellenposition (Maximalwert)';

  @override
  String get sampleTakenSwitchLabel =>
      'Hier wurde eine physische Probe genommen';

  @override
  String get sampleContainerLabel => 'Behälter-ID';

  @override
  String get sampleAmountLabel => 'Menge';

  @override
  String get sampleUnitLabel => 'Einheit';

  @override
  String get sampleUnitOther => 'Sonstige';

  @override
  String get sampleUnitCustomLabel => 'Name der Einheit';

  @override
  String get sampleAmountInvalid =>
      'Bitte eine Zahl eingeben (z. B. 2,5 oder 2.5)';

  @override
  String get sampleMethodLabel => 'Probenahmeverfahren';

  @override
  String get notesLabel => 'Notizen';

  @override
  String get takePhotoLabel => 'Foto aufnehmen';

  @override
  String get retakePhotoLabel => 'Foto ersetzen';

  @override
  String get chooseFromGalleryLabel => 'Aus der Galerie wählen';

  @override
  String get positionLabel => 'Position';

  @override
  String get latitudeLabel => 'Breitengrad';

  @override
  String get longitudeLabel => 'Längengrad';

  @override
  String get invalidValueError => 'Ungültig';

  @override
  String get liveGpsButton => 'Live-GPS';

  @override
  String get onMapButton => 'Auf der Karte';

  @override
  String get autoLogDisclaimer =>
      'Die Aufzeichnung läuft nur, solange dieser Bildschirm geöffnet ist. Sperrt das Telefon oder wechselt man die App, pausiert die Messung – nach der Rückkehr muss sie neu gestartet werden.';

  @override
  String get noModbusInstrumentMessage =>
      'Es ist kein über Modbus/TCP erreichbares Messgerät eingerichtet. In der Messgeräteliste eines hinzufügen (Schalter WLAN Modbus/TCP an, IP, Unit-ID und Registeradresse ausgefüllt).';

  @override
  String get triggerModeTime => 'Zeitbasiert';

  @override
  String get triggerModeDistance => 'Entfernungsbasiert';

  @override
  String get intervalSecondsLabel => 'Intervall (Sekunden)';

  @override
  String get distanceIntervalLabel => 'Entfernungsintervall (Meter)';

  @override
  String get connectingLabel => 'Verbindung wird hergestellt...';

  @override
  String get stopButton => 'Stopp';

  @override
  String get loggingRunningLabel => 'Aufzeichnung läuft...';

  @override
  String get loggingStoppedLabel => 'Aufzeichnung gestoppt';

  @override
  String capturedPointsLabel(int count) {
    return 'Erfasste Punkte: $count';
  }

  @override
  String lastValueLabel(String value, String unit) {
    return 'Letzter Wert: $value $unit';
  }

  @override
  String failedReadingsLabel(int count) {
    return 'Fehlgeschlagene Messwerte: $count';
  }

  @override
  String lastErrorSuffix(String error) {
    return ' (letzter Fehler: $error)';
  }

  @override
  String get intervalMinError =>
      'Das Intervall muss mindestens 1 Sekunde betragen.';

  @override
  String get distanceMinError =>
      'Die Entfernung muss mindestens 1 Meter betragen.';

  @override
  String modbusConnectErrorMessage(String error) {
    return 'Modbus-Verbindungsfehler: $error';
  }

  @override
  String get csvHeaderSerialNumber => 'Nr.';

  @override
  String get csvHeaderLocation => 'Ort';

  @override
  String get csvHeaderType => 'Typ';

  @override
  String get csvHeaderValue => 'Wert';

  @override
  String get csvHeaderUnit => 'Einheit';

  @override
  String get csvHeaderDistanceFromSource => 'Entfernung von der Quelle';

  @override
  String get csvHeaderInstrument => 'Messgerät';

  @override
  String get csvHeaderGpsLatitude => 'GPS-Breitengrad';

  @override
  String get csvHeaderGpsLongitude => 'GPS-Längengrad';

  @override
  String get csvHeaderGpsAccuracy => 'GPS-Genauigkeit';

  @override
  String get csvHeaderTimestamp => 'Zeitstempel';

  @override
  String get csvHeaderSample => 'Probenahme';

  @override
  String get csvHeaderNotes => 'Notizen';

  @override
  String get csvHeaderEstimatedActivity =>
      'Geschätzte Aktivität (aus der Messung)';

  @override
  String get csvHeaderAttachedSources => 'Zugeordnete Quelle(n)';

  @override
  String get csvHeaderCalculatedDoseRate => 'Berechnete Dosisleistung';

  @override
  String get csvHeaderDoseRateDifference => 'Differenz';

  @override
  String get csvYes => 'ja';

  @override
  String get csvNo => 'nein';

  @override
  String get importUnknownTypeWarning =>
      'Unbekannter Messtyp bei einem Punkt übersprungen.';

  @override
  String get importMissingGpsWarning =>
      'Ein Punkt wurde wegen fehlender GPS-Koordinate übersprungen.';

  @override
  String get manageSourcesLabel => 'Radioaktive Quelle(n) verwalten';

  @override
  String sourcesCountLabel(int count) {
    return '$count Quelle(n)';
  }

  @override
  String get radiationSourcesTitle => 'Quellen';

  @override
  String get newSourceButton => 'Quelle hinzufügen';

  @override
  String get newSourceTitle => 'Neue Quelle';

  @override
  String get editSourceTitle => 'Quelle bearbeiten';

  @override
  String get noSourcesRecordedYet =>
      'Diesem Punkt sind noch keine Quellen zugeordnet.';

  @override
  String get sourcesTooltip => 'Quellen';

  @override
  String get pointSourcesTitle => 'Quelle(n) an diesem Punkt';

  @override
  String get attachSourceButton => 'Quelle zuordnen';

  @override
  String get pickSourceTitle => 'Quelle wählen';

  @override
  String get noSourcesToAttach =>
      'Noch keine Quellen verfügbar – zuerst in der Quellenliste des Hauptbildschirms eine hinzufügen.';

  @override
  String get noSourcesYet =>
      'Noch keine Quellen hinzugefügt. Mit der Schaltfläche + hinzufügen.';

  @override
  String get enterDistanceDialogTitle => 'Entfernung eingeben';

  @override
  String get detachSourceConfirmTitle => 'Quelle lösen';

  @override
  String detachSourceConfirmMessage(String identifier) {
    return 'Quelle „$identifier“ von diesem Punkt lösen? Die Quelle bleibt im Register – nur diese Verknüpfung wird entfernt.';
  }

  @override
  String get detachButton => 'Lösen';

  @override
  String get totalCalculatedDoseRateLabel =>
      'Berechnete Gesamtdosisleistung (alle Quellen)';

  @override
  String sourcesUnknownNuclideSkippedNote(int count) {
    return '$count Quelle(n) haben ein unbekanntes Nuklid und sind in der Summe nicht enthalten.';
  }

  @override
  String get sourceIdentifierLabel => 'Eindeutige Kennung';

  @override
  String get nuclideLabel => 'Nuklid';

  @override
  String get customNuclideOption => 'Anderes (manuelle Eingabe)';

  @override
  String get customNuclideNameLabel => 'Nuklidname';

  @override
  String get activityAtManufactureLabel =>
      'Aktivität bei der Herstellung (MBq)';

  @override
  String get activityErrorPercentLabel => 'Aktivitätsunsicherheit (±%)';

  @override
  String get manufactureDateLabel => 'Herstellungsdatum';

  @override
  String get serviceLifeExpiryDateLabel => 'Ablauf der Nutzungsdauer';

  @override
  String get nextInspectionDateLabel => 'Nächster Prüftermin';

  @override
  String get sourceDistanceLabel => 'Entfernung vom Messpunkt (m)';

  @override
  String get asOfDateLabel => 'Stichtag der Aktivität';

  @override
  String get currentActivityResultLabel => 'Aktuelle Aktivität';

  @override
  String get calculatedDoseRateResultLabel => 'Berechnete Dosisleistung';

  @override
  String get measuredDoseRateResultLabel =>
      'Gemessene Dosisleistung (am Punkt)';

  @override
  String get doseRateDifferenceResultLabel =>
      'Differenz (gemessen − berechnet)';

  @override
  String get unknownNuclideDecayWarning =>
      'Unbekanntes Nuklid: Halbwertszeit und Gammakonstante sind nicht gespeichert, daher können aktuelle Aktivität und berechnete Dosisleistung nicht bestimmt werden. Die Quellendaten können trotzdem gespeichert werden, der Vergleich entfällt.';

  @override
  String get noMeasuredValueForComparisonNote =>
      'Für diesen Punkt ist kein Messwert erfasst – ein Vergleich ist nicht möglich.';

  @override
  String unrecognizedUnitForComparisonNote(String unit) {
    return 'Die Messeinheit ($unit) kann nicht automatisch umgerechnet werden – ein Vergleich ist nicht möglich.';
  }

  @override
  String get sourceExpiredWarning =>
      'Die Nutzungsdauer der Quelle ist abgelaufen.';

  @override
  String get deleteSourceConfirmTitle => 'Quelle löschen';

  @override
  String deleteSourceConfirmMessage(String identifier) {
    return 'Die Quelle „$identifier“ aus dem Register löschen? Sie wird dadurch auch von allen Punkten entfernt, denen sie zugeordnet ist. Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get sourceCalculationDisclaimer =>
      'Die berechneten Werte dienen nur als Orientierung und beruhen auf Standard-Gammakonstanten und Halbwertszeiten. Für amtliche Unterlagen anhand einer maßgeblichen Quelle prüfen.';

  @override
  String get estimatedActivityFromMeasurementLabel =>
      'Geschätzte Aktivität (aus dem Messwert)';

  @override
  String get personsTooltip => 'Personen';

  @override
  String get personsTitle => 'Personen';

  @override
  String get newPersonButton => 'Person hinzufügen';

  @override
  String get newPersonTitle => 'Neue Person';

  @override
  String get editPersonTitle => 'Person bearbeiten';

  @override
  String get noPersonsYet =>
      'Noch keine Personen hinzugefügt. Mit der Schaltfläche + hinzufügen.';

  @override
  String get personNameLabel => 'Name';

  @override
  String get medicalExamExpiryDateLabel => 'Ablauf der ärztlichen Untersuchung';

  @override
  String get trainingExpiryDateLabel => 'Ablauf der Unterweisung';

  @override
  String get deletePersonConfirmTitle => 'Person löschen';

  @override
  String deletePersonConfirmMessage(String name) {
    return '„$name“ aus dem Register löschen? Die Person wird dadurch auch aus allen Begehungen entfernt, denen sie zugeordnet ist. Das kann nicht rückgängig gemacht werden.';
  }

  @override
  String get sessionPersonsTitle => 'Personal dieser Begehung';

  @override
  String get noPersonsAttachedYet =>
      'Dieser Begehung sind noch keine Personen zugeordnet.';

  @override
  String get attachPersonButton => 'Person zuordnen';

  @override
  String get pickPersonTitle => 'Person wählen';

  @override
  String get noPersonsToAttach =>
      'Noch keine Person zum Hinzufügen verfügbar – zuerst in der Personenliste des Hauptbildschirms eine anlegen.';

  @override
  String get detachPersonConfirmTitle => 'Person entfernen';

  @override
  String detachPersonConfirmMessage(String name) {
    return '„$name“ aus dieser Begehung entfernen? Die Person bleibt im Register – nur diese Zuordnung wird entfernt.';
  }

  @override
  String get expiryNotificationsSectionTitle => 'Ablaufbenachrichtigungen';

  @override
  String get expiryNotificationsSwitchTitle =>
      'Über Ablaufdaten benachrichtigen';

  @override
  String get expiryNotificationsSwitchSubtitle =>
      'Für bevorstehende Ablaufdaten von Quellen (Nutzungsdauer, Prüfung) und Personen (ärztliche Untersuchung, Unterweisung), gesendet um 8:00 Uhr morgens.';

  @override
  String get expiryLeadTimeLabel => 'Wie weit im Voraus benachrichtigen';

  @override
  String get expiryLeadSameDay => 'Am selben Tag';

  @override
  String get expiryLeadOneDay => '1 Tag vorher';

  @override
  String get expiryLeadTwoDays => '2 Tage vorher';

  @override
  String get expiryLeadOneWeek => '1 Woche vorher';

  @override
  String get expiryLeadTwoWeeks => '2 Wochen vorher';

  @override
  String expiryLeadMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate vorher',
      one: '1 Monat vorher',
    );
    return '$_temp0';
  }

  @override
  String get expiryNotificationsPermissionDenied =>
      'Benachrichtigungen sind in den Telefoneinstellungen blockiert. Dort Benachrichtigungen für RadRecon erlauben.';

  @override
  String get expiryNotificationTitleToday => 'Läuft heute ab';

  @override
  String get expiryNotificationTitleUpcoming => 'Läuft bald ab';

  @override
  String get expiryNotificationChannelName => 'Ablaufbenachrichtigungen';

  @override
  String get expiryNotificationChannelDescription =>
      'Bevorstehende Ablaufdaten von Quellen und Personen';

  @override
  String get importRegistryCsv => 'CSV importieren';

  @override
  String get exportRegistryCsv => 'CSV exportieren';

  @override
  String get registryCsvExportSubject => 'RadRecon-Registerdaten (CSV)';

  @override
  String get duplicatePolicyTitle => 'Wenn ein passender Datensatz existiert';

  @override
  String get duplicateReplace => 'Vorhandenen Datensatz ersetzen';

  @override
  String get duplicateSkip => 'Passenden Datensatz überspringen';

  @override
  String get duplicateKeep => 'Als Duplikat importieren';

  @override
  String registryImportSummary(int imported, int replaced, int skipped) {
    return 'Importiert: $imported, ersetzt: $replaced, übersprungen: $skipped';
  }

  @override
  String get modbusTestConnectionButton => 'Verbindung testen';

  @override
  String get modbusTestingLabel => 'Test läuft...';

  @override
  String get modbusTestSuccessTitle => 'Verbindung erfolgreich';

  @override
  String get modbusTestFailureTitle => 'Verbindung fehlgeschlagen';

  @override
  String modbusTestValue(String value) {
    return 'Wert: $value';
  }

  @override
  String modbusTestPosition(String lat, String lon) {
    return 'Breite: $lat, Länge: $lon';
  }

  @override
  String missingFieldMessage(String field) {
    return 'Bitte ausfüllen: $field';
  }

  @override
  String get errorTitle => 'Fehler';

  @override
  String modbusReadErrorWithCode(String code) {
    return 'Modbus-Fehler beim Lesen: $code';
  }

  @override
  String get instrumentDidNotSendValidValue =>
      'Das Messgerät hat keinen gültigen Wert gesendet.';

  @override
  String get gpsPositionReadFailed =>
      'Die GPS-Position konnte nicht vom Messgerät gelesen werden.';

  @override
  String get instrumentIPAddressNotSet =>
      'IP-Adresse des Messgeräts nicht festgelegt.';

  @override
  String get modbusUnitIdNotSet => 'Modbus-Unit-ID nicht festgelegt.';

  @override
  String get registerAddressNotSet => 'Registeradresse nicht festgelegt.';

  @override
  String get failedToConnectToInstrument =>
      'Verbindung zum Messgerät fehlgeschlagen.';

  @override
  String connectionErrorWithDetails(String error) {
    return 'Verbindungsfehler: $error';
  }

  @override
  String get modbusAccessIncomplete =>
      'Die Modbus-Zugangsdaten des Messgeräts sind unvollständig (IP, Unit-ID, Registeradresse).';

  @override
  String get noDisplayableContentForScreenshot =>
      'Kein darstellbarer Inhalt für den Screenshot.';

  @override
  String get failedToConvertScreenshotToPng =>
      'Der Screenshot konnte nicht in PNG umgewandelt werden.';

  @override
  String get doseSourceOnline => 'Online (vom Detektor)';

  @override
  String get doseSourceManual => 'Manuell';

  @override
  String get doseSourcePassive => 'Passive Dosimetrie';

  @override
  String annualDoseLabel(int year) {
    return 'Dosis $year';
  }

  @override
  String get doseYearLabel => 'Jahr';

  @override
  String doseBreakdownLabel(String online, String manual, String passive) {
    return 'online $online · manuell $manual · passiv $passive';
  }

  @override
  String personDosesTitle(String name) {
    return 'Dosen – $name';
  }

  @override
  String get personDosesTooltip => 'Dosen verwalten';

  @override
  String get noDosesYet => 'Für dieses Jahr noch keine Dosiseinträge.';

  @override
  String get addPassiveDoseButton => 'Passive Dosimetrie hinzufügen';

  @override
  String get newPassiveDoseTitle => 'Neue passive Dosimetrie';

  @override
  String get editDoseTitle => 'Dosis bearbeiten';

  @override
  String get doseValueLabel => 'Dosis';

  @override
  String get dosePeriodStartLabel => 'Beginn des Auswertezeitraums';

  @override
  String get dosePeriodEndLabel => 'Ende des Auswertezeitraums';

  @override
  String get dosePeriodEndBeforeStartError =>
      'Das Ende darf nicht vor dem Beginn liegen.';

  @override
  String get doseTotalLabel => 'Gesamt';

  @override
  String get doseDeleteConfirmTitle => 'Dosiseintrag löschen';

  @override
  String get doseDeleteConfirmMessage =>
      'Diesen Dosiseintrag löschen? Das kann nicht rückgängig gemacht werden.';

  @override
  String sessionDoseDialogTitle(String name) {
    return 'Dosis von $name';
  }

  @override
  String get onlineDoseLabel => 'Online-Dosis';

  @override
  String get manualDoseLabel => 'Manuelle Dosis';

  @override
  String get closeSurveyDosesTitle => 'Dosen prüfen';

  @override
  String get closeSurveyDosesHint =>
      'Vor dem Abschluss die Dosis jedes Teilnehmers prüfen oder korrigieren.';

  @override
  String autoLogDoseSaved(int count, String dose) {
    return 'Dosis für $count Person(en) gespeichert: $dose';
  }

  @override
  String autoLogDoseNoPersons(String dose) {
    return 'Die gemessene Dosis ($dose) wurde nicht gespeichert, da dieser Begehung keine Person zugeordnet ist.';
  }

  @override
  String autoLogDoseLabel(String dose) {
    return 'Integrierte Dosis: $dose';
  }

  @override
  String autoLogDoseGaps(int count) {
    return '$count längere Datenlücke(n) während der Messung';
  }

  @override
  String get autoLogDoseOnlyDoseRate =>
      'Die Dosis kann nur aus Dosisleistungsmessungen berechnet und gespeichert werden.';

  @override
  String get importPersonDosesCsv => 'Dosen importieren (CSV)';

  @override
  String get exportPersonDosesCsv => 'Dosen exportieren (CSV)';

  @override
  String get dataManagementSectionTitle => 'Datenverwaltung';

  @override
  String get saveDatabaseButton => 'Datenbank in Datei speichern';

  @override
  String get loadDatabaseButton => 'Datenbank aus Datei laden';

  @override
  String get clearDatabaseButton => 'Datenbank löschen';

  @override
  String get companySwitchButton => 'Firma wechseln';

  @override
  String get dataManagementHint =>
      'Die Sicherungsdatei enthält alle Daten einschließlich Fotos, sodass man damit auf ein neues Telefon umziehen oder die Daten mehrerer Firmen getrennt halten kann.';

  @override
  String get saveDatabaseSubject => 'RadRecon-Datenbanksicherung';

  @override
  String databaseSavedMessage(String path) {
    return 'Datenbank gespeichert: $path';
  }

  @override
  String get loadDatabaseConfirmTitle => 'Datenbank laden';

  @override
  String get loadDatabaseConfirmBody =>
      'Beim Laden werden alle aktuell auf diesem Gerät vorhandenen Daten überschrieben. Zuerst sichern, falls sie noch gebraucht werden. Fortfahren?';

  @override
  String get loadButton => 'Laden';

  @override
  String databaseLoadedMessage(String name) {
    return 'Geladen: $name';
  }

  @override
  String get clearDatabaseConfirmTitle => 'Datenbank löschen';

  @override
  String get clearDatabaseConfirmBody =>
      'Alle Begehungen, Messpunkte, Messgeräte, Quellen, Personen und Fotos werden dauerhaft von diesem Gerät gelöscht. Das kann nicht rückgängig gemacht werden – zuerst eine Sicherung erstellen!';

  @override
  String get databaseClearedMessage => 'Datenbank gelöscht.';

  @override
  String get companySwitchTitle => 'Firma wechseln';

  @override
  String get activeCompanyLabel => 'Aktive Firma';

  @override
  String get companiesFolderLabel => 'Firmenordner';

  @override
  String get chooseFolderButton => 'Ordner wählen';

  @override
  String get resetFolderButton => 'Zurück zum Standardordner';

  @override
  String get noCompaniesYet =>
      'In diesem Ordner sind noch keine Firmen gespeichert. Die aktive Firma wird beim ersten Wechsel automatisch gespeichert, oder mit den Schaltflächen oben eine neue anlegen / eine Sicherungsdatei hinzufügen.';

  @override
  String companyBackupInfo(String date) {
    return 'Gespeichert: $date';
  }

  @override
  String get newCompanyButton => 'Neue Firma';

  @override
  String get newCompanyDialogTitle => 'Neue Firma anlegen';

  @override
  String get companyNameLabel => 'Firmenname';

  @override
  String get companyNameExistsMessage =>
      'Eine Firma mit diesem Namen existiert bereits.';

  @override
  String get createButton => 'Anlegen';

  @override
  String get addCompanyFromFileButton => 'Firma aus Sicherungsdatei hinzufügen';

  @override
  String get companySwitchConfirmTitle => 'Firma wechseln';

  @override
  String companySwitchConfirmBody(String company, String active) {
    return 'Zu $company wechseln? Die aktuellen Daten werden automatisch unter $active gespeichert.';
  }

  @override
  String get companySwitchAction => 'Wechseln';

  @override
  String companySwitchedMessage(String name) {
    return 'Aktive Firma: $name';
  }

  @override
  String get deleteCompanyBackupTitle => 'Sicherung löschen';

  @override
  String deleteCompanyBackupBody(String name) {
    return 'Die Sicherung von $name aus dem Ordner löschen? Die aktuell geladenen Daten sind nicht betroffen.';
  }

  @override
  String get importPersonCsv => 'Personen importieren (CSV)';

  @override
  String get exportPersonCsv => 'Personen exportieren (CSV)';

  @override
  String get privateFolderHint =>
      'Die App verwendet derzeit ihren eigenen privaten Ordner, auf den andere Apps nicht zugreifen können. Einen Ordner (z. B. Downloads oder Google Drive) wählen, um die Sicherungen über den Dateimanager zu erreichen.';

  @override
  String get contributorsTitle => 'Mitwirkende';

  @override
  String get contributorsThanks =>
      'Vielen Dank an alle, die beim Testen, Entwickeln, Übersetzen und Prüfen von RadRecon helfen. RadRecon ist eine gemeinnützige Bürgerinitiative, die von Freiwilligen entwickelt wird.';

  @override
  String get contributorsOrganizationsTitle => 'Organisationen und Unternehmen';

  @override
  String get contributorsPeopleTitle => 'Personen';

  @override
  String get contributorsEmpty => 'Die Liste ist noch leer. Sei der Erste!';

  @override
  String get contributorsLoadError => 'Die Liste konnte nicht geladen werden.';

  @override
  String get contributorsJoinHint =>
      'Du möchtest aufgeführt werden? Melde dich als Freiwilliger an und teile uns mit, wie du erscheinen möchtest:';

  @override
  String get contributorsCopyLink => 'Link kopieren';

  @override
  String get contributorsLinkCopied => 'Link kopiert.';

  @override
  String get contributorRoleTesting => 'Testen';

  @override
  String get contributorRoleDevelopment => 'Entwicklung';

  @override
  String get contributorRoleReview => 'Fachliche Prüfung';

  @override
  String get contributorRoleTranslation => 'Übersetzung';

  @override
  String get contributorRoleOther => 'Sonstiges';

  @override
  String get regulatoryProfileLabel => 'Regulatorisches Profil';

  @override
  String get regulatoryProfileInternational => 'International (IAEA)';

  @override
  String get regulatoryProfileHungary => 'Ungarn (OAH)';

  @override
  String get classificationTitle => 'Einstufung (D, R, Freigrenze)';

  @override
  String get classificationDisclaimer =>
      'Richtwertberechnung aus Nuklidtabellen und der aktuellen (zerfallskorrigierten) Aktivität. Die amtliche Einstufung bestimmen das geltende Recht und die Behörde. Die Laborklasse nach MSZ 62-7 ist ein aus der Aktivität abgeleiteter Richtwert.';

  @override
  String get classificationUnsealedWork =>
      'Regelmäßige Arbeit mit offenen Quellen';

  @override
  String get classificationOutsideWorkplace =>
      'Verwendung außerhalb des Strahlenarbeitsplatzes';

  @override
  String get classificationTotal => 'Summe (gewählte Quellen)';

  @override
  String get classificationPhysCat => 'Kategorie des physischen Schutzes';

  @override
  String get classificationProtCat => 'Strahlenschutzkategorie';

  @override
  String get classificationUnknownCount =>
      'Quellen ohne R (unbekanntes Nuklid)';

  @override
  String get classificationActivity => 'Aktivität';

  @override
  String get classificationNotDecayCorrected => 'nicht zerfallskorrigiert';

  @override
  String get classificationDInfinite => 'D = ∞ (trägt nicht zu R bei)';

  @override
  String get classificationDUnknown =>
      'Kein D-Wert für dieses Nuklid, R kann nicht berechnet werden';

  @override
  String get classificationExemptUnknown =>
      'Keine Freigrenzen für dieses Nuklid';

  @override
  String get classificationExemptActivity => 'Freigestellte Aktivität';

  @override
  String get classificationSpecificConc =>
      'Spezifische Freigrenzenkonzentration';

  @override
  String get classificationGeneralConc => 'allgemein';

  @override
  String get classificationBelowExempt =>
      'Die Aktivität liegt bei oder unter der freigestellten Aktivität';

  @override
  String get classificationAboveExempt =>
      'Die Aktivität liegt über der freigestellten Aktivität';

  @override
  String get classificationProtLevel => 'Stufe des physischen Schutzes';

  @override
  String get classificationAdrConsignmentLimit =>
      'Grenze für freigestellte Versandstücke';

  @override
  String get classificationAdrBelow =>
      'die Aktivität liegt darunter (nicht Klasse 7)';

  @override
  String get classificationAdrAbove =>
      'die Aktivität liegt darüber (auch die Konzentration ist relevant)';

  @override
  String get classificationLabIndustrial => 'Industrielabor';

  @override
  String get classificationLabMedical => 'Medizinisches Labor';

  @override
  String get classificationLabAboveIII => '> III';

  @override
  String get classificationLabOps => 'Zulässige Arbeitsarten';

  @override
  String get classificationLabUnknown =>
      'MSZ 62-7: kein AM-Wert für dieses Nuklid';

  @override
  String get autoLogChartTitle => 'Messwert über die Zeit';

  @override
  String get gpsAverageButton => 'Gemitteltes GPS';

  @override
  String get gpsAverageTitle => 'Positionsmittelung';

  @override
  String get gpsAverageHint =>
      'Während der Messung an einer Stelle ruhig stehen bleiben. Eine längere Mittelungszeit liefert ein verlässlicheres Ergebnis; unter freiem Himmel ist es am besten. Die Messwerte werden nach ihrer Genauigkeit gewichtet, Ausreißer werden verworfen.';

  @override
  String get gpsAverageStart => 'Start';

  @override
  String get gpsAverageUse => 'Übernehmen';

  @override
  String get gpsAverageSamples => 'Messwerte';

  @override
  String get gpsAverageCurrent => 'Aktuelle Genauigkeit';

  @override
  String get gpsAverageResult => 'Geschätzte Genauigkeit des Mittelwerts';

  @override
  String get modbusAverageButton => 'Mittelwertmessung';

  @override
  String get modbusAverageRunning => 'Mittelung läuft';

  @override
  String get modbusAverageDone => 'Fertig';

  @override
  String get modbusAverageTooFew =>
      'Für die Berechnung der Messunsicherheit sind mindestens 2 gültige Messwerte nötig; nur der Wert wurde übernommen.';

  @override
  String get modbusNoChannelForType =>
      'Für diesen Messwerttyp ist an diesem Messgerät kein Modbus-Register eingerichtet.';

  @override
  String get modbusChannelsTitle => 'Messgrößen und Register';

  @override
  String get modbusChannelsHelper =>
      'Pro Messwerttyp kann ein Register und eine Einheit angegeben werden. Abfrage, Mittelung und automatische Protokollierung lesen das Register des gewählten Typs.';

  @override
  String get modbusAddChannelButton => 'Register hinzufügen';

  @override
  String get modbusDuplicateChannelType =>
      'Für diese Größe ist bereits ein Register angelegt. Pro Typ ist nur eines erlaubt.';

  @override
  String get modbusChannelsRequired =>
      'Geben Sie mindestens ein Modbus-Register an.';

  @override
  String get measurementErrorLabel => 'Messunsicherheit (±)';

  @override
  String get measurementErrorHelper =>
      'Bei einer Mittelwertmessung ist dies die Standardunsicherheit des Mittelwerts (1σ); bei manuell eingegebenen Werten kann sie auch von Hand eingetragen werden. Sie erscheint im Protokoll.';

  @override
  String get measurementAveragedLabel => 'Mittelwertmessung';

  @override
  String get csvHeaderValueError => 'Messunsicherheit (±)';

  @override
  String get csvHeaderAveraging => 'Mittelung (Messwerte; s)';

  @override
  String get helpManualTitle => 'Hilfe (Benutzerhandbuch)';

  @override
  String get helpManualOpenError =>
      'Das Handbuch konnte nicht geöffnet werden.';

  @override
  String get appVersionLabel => 'Version';

  @override
  String get appUpdateTitle => 'Neue Version verfügbar';

  @override
  String appUpdateAvailableMessage(String version) {
    return 'Version $version ist verfügbar. Aktualisiere die App für die neuesten Verbesserungen.';
  }

  @override
  String appUpdateRequiredMessage(String version) {
    return 'Diese Version wird nicht mehr unterstützt. Aktualisiere auf Version $version, um fortzufahren.';
  }

  @override
  String get appUpdateLater => 'Später';

  @override
  String get appUpdateNow => 'Aktualisieren';

  @override
  String get rrRoleSurveyor => 'Messperson';

  @override
  String get rrRoleVictim => 'Betroffene Person / Opfer';

  @override
  String get rrTriageNone => 'Nicht eingestuft';

  @override
  String get rrTriageRed => 'Rot – sofortige Behandlung';

  @override
  String get rrTriageYellow => 'Gelb – aufschiebbare Behandlung';

  @override
  String get rrTriageGreen => 'Grün – leichte Verletzung';

  @override
  String get rrTriageBlack => 'Schwarz – verstorben / keine Behandlung';

  @override
  String get rrConditionInjury => 'Verletzung';

  @override
  String get rrConditionIllness => 'Erkrankung';

  @override
  String get rrAffectedPrefix => 'Betroffen';

  @override
  String get rrEditStatusTooltip => 'Rolle, Triage, Verletzungen';

  @override
  String get rrRoleLabel => 'Rolle';

  @override
  String get rrTriageCategoryLabel => 'Triage-Kategorie';

  @override
  String get rrInjuriesAndIllnesses => 'Verletzungen und Erkrankungen';

  @override
  String get rrDescriptionHint => 'Beschreibung';

  @override
  String get rrAddItem => 'Eintrag hinzufügen';

  @override
  String get rrDeleteTooltip => 'Löschen';

  @override
  String get rrMeteoSection => 'Meteorologie (optional)';

  @override
  String get rrMetTemp => 'Lufttemperatur (°C)';

  @override
  String get rrMetHumidity => 'Relative Luftfeuchtigkeit (%)';

  @override
  String get rrMetPressure => 'Luftdruck (hPa)';

  @override
  String get rrMetWind => 'Windgeschwindigkeit (m/s)';

  @override
  String get rrMetWindDir => 'Windrichtung (°)';

  @override
  String get rrMetGust => 'Windböe (m/s)';

  @override
  String get rrMetPrecipIntensity => 'Niederschlagsintensität (mm/h)';

  @override
  String get rrMetSolar => 'Sonneneinstrahlung (W/m²)';

  @override
  String get rrMetCloud => 'Bewölkung (Achtel, 0–8)';

  @override
  String get rrMetVisibility => 'Sichtweite (m)';

  @override
  String get rrMetSoil => 'Bodenfeuchte (%)';

  @override
  String get rrMetAerosol => 'Aerosolkonzentration (µg/m³)';

  @override
  String get rrPrecipState => 'Niederschlagszustand';

  @override
  String get rrPrecipNone => 'Kein Niederschlag';

  @override
  String get rrPrecipDrizzle => 'Nieselregen';

  @override
  String get rrPrecipRain => 'Regen';

  @override
  String get rrPrecipSnow => 'Schnee';

  @override
  String get rrPrecipSleet => 'Schneeregen';

  @override
  String get rrPrecipHail => 'Hagel';

  @override
  String get rrMetOther => 'Sonstige Beobachtung';

  @override
  String get rrGasSection => 'Gasmessung';

  @override
  String get rrAddGas => 'Gas hinzufügen';

  @override
  String get rrGasSpecies => 'Verbindung';

  @override
  String get rrGasOther => 'Sonstige';

  @override
  String get rrGasOtherName => 'Name der Verbindung';

  @override
  String get rrFormulaLabel => 'Formel';

  @override
  String get rrGasConcentration => 'Konzentration';

  @override
  String get rrGasUnit => 'Einheit';

  @override
  String get rrInvalidValue => 'Ungültiger Wert';

  @override
  String get rrGasAmmonia => 'Ammoniak';

  @override
  String get rrGasBenzene => 'Benzol';

  @override
  String get rrGasPhosphine => 'Phosphin';

  @override
  String get rrGasPhosgene => 'Phosgen';

  @override
  String get rrGasHydrogen => 'Wasserstoff';

  @override
  String get rrGasHydrogenCyanide => 'Blausäure';

  @override
  String get rrGasVoc => 'Flüchtige organische Verbindungen';

  @override
  String get rrGasSulfurDioxide => 'Schwefeldioxid';

  @override
  String get rrGasSulfurHexafluoride => 'Schwefelhexafluorid';

  @override
  String get rrGasHydrogenSulfide => 'Schwefelwasserstoff';

  @override
  String get rrGasChlorine => 'Chlor';

  @override
  String get rrGasMethane => 'Methan';

  @override
  String get rrGasMethanol => 'Methanol';

  @override
  String get rrGasMethylSalicylate => 'Methylsalicylat';

  @override
  String get rrGasNitricOxide => 'Stickstoffmonoxid';

  @override
  String get rrGasNitrogenDioxide => 'Stickstoffdioxid';

  @override
  String get rrGasNitrogenOxides => 'Stickoxide';

  @override
  String get rrGasOxygen => 'Sauerstoff';

  @override
  String get rrGasOzone => 'Ozon';

  @override
  String get rrGasPropane => 'Propan';

  @override
  String get rrGasCarbonDioxide => 'Kohlendioxid';

  @override
  String get rrGasCarbonMonoxide => 'Kohlenmonoxid';

  @override
  String get rrGasToluene => 'Toluol';

  @override
  String get rrGasTributylPhosphate => 'Tributylphosphat';

  @override
  String get measurementTypeMeteorology => 'Meteorologie';

  @override
  String get measurementTypeGasMeasurement => 'Gasmessung';

  @override
  String get mapAreaButtonTooltip => 'Gebiet markieren';

  @override
  String get mapAreaListTooltip => 'Markierte Gebiete';

  @override
  String get mapAreaNewTitle => 'Neues Gebiet';

  @override
  String get mapAreaNameLabel => 'Name (z. B. Vermessenes Gebiet)';

  @override
  String get mapAreaNameRequired => 'Geben Sie den Gebietsnamen ein.';

  @override
  String get mapAreaShapeLabel => 'Form';

  @override
  String get mapAreaPolygon => 'Polygon';

  @override
  String get mapAreaCircle => 'Kreis';

  @override
  String get mapAreaColorLabel => 'Farbe';

  @override
  String get mapAreaStartDrawing => 'Zeichnen';

  @override
  String get mapAreaHintPolygon =>
      'Tippen Sie auf die Eckpunkte und drücken Sie dann „Fertig“.';

  @override
  String get mapAreaHintCircle =>
      'Tippen Sie auf den Mittelpunkt und dann auf einen Randpunkt, um den Radius festzulegen.';

  @override
  String get mapAreaMinPointsError => 'Mindestens 3 Eckpunkte sind nötig.';

  @override
  String get mapAreaCircleIncomplete => 'Markieren Sie Mittelpunkt und Radius.';

  @override
  String get mapAreaUndo => 'Rückgängig';

  @override
  String get mapAreaDone => 'Fertig';

  @override
  String get mapAreaNoAreas => 'Keine markierten Gebiete.';

  @override
  String get mapAreaDeleteConfirm => 'Das ausgewählte Gebiet löschen?';

  @override
  String get mapAreaDeleteTooltip => 'Gebiet löschen';

  @override
  String get unitConverterTitle => 'Einheitenrechner';

  @override
  String get unitConverterCategoryLabel => 'Größe';

  @override
  String get unitConverterValueLabel => 'Wert';

  @override
  String get unitConverterFromLabel => 'Ausgangseinheit';

  @override
  String get unitConverterMolarMassLabel => 'Molare Masse (g/mol)';

  @override
  String get unitConverterMolarMassHint =>
      'Für die Umrechnung zwischen Massen- und Volumenkonzentration ist die molare Masse nötig, z. B. CO: 28,01. Berechnet bei 25 °C, 1 atm.';

  @override
  String get unitConverterNeedsMolarMass =>
      'Geben Sie die molare Masse ein, um zwischen Masse- und Volumeneinheiten umzurechnen.';

  @override
  String get unitConverterEnterValue => 'Geben Sie einen Wert ein.';

  @override
  String get unitConverterTapHint =>
      'Tippen Sie auf eine Zeile: Der Wert wird in diese Einheit umgerechnet und sie wird zur Ausgangseinheit.';

  @override
  String get unitConverterGasNote =>
      'Die Einheit %UEG der Gaskonzentration kann nicht umgerechnet werden, da sie vom Grenzwert des Gases abhängt.';

  @override
  String get unitCatDose => 'Dosis';

  @override
  String get unitCatDoseRate => 'Dosisleistung';

  @override
  String get unitCatActivity => 'Aktivität';

  @override
  String get unitCatActivityConcentration => 'Aktivitätskonzentration';

  @override
  String get unitCatSurfaceContamination => 'Flächenkontamination';

  @override
  String get unitCatCountRate => 'Zählrate';

  @override
  String get unitCatLength => 'Länge';

  @override
  String get unitCatArea => 'Fläche';

  @override
  String get unitCatVolume => 'Volumen';

  @override
  String get unitCatMass => 'Masse';

  @override
  String get unitCatTemperature => 'Temperatur';

  @override
  String get unitCatPressure => 'Druck';

  @override
  String get unitCatSpeed => 'Geschwindigkeit';

  @override
  String get unitCatTime => 'Zeit';

  @override
  String get unitCatIrradiance => 'Bestrahlungsstärke';

  @override
  String get unitCatRainRate => 'Niederschlagsintensität';

  @override
  String get unitCatMassConcentration => 'Massenkonzentration (Aerosol)';

  @override
  String get unitCatGasConcentration => 'Gaskonzentration';

  @override
  String get unitConverterGasPick => 'Gas wählen (füllt die molare Masse aus)';

  @override
  String get decayCalcTitle => 'Zerfallsrechner';

  @override
  String get decayCalcIsotope => 'Isotop';

  @override
  String get decayCalcCustom => 'Andere (eigene Halbwertszeit)';

  @override
  String get decayCalcHalfLife => 'Halbwertszeit';

  @override
  String get decayCalcInitialActivity => 'Anfangsaktivität';

  @override
  String get decayCalcElapsed => 'Verstrichene Zeit';

  @override
  String get decayCalcTargetActivity => 'Zielaktivität';

  @override
  String get decayCalcModeForward => 'Aktivität nach Zeit t';

  @override
  String get decayCalcModeBackward => 'Zeit bis zur Zielaktivität';

  @override
  String get decayCalcDistance => 'Abstand (m, optional)';

  @override
  String get decayCalcResultActivity => 'Aktivität';

  @override
  String get decayCalcResultRemaining => 'Verbleibender Anteil';

  @override
  String get decayCalcResultHalfLives => 'Anzahl der Halbwertszeiten';

  @override
  String get decayCalcResultDoseRate => 'Dosisleistung im Abstand';

  @override
  String get decayCalcResultTime => 'Erforderliche Zeit';

  @override
  String get decayCalcErrorTarget =>
      'Die Zielaktivität muss positiv und kleiner als die Anfangsaktivität sein.';

  @override
  String get decayCalcNeedsInput => 'Geben Sie die Zahlen ein.';

  @override
  String get decayCalcNoHalfLife => 'Geben Sie die Halbwertszeit ein.';

  @override
  String get decayCalcNote =>
      'Reiner exponentieller Zerfall; Tochternuklide und andere Strahlung sind nicht berücksichtigt.';

  @override
  String get doseLimitTitle => 'Jährliches Dosislimit';

  @override
  String get doseLimitCategoryOccupational => 'Beruflich exponiert';

  @override
  String get doseLimitCategoryPublic => 'Bevölkerung';

  @override
  String get doseLimitSourceOah => 'OAH-Verordnung 2/2022 (IV. 29.)';

  @override
  String get doseLimitSourceIaea => 'IAEA GSR Part 3';

  @override
  String get doseLimitUsedLabel => 'ausgelastet';

  @override
  String get doseLimitStatusOk => 'innerhalb des Grenzwerts';

  @override
  String get doseLimitStatusWarning => 'Warnstufe erreicht';

  @override
  String get doseLimitStatusExceeded => 'Grenzwert überschritten';

  @override
  String get doseLimitNote =>
      'Einjahresprüfung; die fünfjährige Mittelung nach IAEA wird nicht berücksichtigt.';

  @override
  String get displayUnitsHint =>
      'Anzeige und Protokoll verwenden diese Einheiten. Datenexporte (CSV, ZIP) und Sicherungen behalten immer die gespeicherte Einheit.';

  @override
  String get displayDoseUnitLabel => 'Einheit der Personendosis';

  @override
  String get displayDoseAutoOption => 'Automatisch (µSv, ab 1 mSv)';

  @override
  String get displaySurfaceUnitLabel => 'Einheit der Flächenkontamination';

  @override
  String get displayTemperatureUnitLabel => 'Temperatureinheit';

  @override
  String get displayPressureUnitLabel => 'Druckeinheit';

  @override
  String get displayWindUnitLabel => 'Windgeschwindigkeitseinheit';

  @override
  String get protoTitle => 'Protokoll der Strahlenmessung im Gelände';

  @override
  String get protoCompany => 'Unternehmen';

  @override
  String get protoSurveyName => 'Bezeichnung der Messung';

  @override
  String get protoLocation => 'Messort';

  @override
  String get protoStarted => 'Messbeginn';

  @override
  String get protoClosed => 'Messende';

  @override
  String get protoNotes => 'Bemerkung';

  @override
  String get protoOngoing => 'laufend';

  @override
  String get protoDate => 'Datum';

  @override
  String get protoSignature => 'Unterschrift';

  @override
  String get protoSurveyedBy => 'Durchgeführt von';

  @override
  String get protoColon => ': ';

  @override
  String get protoDecimalSep => ',';

  @override
  String get protoDateTimeFormat => 'dd.MM.yyyy HH:mm';

  @override
  String get protoDateFormat => 'dd.MM.yyyy';

  @override
  String get protoPointsHeading => 'Messpunkte';

  @override
  String get protoSourceHeading => 'Quellenanalyse';

  @override
  String get protoNoSourcePoints =>
      'Kein Messpunkt mit zugeordneter Quelle oder Aktivitätsschätzung.';

  @override
  String get protoSourceNote =>
      'Aufgeführt werden nur Messpunkte mit zugeordneter Quelle oder Aktivitätsschätzung. Die berechneten Werte dienen nur der Information.';

  @override
  String get protoDosimeterHeading => 'Dosimeter';

  @override
  String get protoVictimsHeading => 'Betroffene Personen (Opfer)';

  @override
  String get protoAreasHeading => 'Markierte Bereiche';

  @override
  String get protoMeteoHeading => 'Meteorologie';

  @override
  String get protoGasHeading => 'Gasmessung';

  @override
  String get protoPhotosHeading => 'Fotos';

  @override
  String get protoScreenshotsHeading => 'Bildschirmfotos';

  @override
  String get protoPhotoUnreadable => '(Foto nicht lesbar)';

  @override
  String get protoNoDosimeter => 'Kein Dosimeter erfasst';

  @override
  String get protoYes => 'ja';

  @override
  String get protoNo => 'nein';

  @override
  String get protoColType => 'Typ';

  @override
  String get protoColValue => 'Wert';

  @override
  String get protoColUnit => 'Einheit';

  @override
  String protoColDistance(String unit) {
    return 'Abstand zur Quelle ($unit)';
  }

  @override
  String get protoColInstrument => 'Messgerät';

  @override
  String get protoColGps => 'GPS-Koordinaten';

  @override
  String protoColGpsAccuracy(String unit) {
    return 'GPS-Genauigkeit ($unit)';
  }

  @override
  String get protoColTime => 'Zeitpunkt';

  @override
  String get protoColPhoto => 'Fotodatei';

  @override
  String get protoColEstActivity => 'Geschätzte Aktivität (aus Messung)';

  @override
  String get protoColAttached => 'Zugeordnete Quelle(n)';

  @override
  String get protoColCalcTotal => 'Berechnete Dosisleistung';

  @override
  String get protoColMeasured => 'Gemessene Dosisleistung';

  @override
  String get protoColDiff => 'Abweichung';

  @override
  String get protoColIdentifier => 'Kennung';

  @override
  String get protoColWearer => 'Träger';

  @override
  String get protoColReading => 'Stand (Anfang → Ende)';

  @override
  String get protoColDose => 'Dosis';

  @override
  String get protoColCounted => 'Angerechnet';

  @override
  String get protoColFormula => 'Formel';

  @override
  String get protoColName => 'Name';

  @override
  String get protoColTriage => 'Triage';

  @override
  String get protoColInjuries => 'Verletzungen';

  @override
  String get protoColIllnesses => 'Erkrankungen';

  @override
  String get protoColAreaName => 'Bezeichnung des Bereichs';

  @override
  String get protoColShape => 'Form';

  @override
  String get protoColGeometry => 'Geometrie';

  @override
  String get protoColAreaSize => 'Fläche (m²)';

  @override
  String protoColTemp(String unit) {
    return 'Temp. ($unit)';
  }

  @override
  String get protoColHumidity => 'Feuchte (%)';

  @override
  String protoColPressure(String unit) {
    return 'Druck ($unit)';
  }

  @override
  String protoColWind(String unit) {
    return 'Wind ($unit)';
  }

  @override
  String get protoColWindDir => 'Windrichtung (°)';

  @override
  String protoColGust(String unit) {
    return 'Böe ($unit)';
  }

  @override
  String get protoColPrecip => 'Niederschlag';

  @override
  String get protoColPrecipIntensity => 'Niederschlagsrate (mm/h)';

  @override
  String get protoColSolar => 'Sonnenstrahlung (W/m²)';

  @override
  String get protoColCloud => 'Bewölkung (Achtel)';

  @override
  String get protoColVisibility => 'Sichtweite (m)';

  @override
  String get protoColSoil => 'Bodenfeuchte (%)';

  @override
  String get protoColAerosol => 'Aerosol (µg/m³)';

  @override
  String get protoColOther => 'Sonstiges';

  @override
  String get protoShapePolygon => 'Polygon';

  @override
  String get protoShapeCircle => 'Kreis';

  @override
  String protoCornerPoints(String count) {
    return '$count Eckpunkte';
  }

  @override
  String protoCenterRadius(String lat, String lon, String radius) {
    return 'Mittelpunkt: $lat, $lon; Radius: $radius m';
  }

  @override
  String protoPersonDose(String name, String total) {
    return '$name (Dosis: $total)';
  }

  @override
  String protoPersonDoseBreakdown(String name, String total, String breakdown) {
    return '$name (Dosis: $total – $breakdown)';
  }

  @override
  String protoDoseSession(String dose) {
    return 'Messung $dose';
  }

  @override
  String protoDoseDosimeter(String dose) {
    return 'Dosimeter $dose';
  }

  @override
  String protoInstrumentWithSerial(String name, String serial) {
    return '$name (Seriennr.: $serial)';
  }

  @override
  String protoCalibValidUntil(String date) {
    return 'gültig bis $date';
  }

  @override
  String protoCalibCertificate(String number) {
    return 'Zertifikat: $number';
  }

  @override
  String get protoCalibExpiredAtMeasure => ' – ABGELAUFEN zum Messzeitpunkt';

  @override
  String protoCalibFallback(String date) {
    return 'Kalibrierung gültig bis $date';
  }

  @override
  String get protoUnshielded => 'ohne Abschirmung';

  @override
  String protoShieldedActivity(String activity) {
    return 'abgeschirmt: $activity';
  }

  @override
  String protoInputData(String measured, String distance) {
    return 'Eingangsdaten: gemessen $measured, Abstand $distance';
  }

  @override
  String get protoShieldingInline => 'Abschirmung';

  @override
  String protoTransmission(String value) {
    return 'Transmission T = $value';
  }

  @override
  String protoNuclideIdPrefix(String text) {
    return 'Nuklididentifizierung: $text';
  }

  @override
  String get protoShotMap => 'Karte';

  @override
  String get protoShotList => 'Punktliste';

  @override
  String protoPhotoCaption(
    String index,
    String type,
    String location,
    String time,
  ) {
    return 'Punkt $index · $type · $location · $time';
  }

  @override
  String get mapMeasureTooltip => 'Entfernungsmessung';

  @override
  String get mapMeasureHint =>
      'Tippe auf zwei Punkte, um eine Linie zu ziehen. Tippe auf das Etikett einer Linie, um sie auszuwählen, zu färben oder zu löschen.';

  @override
  String get mapMeasureClear => 'Alle löschen';

  @override
  String get mapMeasureDeleteSelected => 'Auswahl löschen';

  @override
  String get measurementTypeActivity => 'Aktivität';

  @override
  String get measurementTypeActivityConcentration => 'Aktivitätskonzentration';

  @override
  String get measurementTypeSpectrum => 'Spektrum';

  @override
  String get spectrumKindLabel => 'Spektrumtyp';

  @override
  String get spectrumKindAlpha => 'Alpha';

  @override
  String get spectrumKindBeta => 'Beta';

  @override
  String get spectrumKindGamma => 'Gamma';

  @override
  String get spectrumFileButton => 'Spektrumdatei (N42) auswählen';

  @override
  String get spectrumFileChangeButton => 'Spektrumdatei ersetzen';

  @override
  String get spectrumFileRequiredError =>
      'Wähle eine Spektrumdatei (N42) aus oder fotografiere das Spektrum.';

  @override
  String get spectrumParseError =>
      'Die Datei kann nicht als N42-Spektrum gelesen werden (komprimiert oder fehlerhaft).';

  @override
  String get spectrumLogScaleLabel => 'Logarithmische Skala';

  @override
  String get spectrumChannelAxis => 'Kanal';

  @override
  String get spectrumEnergyAxis => 'Energie';

  @override
  String spectrumSummaryText(
    String kind,
    String channels,
    String liveTime,
    String counts,
  ) {
    return '$kind · $channels Kanäle · Live-Zeit $liveTime · $counts Zählungen';
  }

  @override
  String get spectrumNoFileLabel => 'Keine Spektrumdatei';

  @override
  String get basisKindLabel => 'Probenbezug';

  @override
  String get basisMass => 'Masse';

  @override
  String get basisVolume => 'Volumen';

  @override
  String get basisArea => 'Fläche';

  @override
  String get basisAmountLabel => 'Probenmenge';

  @override
  String get concentrationCalcTitle =>
      'Konzentration aus Gesamtaktivität berechnen';

  @override
  String get concentrationTotalActivityLabel => 'Gesamtaktivität';

  @override
  String get concentrationCalcButton => 'In Feld übernehmen';

  @override
  String get concentrationCalcError =>
      'Gib eine gültige Gesamtaktivität und eine positive Probenmenge ein.';

  @override
  String protoSpectrumCaption(String idx, String kind, String location) {
    return 'Spektrum Nr. $idx ($kind): $location';
  }

  @override
  String protoSpectrumFile(String name) {
    return 'Spektrumdatei: $name';
  }

  @override
  String get spectrumKindNeutron => 'Neutron';

  @override
  String get basisMassSettingLabel => 'Standard-Masseneinheit (Konzentration)';

  @override
  String get basisVolumeSettingLabel =>
      'Standard-Volumeneinheit (Konzentration)';

  @override
  String get basisAreaSettingLabel => 'Standard-Flächeneinheit (Konzentration)';

  @override
  String get spectrumChooseTitle =>
      'Die Datei enthält mehrere Spektren – wähle eines aus';

  @override
  String get csvHeaderBasis => 'Probe (Menge und Einheit)';

  @override
  String get csvHeaderSpectrum =>
      'Spektrum (Typ; Kanäle; Live-Zeit; Zählungen)';

  @override
  String get measurementTypeCountRate => 'Zählrate';

  @override
  String get radiationAlpha => 'Alpha';

  @override
  String get radiationBeta => 'Beta';

  @override
  String get radiationGamma => 'Gamma';

  @override
  String get radiationNeutron => 'Neutron';

  @override
  String get radiationKindLabel => 'Strahlungsart';

  @override
  String get doseQuantityLabel => 'Größe';

  @override
  String get doseQuantityH10 => 'Umgebungs-Äquivalentdosisleistung (H*(10))';

  @override
  String get doseQuantityHp => 'Persönliche Äquivalentdosisleistung (Hp(d))';

  @override
  String get doseQuantityHprime =>
      'Gerichtete Äquivalentdosisleistung (H\'(d,Ω))';

  @override
  String get doseQuantityKerma => 'Luftkermaleistung (K)';

  @override
  String get doseDepthLabel => 'Tiefe (d, mm)';

  @override
  String get csvHeaderRadiation => 'Strahlung';

  @override
  String get csvHeaderQuantity => 'Größe (Dosis)';

  @override
  String get surveyPurposeLabel => 'Zweck der Erhebung';

  @override
  String get surveyPurposeGeneral => 'Allgemein (kein Zweck)';

  @override
  String get purposeWaste => 'Abfallerhebung';

  @override
  String get purposeEnvironmental => 'Umweltmessung';

  @override
  String get purposeAccident => 'Unfallortuntersuchung';

  @override
  String get purposeSampling => 'Probenahme';

  @override
  String get protocolFieldsTooltip => 'Protokollfelder';

  @override
  String get protocolFieldsTitle => 'Protokollfelder';

  @override
  String get protocolFieldsWasteSection => 'Abfallgebindedaten';

  @override
  String get protocolFieldsCustomSection => 'Eigene Felder';

  @override
  String get addCustomFieldButton => 'Feld hinzufügen';

  @override
  String get customFieldNameLabel => 'Feldname';

  @override
  String get customFieldValueLabel => 'Wert';

  @override
  String get registryClassificationTitle => 'Gesamtübersicht Register';

  @override
  String get sourceNotifyLabel => 'Ablauferinnerung für diese Quelle';

  @override
  String get activityUnknownCalcWarning =>
      'Aktivität oder Bezugsdatum unbekannt, daher keine berechnete Dosisleistung.';

  @override
  String get surveyClassEmpty =>
      'Diese Erhebung hat keine Quellen. Quelle einem Messpunkt zuordnen oder als gefundene Quelle erfassen.';

  @override
  String get surveyClassNoRSum =>
      'Kein berechenbares R: keine Quelle einbezogen oder keine mit bekannter Aktivität und Nuklid.';

  @override
  String get surveyClassLowerBound =>
      'Unvollständige Daten: Die Kategorie ist nur eine untere Schätzung. Fehlende Quellen können eine strengere Stufe erfordern.';

  @override
  String get surveyClassIncompleteSource =>
      'Unvollständige Daten: keine Aktivität oder kein Nuklid, daher nicht in der Summe.';

  @override
  String get surveyClassCalcDate => 'Berechnungsdatum';

  @override
  String get surveyClassCalcDateDefault => 'Standard: Erhebungsbeginn';

  @override
  String get surveyClassIncluded => 'In die Erhebungseinstufung einbezogen';

  @override
  String get foundSourceButton => 'Gefundene Quelle erfassen';

  @override
  String get foundSourceTitle => 'Gefundene Quelle';

  @override
  String get foundSourceNuclideLabel => 'Nuklid';

  @override
  String get foundSourceActivityLabel => 'Aktivität';

  @override
  String get foundSourceOriginLabel => 'Herkunft';

  @override
  String get foundSourceAddNuclide => 'Nuklid hinzufügen';

  @override
  String get foundSourceUnknownHint =>
      'Ist Aktivität oder Zusammensetzung unbekannt, leer lassen. Eine solche Quelle geht nicht in die Summe ein, sie wird nur markiert.';

  @override
  String get foundSourceOriginMeasurement => 'Aus Dosisleistung geschätzt';

  @override
  String get foundSourceOriginShielded =>
      'Aus Dosisleistung, abschirmungskorrigiert';

  @override
  String get foundSourceOriginSpectrum => 'Aus Spektrum';

  @override
  String get foundSourceOriginManual => 'Manuell';

  @override
  String get foundSourceNuclideRequiredError =>
      'Nuklidnamen eingeben oder die Zeile löschen.';

  @override
  String get foundSourceNoDistanceError => 'Entfernung zur Quelle eingeben.';

  @override
  String get removeFieldTooltip => 'Feld entfernen';

  @override
  String get protocolFieldPackageId => 'Gebindekennung';

  @override
  String get protocolFieldMassKg => 'Masse (kg)';

  @override
  String get protocolFieldOrigin => 'Herkunft (Gebäude, Raum)';

  @override
  String get protocolFieldHalfLife => 'Halbwertszeit-Kategorie';

  @override
  String get protocolFieldContainer => 'Verpackung';

  @override
  String get protocolFieldStorage => 'Lagerort';

  @override
  String get protocolFieldBetaWork => 'Arbeit mit Beta-Isotopen';

  @override
  String get protocolFieldWipeResult => 'Wischprobenergebnis';

  @override
  String get protocolFieldWasteCategory => 'Einstufung (VLLW / LLW / ILW)';

  @override
  String get protocolFieldMeasuredBy => 'Gemessen von';

  @override
  String get halfLifeVeryShort => 'Sehr kurz (< 65 Tage)';

  @override
  String get halfLifeShortMedium => 'Kurz–mittel (≤ 30 Jahre)';

  @override
  String get halfLifeLong => 'Lang (> 30 Jahre)';

  @override
  String get answerYes => 'Ja';

  @override
  String get answerNo => 'Nein';

  @override
  String get protoFieldsHeading => 'Zusätzliche Angaben';

  @override
  String get protoFieldsColField => 'Feld';

  @override
  String get protoFieldsColValue => 'Wert';

  @override
  String get wasteLimitLabel => 'Luftkerma-Grenzwert (10 cm, 10 mGy/h)';

  @override
  String get wasteLimitNoKerma =>
      'Keine Luftkerma-Messung (K), Grenzwert nicht prüfbar';

  @override
  String get wasteLimitNoValidPoint =>
      'Kein Luftkerma-Messpunkt bei höchstens 10 cm';

  @override
  String get wasteLimitMaxPrefix => 'höchster Wert';

  @override
  String get wasteLimitOk => 'eingehalten';

  @override
  String get wasteLimitExceeded => 'nicht eingehalten';

  @override
  String get wasteLimitOtherNote => 'H*(10)/Hp-Punkte werden nicht verglichen';

  @override
  String get wasteIsotopesLabel => 'Nuklide';

  @override
  String get wasteNoIsotopes => 'Kein Nuklid angegeben';

  @override
  String get wasteIsotopeRowLabel => 'Nuklid';

  @override
  String get wasteHalfLifeLe30 => 'T½ ≤ 30 Jahre';

  @override
  String get wasteHalfLifeGt30 => 'T½ > 30 Jahre';

  @override
  String get wasteSLabel => 'S-Wert (Σ AK_i / SMEAK_i)';

  @override
  String get wasteSNotComputable =>
      'nicht berechenbar (fehlende Masse, Aktivität oder SMEAK-Wert)';

  @override
  String get wasteCategoryLabel => 'Einstufung (informativ)';

  @override
  String get isotopesSectionTitle => 'Nuklide und Aktivität';

  @override
  String get isotopeNameLabel => 'Nuklid (z. B. Co-60)';

  @override
  String get isotopeActivityLabel => 'Aktivität (Bq)';

  @override
  String get isotopeHalfLifeLabel => 'Halbwertszeit';

  @override
  String get addIsotopeButton => 'Nuklid hinzufügen';

  @override
  String get removeIsotopeTooltip => 'Nuklid entfernen';

  @override
  String get purposeDecommissioning =>
      'Außerbetriebnahme (Ende der Überwachung)';

  @override
  String get protocolFieldsDecomSection => 'Daten zur Außerbetriebnahme';

  @override
  String get decomLimitLabel =>
      'Grenzwert der Umgebungs-Äquivalentdosisleistung (10 cm, 1 µSv/h)';

  @override
  String get decomLimitNoH10 => 'Keine H*(10)-Messung, Grenzwert nicht prüfbar';

  @override
  String get decomLimitNoValidPoint =>
      'Kein H*(10)-Messpunkt bei höchstens 10 cm';

  @override
  String get decomLimitOtherNote =>
      'Punkte anderer Größen werden nicht verglichen';

  @override
  String get decomSurfaceLabel => 'Flächenkontamination (3.1–3.3)';

  @override
  String get decomSurfaceMaxPrefix => 'höchster Messwert';

  @override
  String get decomSurfaceReview =>
      'Beurteilung erforderlich (Grenzwerte gelten je nach festhaftender/nicht festhaftender Kontamination und Strahlungsart)';

  @override
  String get decomSurfaceNone => 'keine Flächenkontamination gemessen (Bq/cm²)';

  @override
  String get decomWorkplaceName => 'Bezeichnung des Arbeitsplatzes';

  @override
  String get decomWorkplaceAddress => 'Anschrift des Arbeitsplatzes';

  @override
  String get decomUsePermit =>
      'Genehmigungsnummer für die Verwendung radioaktiver Stoffe';

  @override
  String get decomDeconPermit =>
      'Nummer und Inhaber der Dekontaminations-/Rückbaugenehmigung';

  @override
  String get decomUseEndDate =>
      'Datum der Beendigung der Verwendung radioaktiver Stoffe';

  @override
  String get decomWorkplaceDescription =>
      'Beschreibung des Arbeitsplatzes (Ausführung, Oberflächen, Abzüge, Abwassersammler)';

  @override
  String get decomDeconMethod =>
      'Dekontaminationsverfahren und anfängliche Flächenkontamination';

  @override
  String get decomDismantledEquipment =>
      'Zurückgebaute Geräte: Bezeichnung und Menge';

  @override
  String get decomWasteRemoved =>
      'Radioaktiver Abfall: Art, Aktivität, Menge, Kopie des Übernahmeprotokolls';

  @override
  String get decomReleasedMaterials =>
      'Freigegebene Materialien: Art, Aktivität, Menge, Freigabegenehmigung oder Anzeigenummer, Kopie des Übernahmeprotokolls';

  @override
  String get decomTransferredMaterials =>
      'An anderen Genehmigungsinhaber übergebene radioaktive Stoffe: Art, Aktivität, Menge, Kopie des Übergabeprotokolls';

  @override
  String get decomSurfaceMethod => 'Messverfahren der Flächenkontamination';

  @override
  String get decomSurfaceInstruments =>
      'Messgeräte für Flächenkontamination: Typ, Empfindlichkeit, Kalibriernummer, Gültigkeit';

  @override
  String get decomDoseInstruments =>
      'Messgeräte für Äquivalentdosisleistung: Typ, Kalibriernummer, Gültigkeit';

  @override
  String get decomSoilMethod =>
      'Baustoffe, Wände, Boden, Erdreich: Messverfahren und Probenahmeorte';

  @override
  String get decomMeasuringOrg => 'Name der messenden Organisation';

  @override
  String get decomMeasurers =>
      'Tätigkeit sowie fachliche und strahlenschutztechnische Qualifikation der Messenden und Auswertenden';

  @override
  String get decomSummary =>
      'Zusammenfassende Bewertung der Strahlungsverhältnisse am Arbeitsplatz';

  @override
  String get decomAssessor =>
      'Fachliche und strahlenschutztechnische Qualifikation des Bewertenden, Nummer der Sachverständigenerlaubnis';

  @override
  String get decomNoSources =>
      'Am Arbeitsplatz befinden sich keine radioaktiven Strahlenquellen oder Abfälle (3.7)';

  @override
  String get decomResidualMaterials =>
      'Aktivitätskonzentration der am Arbeitsplatz verbleibenden Materialien (3.8)';

  @override
  String get wasteShortLived => 'kurzlebig';

  @override
  String get wasteLongLived => 'langlebig';

  @override
  String get planGpsFailed => 'GPS-Position konnte nicht ermittelt werden.';

  @override
  String get planCoordDialogTitle => 'Koordinaten des Ankerpunkts';

  @override
  String get planLatLabel => 'Breitengrad';

  @override
  String get planLonLabel => 'Längengrad';

  @override
  String get planInvalidValue => 'Ungültiger Wert.';

  @override
  String get planDistanceLabel => 'Reale Entfernung A–B (m)';

  @override
  String get planCalibrationTitle => 'Grundriss kalibrieren';

  @override
  String get planCalibrationHint =>
      '1. Markieren Sie Punkt A (dort, wo Sie die GPS-Position erfassen), 2. markieren Sie Punkt B, 3. geben Sie den realen Abstand in Metern ein.';

  @override
  String get planPointA => 'Punkt A';

  @override
  String get planPointB => 'Punkt B';

  @override
  String get planGpsAtAButton => 'GPS bei Punkt A';

  @override
  String get planManualCoordButton => 'Koordinaten eingeben';

  @override
  String get planDistanceButton => 'A–B-Abstand';

  @override
  String get planSaveButton => 'Kalibrierung speichern';

  @override
  String get surveyMapModeOnline => 'Online-Karte';

  @override
  String get surveyMapModePlan => 'Offline-Grundriss';

  @override
  String get planImageUnreadable =>
      'Der Grundriss konnte nicht gelesen werden.';

  @override
  String get planSourceImage => 'Hochgeladenes Bild';

  @override
  String get planSourceGenerated => 'Generierter Hintergrund';

  @override
  String get planBgWidthLabel => 'Breite (m)';

  @override
  String get planBgHeightLabel => 'Höhe (m)';

  @override
  String get planBgColorLabel => 'Hintergrundfarbe';

  @override
  String get planColorWhite => 'Weiß';

  @override
  String get planColorLightGrey => 'Hellgrau';

  @override
  String get planColorCream => 'Creme';

  @override
  String get planColorLightBlue => 'Hellblau';

  @override
  String get planColorLightGreen => 'Hellgrün';

  @override
  String get planCalibrationHintGenerated =>
      'Markieren Sie Punkt A auf dem Grundriss (dort, wo Sie die GPS-Position erfassen) und erfassen Sie dann dessen GPS-Koordinaten.';

  @override
  String get planLocalModeSwitch => 'Ohne GPS (lokale Koordinaten)';

  @override
  String get planLocalModeHint =>
      'Ohne GPS: Die Punktpositionen werden in Metern (X/Y) innerhalb des Grundrisses gespeichert. Der Maßstab ergibt sich aus der gemessenen Entfernung oder dem generierten Blatt.';

  @override
  String get planAccuracyLabel => 'Genauigkeit';

  @override
  String get planLocalCoordLabel => 'Lokale Koordinaten';

  @override
  String get mapPlaceSourceTooltip => 'Quelle platzieren';

  @override
  String get mapPlaceSourceCancelTooltip => 'Platzierung abbrechen';

  @override
  String get mapPlaceSourceTitle => 'Quelle auswählen';

  @override
  String get mapPlaceSourceHint =>
      'Tippen Sie auf die Karte, wo sich die Quelle befindet.';

  @override
  String get mapNoSources => 'Keine Quellen in der zentralen Liste.';

  @override
  String get mapSourceRelocate => 'Verschieben';

  @override
  String get mapSourceClearPosition => 'Position löschen';

  @override
  String get mapSourceDialogClose => 'Schließen';

  @override
  String get surveyFilterActive => 'Aktiv';

  @override
  String get surveyFilterOpen => 'Offen';

  @override
  String get surveyFilterClosed => 'Abgeschlossen';

  @override
  String get surveyFilterArchived => 'Archiviert';

  @override
  String get surveyTimeAll => 'Jederzeit';

  @override
  String get surveyTimeLast7 => 'Letzte 7 Tage';

  @override
  String get surveyTimeLast30 => 'Letzte 30 Tage';

  @override
  String get surveyTimeThisYear => 'Dieses Jahr';

  @override
  String get surveyTimeCustom => 'Zeitraum wählen…';

  @override
  String get surveySortTimeNewest => 'Datum: neueste zuerst';

  @override
  String get surveySortTimeOldest => 'Datum: älteste zuerst';

  @override
  String get surveySortNameAsc => 'Name: A–Z';

  @override
  String get surveySortNameDesc => 'Name: Z–A';

  @override
  String get surveyArchiveAction => 'Archivieren';

  @override
  String get surveyArchiveConfirmTitle => 'Umfrage archivieren?';

  @override
  String get surveyArchiveConfirmMessage =>
      'Eine archivierte Umfrage erscheint nicht mehr in der Standardliste. Die Daten bleiben unverändert, und die Archivierung kann jederzeit rückgängig gemacht werden.';

  @override
  String get surveyUnarchiveAction => 'Aus dem Archiv holen';

  @override
  String get measurementFilterAllKinds => 'Alle Typen';

  @override
  String get measurementFilterSourceOnly => 'Nur Quellenpositionen';

  @override
  String get measurementSortValueHighest => 'Wert: höchster zuerst';

  @override
  String get measurementSortValueLowest => 'Wert: niedrigster zuerst';

  @override
  String get measurementCountShown => 'Treffer';

  @override
  String get sourceOnMapListLabel => 'Quelle auf der Karte';

  @override
  String get protoPlanHeading => 'Grundriss';

  @override
  String get protoPlanCaption =>
      'Grundriss mit Messpunkten (Nummer) und auf der Karte platzierten Quellen (Kennung)';

  @override
  String get protoSourcesOnMapHeading => 'Auf der Karte platzierte Quellen';

  @override
  String get protoColPosition => 'Position';

  @override
  String get measurementTypeChemical => 'Chemische Substanz';

  @override
  String get rrAddChemical => 'Chemische Substanz hinzufügen';

  @override
  String get rrChemicalSpecies => 'Chemische Substanz';

  @override
  String get physicalStateLabel => 'Aggregatzustand';

  @override
  String get physStateGas => 'Gas';

  @override
  String get physStateLiquid => 'Flüssigkeit';

  @override
  String get physStateSolid => 'Fest';

  @override
  String get physStateAerosol => 'Aerosol';

  @override
  String get sampleAnalysisTitle => 'Probenanalysen';

  @override
  String get sampleAnalysisAddButton => 'Analyse hinzufügen';

  @override
  String get sampleAnalysisEmpty =>
      'Für diese Probe gibt es noch keine Analysen.';

  @override
  String get sampleAnalysisTooltip => 'Analysen';

  @override
  String get analysisMethodLabel => 'Methode';

  @override
  String get analysisMethodOther => 'Sonstige';

  @override
  String get analysisInstrumentLabel => 'Gerät';

  @override
  String get analysisPerformedAtLabel => 'Analysezeit';

  @override
  String get analysisOperatorLabel => 'Bediener';

  @override
  String get analysisResultLabel => 'Ergebnis / Identifizierung';

  @override
  String get analysisNotesLabel => 'Anmerkungen';

  @override
  String get analysisAttachFile => 'Datei anhängen';

  @override
  String get analysisFileLabel => 'Angehängte Datei';

  @override
  String get analysisDeleteConfirm =>
      'Diese Analyse löschen? Die angehängte Datei wird ebenfalls gelöscht.';

  @override
  String get rrUnitMode => 'Typ';

  @override
  String get rrUnitRatio => 'Verhältnis';

  @override
  String get rrUnitMassPerBasis => 'Masse / Bezug';

  @override
  String get rrUnitMass => 'Masse';

  @override
  String get rrUnitBasis => 'Bezug';

  @override
  String get measurementTypeBiological => 'Biologisches Material';

  @override
  String get rrAddBioAgent => 'Biologisches Material hinzufügen';

  @override
  String get rrBioAgentName => 'Bezeichnung';

  @override
  String get rrBioKindLabel => 'Typ';

  @override
  String get rrBioQuantityLabel => 'Menge (Freitext)';

  @override
  String get bioKindBacterium => 'Bakterium';

  @override
  String get bioKindVirus => 'Virus';

  @override
  String get bioKindToxin => 'Toxin';

  @override
  String get bioKindFungus => 'Pilz';

  @override
  String get bioKindOther => 'Sonstiges';

  @override
  String get pcrTargetLabel => 'Ziel (Gen, Organismus)';

  @override
  String get pcrOutcomeLabel => 'PCR-Ergebnis';

  @override
  String get pcrCtLabel => 'Ct-Wert';

  @override
  String get pcrOutcomePositive => 'Positiv';

  @override
  String get pcrOutcomeNegative => 'Negativ';

  @override
  String get pcrOutcomeInvalid => 'Ungültig';

  @override
  String get protoBioHeading => 'Biologische Materialien';

  @override
  String get protoSampleAnalysesHeading => 'Probenanalysen';

  @override
  String get victimDetailsTooltip =>
      'Angaben und Körperkarte der verletzten Person';

  @override
  String get victimDetailsTitle => 'Verletzte Person';

  @override
  String get victimSexLabel => 'Geschlecht';

  @override
  String get victimSexFemale => 'Weiblich';

  @override
  String get victimSexMale => 'Männlich';

  @override
  String get victimSexUnknown => 'Unbekannt';

  @override
  String get victimAgeLabel => 'Alter (Jahre)';

  @override
  String get victimWeightLabel => 'Gewicht (kg, ca.)';

  @override
  String get victimPhantomFront => 'Vorderansicht';

  @override
  String get victimPhantomBack => 'Rückansicht';

  @override
  String get victimPhantomHint =>
      'Auf die Figur tippen, um eine Markierung zu setzen; auf eine Markierung tippen, um sie zu bearbeiten.';

  @override
  String get victimMarkerTitleNew => 'Neue Markierung';

  @override
  String get victimMarkerTitleEdit => 'Markierung bearbeiten';

  @override
  String get victimMarkerKindLabel => 'Markierungstyp';

  @override
  String get victimMarkerKindInjury => 'Verletzung';

  @override
  String get victimMarkerKindContamination => 'Kontamination';

  @override
  String get victimMarkerIsotopeLabel => 'Isotop';

  @override
  String get victimMarkerNoteLabel => 'Notiz (z. B. Verbrennung, Fraktur)';

  @override
  String get victimMarkerDelete => 'Markierung löschen';

  @override
  String get victimMarkersHeading => 'Markierungen';

  @override
  String get victimNoMarkers => 'Noch keine Markierungen.';

  @override
  String get protoHandoverHeading => 'Angaben zur Klinikübergabe';

  @override
  String get protoColContamination => 'Kontamination (Isotop)';

  @override
  String get protoColInjuryLocations => 'Verletzungsort';

  @override
  String get victimMarkerChemicalLabel => 'Chemische Kontamination';

  @override
  String get victimMarkerBioLabel => 'Biologische Kontamination';

  @override
  String get victimContaminantHeading => 'Kontamination (optional)';

  @override
  String get victimHeightLabel => 'Größe (cm)';

  @override
  String get personPhysicalHeading => 'Körperdaten (bei Verletzten)';

  @override
  String get victimPersonDataHeading => 'Personendaten';

  @override
  String get victimPersonDataHint =>
      'Geschlecht, Alter, Gewicht und Größe werden im Personendatenblatt bearbeitet.';

  @override
  String get personIdentifierLabel => 'Kennung';

  @override
  String get personAddressLabel => 'Adresse';

  @override
  String get lastUsedRoleLabel => 'Zuletzt';

  @override
  String get personPatientSheetsHeading => 'Patientenblätter';

  @override
  String get personPatientSheetsEmpty => 'Noch keine Patientenblätter.';

  @override
  String get protoIdentityHeading => 'Kennungen der Personen';

  @override
  String get protoPhantomHeading => 'Körperkarte';

  @override
  String get btnSectionTitle => 'Bluetooth-Tasten';

  @override
  String get btnEnabledLabel => 'Steuerung per Bluetooth-Tasten';

  @override
  String get btnEnabledHelp =>
      'Eine Bluetooth-Fernbedienung mit Medientasten (Wiedergabe, Weiter, Zurück) sowie eine Tastatur- oder Seitenumblätter-Fernbedienung senden Befehle an die App. Sie funktionieren nur, wenn die App im Vordergrund ist. Auf dem iPhone können die Lautstärketasten nicht verwendet werden.';

  @override
  String get btnKeyboardSectionTitle =>
      'Tastatur- / Seitenumblätter-Fernbedienung';

  @override
  String get btnKeyboardHelp =>
      'Zum Hinzufügen einer Taste die Taste auf der Fernbedienung drücken. Jede gelernte Taste führt einen Befehl aus. Wiedergabe, Weiter und Zurück werden bei den Tasten oben eingestellt.';

  @override
  String get btnKeyboardAdd => 'Taste hinzufügen';

  @override
  String get btnKeyboardLearnTitle => 'Taste auf der Fernbedienung drücken';

  @override
  String get btnKeyboardLearnBody =>
      'Warte auf einen Tastendruck. Zum Beenden auf Abbrechen tippen.';

  @override
  String get btnKeyboardEmpty => 'Noch keine Taste hinzugefügt.';

  @override
  String get pointSavedMessage => 'Messung gespeichert';

  @override
  String get cameraUnavailableError =>
      'Die Kamera ist nicht verfügbar. Prüfen Sie die Kamera-Berechtigung.';

  @override
  String get saveValidationError => 'Einige Felder fehlen oder sind ungültig.';

  @override
  String get keepScreenOnLabel => 'Bildschirm dauerhaft aktiv';

  @override
  String get keepScreenOnHelp =>
      'Solange die App geöffnet ist, schaltet sich der Bildschirm nicht ab. Verbraucht mehr Akku.';

  @override
  String get btnKeyVolumeUp => 'Lautstärke lauter';

  @override
  String get btnKeyVolumeDown => 'Lautstärke leiser';

  @override
  String get btnKeyPlay => 'Wiedergabe / Pause';

  @override
  String get btnKeyNext => 'Weiter-Taste';

  @override
  String get btnKeyPrevious => 'Zurück-Taste';

  @override
  String get btnCommandNothing => 'Keine';

  @override
  String get btnCommandNewPoint => 'Neuer Messpunkt';

  @override
  String get btnCommandTakePhoto => 'Foto aufnehmen';

  @override
  String get btnCommandModbus => 'Modbus-Wert abfragen';

  @override
  String get btnCommandSavePoint => 'Messpunkt speichern';

  @override
  String get btnCommandSaveAndNew => 'Speichern und neuer Punkt';

  @override
  String get btnCommandDiscard => 'Verwerfen (ohne Speichern)';

  @override
  String get btnCommandNextType => 'Nächster Messtyp';

  @override
  String get btnCommandPrevType => 'Vorheriger Messtyp';

  @override
  String get btnCommandAveraging => 'Modbus-Mittelung starten / beenden';

  @override
  String get btnCommandSourcePosition => 'Quellenposition ein/aus';

  @override
  String get btnCommandToggleAutoLog =>
      'Automatische Aufzeichnung starten / stoppen';

  @override
  String get discardConfirmHint =>
      'Zum Verwerfen innerhalb von 3 Sekunden erneut drücken';

  @override
  String get modbusChannelQuantityLabel => 'Größe';

  @override
  String get modbusAverageRadiationOnly =>
      'Die Mittelwertbildung ist nur für Strahlungsmesstypen verfügbar (Dosisleistung, Oberflächenkontamination, Zählrate).';

  @override
  String get autoLogSourcesTitle => 'Aufzuzeichnende Kanäle';

  @override
  String get autoLogSourcesHelper =>
      'Wählen Sie aus, welche Gerätewerte gespeichert werden. Mehrere Geräte lassen sich gleichzeitig erfassen, z. B. CPS von einem und Gaskonzentration von einem anderen.';

  @override
  String get autoLogSelectChannel => 'Wählen Sie mindestens einen Kanal aus.';

  @override
  String get mapColorScaleTitle => 'Gefärbte Größe';

  @override
  String get mapScaleRangeSettings => 'Bereich der Farbskala';

  @override
  String get mapScaleAutomatic => 'Automatisch';

  @override
  String get mapScaleManual => 'Manuell';

  @override
  String get mapScaleMinimum => 'Untergrenze';

  @override
  String get mapScaleMaximum => 'Obergrenze';

  @override
  String get mapScaleInvalidNumber => 'Geben Sie eine gültige Zahl ein.';

  @override
  String get mapScaleInvalidRange =>
      'Die Obergrenze muss größer als die Untergrenze sein.';

  @override
  String get mapScaleHideOutside => 'Punkte außerhalb des Bereichs ausblenden';

  @override
  String get mapScaleOutsideHint =>
      'Andernfalls sind Punkte außerhalb des Bereichs grau. Sie werden immer von der Interpolation ausgeschlossen.';

  @override
  String get mapScaleOutsideLegend => 'Außerhalb des Bereichs';

  @override
  String get mapInterpolationTitle => 'Interpolationsebene';

  @override
  String get mapInterpolationSubtitle =>
      'Geschätzte Fläche zwischen den Punkten (IDW). Keine Messung, nur Schätzung.';

  @override
  String get mapInterpolationLegend => 'Geschätzt (IDW)';

  @override
  String get mapNoScalableValues =>
      'In dieser Erhebung gibt es keine färbbaren numerischen Messwerte.';

  @override
  String get mapToolsTooltip => 'Zeichnen und Messen';

  @override
  String get mapLayersTooltip => 'Ebenen';

  @override
  String get mapMeasureStopTooltip => 'Entfernungsmessung beenden';

  @override
  String get mapVisibilityTitle => 'Anzeige';

  @override
  String get mapPointsLayerTitle => 'Messpunkte';

  @override
  String get mapAreasLayerTitle => 'Bereiche';

  @override
  String get mapSourcesLayerTitle => 'Quellenpositionen';

  @override
  String get mapDistancesLayerTitle => 'Entfernungen';

  @override
  String get mapToggleAllLabel => 'Alle ein/aus';

  @override
  String get mapScaleGroupTypes => 'Messarten';

  @override
  String get mapLineDeleteConfirm => 'Diese Messlinie löschen?';

  @override
  String get mapLineDeleteTooltip => 'Messlinie löschen';

  @override
  String get mapNoDistanceLines => 'Keine gespeicherten Messlinien.';

  @override
  String get personListFieldsTitle => 'Angezeigte Angaben';

  @override
  String get personListFieldExpiry => 'Ablaufdaten';

  @override
  String get personListFieldContact => 'Telefon und E-Mail';

  @override
  String get personListFieldAnnualDose => 'Jahresdosis';

  @override
  String get personListFieldDoseBreakdown => 'Dosis nach Quelle';

  @override
  String get personListFieldLimit => 'Ausschöpfung des Dosisgrenzwerts';

  @override
  String get personListFieldLastStatus => 'Letzter Status';

  @override
  String get personFilterAll => 'Alle';

  @override
  String get personFilterExpired => 'Nur abgelaufene';

  @override
  String get modbusToolTitle => 'Modbus-Assistent';

  @override
  String get modbusToolEmpty =>
      'Noch keine Register angelegt. Mit „Neues Register“ hinzufügen.';

  @override
  String get modbusToolAddRegister => 'Neues Register';

  @override
  String get modbusToolEditRegister => 'Register bearbeiten';

  @override
  String get modbusToolReadAll => 'Alle auslesen';

  @override
  String get modbusToolRead => 'Lesen';

  @override
  String get modbusToolWrite => 'Schreiben';

  @override
  String get modbusToolSend => 'Senden';

  @override
  String get modbusToolNameLabel => 'Bezeichnung';

  @override
  String get modbusToolKindLabel => 'Typ';

  @override
  String get modbusToolAddressLabel => 'Adresse';

  @override
  String get modbusToolAddressHint =>
      'Nullbasierte Protokolladresse, auch hexadezimal (0x10)';

  @override
  String get modbusToolDataTypeLabel => 'Datentyp';

  @override
  String get modbusToolByteOrderLabel => 'Byte-Reihenfolge';

  @override
  String get modbusToolScaleLabel => 'Faktor';

  @override
  String get modbusToolScaleHint => 'Angezeigter Wert = Rohwert × Faktor';

  @override
  String get modbusToolNoteHint => 'z. B. 0 = 2400, 1 = 4800, 2 = 9600';

  @override
  String get modbusToolInvalidAddress => 'Ganze Zahl zwischen 0 und 65535';

  @override
  String get modbusToolInvalidValue =>
      'Ungültiger Wert oder außerhalb des Bereichs';

  @override
  String get modbusToolValueLabel => 'Neuer Wert';

  @override
  String get modbusToolWriteWarning =>
      'Der Befehl wird sofort an das Gerät gesendet. Nach dem Ändern von Kommunikationsparametern (Baudrate, Parität, Modbus-ID) kann die Verbindung abbrechen.';

  @override
  String modbusToolWriteOk(String name) {
    return 'Geschrieben: $name';
  }

  @override
  String modbusToolWriteError(String code) {
    return 'Modbus-Fehler beim Schreiben: $code';
  }

  @override
  String get modbusToolNotRead => 'Noch nicht ausgelesen';

  @override
  String get modbusToolOn => 'EIN';

  @override
  String get modbusToolOff => 'AUS';

  @override
  String get modbusToolExport => 'In Datei speichern';

  @override
  String get modbusToolImport => 'Aus Datei laden';

  @override
  String get modbusToolCopyFrom => 'Von anderem Gerät kopieren';

  @override
  String get modbusToolImportModeTitle =>
      'Was soll mit den vorhandenen Registern geschehen?';

  @override
  String get modbusToolImportAppend => 'Zu vorhandenen hinzufügen';

  @override
  String get modbusToolImportReplace => 'Vorhandene ersetzen';

  @override
  String modbusToolImported(int count) {
    return '$count Register übernommen';
  }

  @override
  String get modbusToolImportInvalid =>
      'Die Datei enthält keine Modbus-Register.';

  @override
  String get modbusToolNoOtherSource =>
      'Kein anderes Gerät hat gespeicherte Register.';

  @override
  String get modbusToolPollTitle => 'Zyklische Abfrage';

  @override
  String get modbusToolPollInterval => 'Intervall (s)';

  @override
  String get modbusToolPollStart => 'Start';

  @override
  String get modbusToolPollStop => 'Stopp';

  @override
  String modbusToolPollSamples(int count) {
    return '$count Abfragen';
  }

  @override
  String get modbusToolPollSave => 'Abfragen speichern';

  @override
  String get modbusToolPollSelectHint => 'Markiere die abzufragenden Zeilen.';

  @override
  String get modbusToolTimeColumn => 'Zeit';

  @override
  String get pingButton => 'Ping';

  @override
  String pingOkResult(int ms) {
    return 'Erreichbar ($ms ms)';
  }

  @override
  String pingFailedResult(String error) {
    return 'Nicht erreichbar: $error';
  }

  @override
  String get pingTimeoutResult => 'Keine Antwort (Zeitüberschreitung)';

  @override
  String get scanUnitIdsButton => 'Suchen';

  @override
  String get scanDialogTitle => 'Unit-ID-Suche';

  @override
  String get scanFromLabel => 'Erste ID';

  @override
  String get scanToLabel => 'Letzte ID';

  @override
  String get scanRangeHint => 'Gültiger Bereich: 1–247';

  @override
  String get scanRangeInvalid =>
      'Gib eine Zahl zwischen 1 und 247 ein; die erste darf nicht größer als die letzte sein.';

  @override
  String get scanStartButton => 'Starten';

  @override
  String get scanStopButton => 'Stoppen';

  @override
  String get scanRestartButton => 'Neue Suche';

  @override
  String scanProgress(int done, int total) {
    return '$done / $total geprüft';
  }

  @override
  String scanFoundItem(int id) {
    return 'Unit-ID $id – hat geantwortet';
  }

  @override
  String get scanNoneFound =>
      'Keine ID hat geantwortet. Prüfe IP-Adresse, Port und die Adresse des Messkanals.';

  @override
  String get scanMultipleHint =>
      'Mehrere IDs haben geantwortet. Bei direkter TCP-Verbindung antwortet das Gerät oft auf jede ID; prüfe den richtigen Wert in der Gerätedokumentation.';

  @override
  String get scanCancelled => 'Abgebrochen.';

  @override
  String scanProbeChannel(int address) {
    return 'Die Suche fragt die Adresse des Messkanals ab (Holding-Register $address).';
  }

  @override
  String get scanProbeDefault =>
      'Kein Messkanal angegeben, daher werden Holding-Register 0 und Coil 0 abgefragt. Antwortet das Gerät darauf nicht, lege einen Messkanal fest und suche erneut.';

  @override
  String get autoLogPositionTitle => 'Position pro Gerät';

  @override
  String get autoLogPositionHelper =>
      'Die Punkte jedes Geräts erhalten diese Position.';

  @override
  String get autoLogPositionSourceLabel => 'Positionsquelle';

  @override
  String get autoLogPositionPhone => 'Telefon-GPS';

  @override
  String get autoLogPositionFixed => 'Feste Koordinate';

  @override
  String get autoLogPositionModbus => 'Geräte-GPS (Modbus)';

  @override
  String get autoLogPositionFixedNotSet => 'Keine Koordinaten angegeben';

  @override
  String get autoLogPositionPickMap => 'Auf Karte';

  @override
  String get autoLogPositionType => 'Eingeben';

  @override
  String get autoLogCoordinatesTitle => 'Koordinaten eingeben';

  @override
  String get autoLogLatLabel => 'Breite (°)';

  @override
  String get autoLogLonLabel => 'Länge (°)';

  @override
  String get autoLogCoordinatesInvalid =>
      'Breite muss zwischen −90 und 90, Länge zwischen −180 und 180 liegen.';

  @override
  String autoLogPositionModbusError(String name) {
    return '$name: Modbus-GPS ist nicht aktiviert.';
  }

  @override
  String autoLogPositionFixedError(String name) {
    return '$name: keine feste Koordinate angegeben.';
  }

  @override
  String get autoLogDistanceNeedsMoving =>
      'Der Abstandsmodus braucht mindestens ein Gerät mit Telefon- oder Modbus-GPS.';

  @override
  String autoLogNoPosition(String name) {
    return 'Keine Position für $name. Der Punkt wird übersprungen.';
  }

  @override
  String get autoLogDoseSourceLabel => 'Dosisquelle für Personen';

  @override
  String get autoLogDoseSourceHelper =>
      'Nur die Dosis dieses Geräts wird den Personen zugeordnet. Die übrigen werden nur während der Messung angezeigt.';

  @override
  String autoLogDoseSourceLine(String channel, String dose) {
    return 'Aufsummierte Dosis ($channel): $dose';
  }

  @override
  String get autoLogDoseSavedMark =>
      ' · wird beim Stoppen den Personen gespeichert';

  @override
  String get mapTimeFilterTooltip => 'Zeitfilter';

  @override
  String get mapTimeFilterStart => 'Beginn';

  @override
  String get mapTimeFilterEnd => 'Ende';

  @override
  String get mapTimeFilterPlay => 'Abspielen';

  @override
  String get mapTimeFilterPause => 'Pause';

  @override
  String get mapTimeFilterReset => 'Gesamter Zeitraum';

  @override
  String mapTimeFilterCount(int count) {
    return '$count Punkte im gewählten Zeitraum';
  }

  @override
  String get mapTimeFilterNoSpan =>
      'Alle Punkte wurden zur selben Zeit aufgenommen.';

  @override
  String get mapTimeFilterStepBack => 'Einen Zeitpunkt zurück';

  @override
  String get mapTimeFilterStepForward => 'Einen Zeitpunkt vor';

  @override
  String get mapTimeFilterSingleMoment => 'Nur der aktuelle Zeitpunkt';

  @override
  String get timelapseMenuTooltip => 'Zeitraum exportieren (GIF / PNG)';

  @override
  String get timelapseDialogTitle => 'Zeitraum exportieren';

  @override
  String get timelapseFormatLabel => 'Format';

  @override
  String get timelapseResolutionLabel => 'Auflösung (Breite)';

  @override
  String get timelapseFormatGif => 'GIF';

  @override
  String get timelapseFormatZip => 'PNG (ZIP)';

  @override
  String get timelapseModeLabel => 'Bilder';

  @override
  String get timelapseModeMoment => 'Pro Messzeitpunkt';

  @override
  String get timelapseModeStep => 'Fester Zeitschritt';

  @override
  String get timelapseStepLabel => 'Zeitschritt (Messsekunden)';

  @override
  String get timelapseDelayLabel => 'Bildverzögerung (ms)';

  @override
  String timelapseFrameCount(int count) {
    return '$count Bilder';
  }

  @override
  String timelapseTooMany(int max) {
    return 'Höchstens $max Bilder sind möglich. Erhöhe den Zeitschritt oder verkleinere den Zeitraum.';
  }

  @override
  String get timelapseStart => 'Exportieren';

  @override
  String get timelapseNoPoints => 'Keine Messpunkte zum Exportieren.';

  @override
  String get timelapseNoFrames => 'Es wurden keine Bilder erstellt.';

  @override
  String timelapseProgress(int done, int total) {
    return 'Bild $done / $total';
  }

  @override
  String get timelapseEncoding => 'Kodierung…';

  @override
  String get timelapseExporting => 'Export läuft';

  @override
  String timelapseFailed(String error) {
    return 'Export fehlgeschlagen: $error';
  }

  @override
  String get timelapseCancelled => 'Export abgebrochen.';

  @override
  String get warningLevelLabel => 'Warnstufe';

  @override
  String get alarmLevelLabel => 'Alarmstufe';

  @override
  String warningAboveAlarmError(String type) {
    return '$type: Die Warnstufe muss unter der Alarmstufe liegen.';
  }

  @override
  String get autoLogAlarmExceeded => 'Alarmstufe überschritten';

  @override
  String get autoLogWarningExceeded => 'Warnstufe überschritten';

  @override
  String get autoLogStatusMeasuring => 'Messung läuft';

  @override
  String get autoLogStatusStopped => 'Messung gestoppt';

  @override
  String get autoLogChartNow => 'jetzt';

  @override
  String get extDisplayTitle => 'Externe Anzeigen';

  @override
  String get extDisplayEnable => 'Messwert auf Anzeigen ausgeben';

  @override
  String get extDisplayEnableHint =>
      'Der aktuelle Wert des in der automatischen Messung angezeigten Kanals geht an die Anzeigen in der Liste.';

  @override
  String get extDisplayLayoutTitle => 'Bild auf der Anzeige';

  @override
  String get extDisplayLayoutValueBars => 'Wert und Balken';

  @override
  String get extDisplayLayoutValueBarsHint =>
      'Oben der Wert, darunter die letzten 16 Messungen als Balken.';

  @override
  String get extDisplayLayoutBigValue => 'Großer Wert';

  @override
  String get extDisplayLayoutBigValueHint =>
      'Nur der Wert, mit doppelt hohen Ziffern.';

  @override
  String get extDisplayLayoutScroll => 'Lauftext';

  @override
  String get extDisplayLayoutScrollHint =>
      'Wert und Einheit laufen über die Anzeige.';

  @override
  String get extDisplayColorLabel => 'Normale Farbe';

  @override
  String get extDisplayColorHint =>
      'Gelb ab der Warnstufe, rot ab der Alarmstufe.';

  @override
  String get extDisplayAlarmTitle => 'Oberhalb der Alarmstufe';

  @override
  String get extDisplayAlarmBlink => 'Wert blinken lassen';

  @override
  String get extDisplayAlarmBeep => 'Summer ertönen lassen';

  @override
  String get extDisplayAlarmBeepHint =>
      'Der Summer der LED-Anzeige piept kurz, eine Telefonanzeige vibriert. Er ertönt, wenn der Wert die Alarmstufe überschreitet.';

  @override
  String get extDisplayListTitle => 'Anzeigen';

  @override
  String get extDisplayPortBusy =>
      'Port 6328 ist belegt, die Rückmeldungen der Anzeigen kommen nicht an. Vermutlich läuft auf diesem Telefon Timer Sidekick oder Match Sidekick: Schließe die App oder stelle in Timer Sidekick Einstellungen > Im Hintergrund auf Automatisch oder Stoppt immer, und öffne diese Seite erneut.';

  @override
  String get extDisplaySearch => 'Suchen';

  @override
  String get extDisplayAddIp => 'IP-Adresse eingeben';

  @override
  String get extDisplayIpLabel => 'IP-Adresse';

  @override
  String get extDisplayIpInvalid => 'Ungültige IP-Adresse.';

  @override
  String get extDisplayEmpty =>
      'Noch keine Anzeige. Schalte die Anzeige im selben WLAN ein und tippe auf Suchen.';

  @override
  String get extDisplayKindPhone => 'Telefon';

  @override
  String get extDisplayKindLed => 'LED-Anzeige';

  @override
  String get extDisplayStatusOnline => 'erreichbar';

  @override
  String get extDisplayStatusOffline => 'nicht erreichbar';

  @override
  String get extDisplayStatusLocked => 'passwortgeschützt';

  @override
  String get extDisplayHasPassword => 'entsperrt';

  @override
  String get extDisplayTest => 'Testbild';

  @override
  String get extDisplayUnlock => 'Mit Passwort entsperren';

  @override
  String get extDisplayUnlockButton => 'Entsperren';

  @override
  String get extDisplayUnlockHint =>
      'Das Anzeigepasswort, das du in Timer Sidekick oder Match Sidekick festgelegt hast.';

  @override
  String get extDisplayPasswordLabel => 'Passwort';

  @override
  String get extDisplayUnlocking => 'Wird entsperrt…';

  @override
  String get extDisplayUnlocked => 'Anzeige entsperrt.';

  @override
  String get extDisplayWrongPassword => 'Falsches Passwort.';

  @override
  String get extDisplayNoId =>
      'Die Kennung der Anzeige ist nicht lesbar. Dafür ist Firmware 1.1.18 oder neuer nötig, und die Anzeige muss erreichbar sein.';

  @override
  String extDisplayPasswordTooShort(int min) {
    return 'Das Passwort hat mindestens $min Zeichen.';
  }

  @override
  String get extDisplayNoAnswer =>
      'Die Anzeige hat nicht geantwortet. Das Passwort ist gespeichert und funktioniert, sobald die Anzeige erreichbar ist.';

  @override
  String get extDisplayForgetKey => 'Passwort vergessen';

  @override
  String get extDisplayRemove => 'Entfernen';

  @override
  String get extDisplayFirmwareHint =>
      'LED-Anzeigen zeigen Messwert und Warnschild ab Firmware 1.1.20 (im ⋮-Menü der Anzeige: Firmware-Update). Ist die Anzeige ohne Passwort mit dem gemeinsamen Schlüssel von Timer Sidekick/Match Sidekick eingerichtet, kann RadRecon sie nicht steuern: Lege dort ein Passwort fest und entsperre sie hier mit demselben.';

  @override
  String get phoneDisplayTitle => 'Telefon als Anzeige';

  @override
  String get phoneDisplayPassword => 'Anzeigepasswort';

  @override
  String get phoneDisplayPasswordHint =>
      'Mit Passwort kann nur ein RadRecon senden, das es kennt. Gib beim Entsperren auf dem steuernden Telefon dasselbe Passwort ein.';

  @override
  String get phoneDisplayPasswordRemove => 'Passwort entfernen';

  @override
  String get phoneDisplayPasswordSet => 'Passwort festgelegt.';

  @override
  String get phoneDisplayPasswordRemoved => 'Passwort entfernt.';

  @override
  String get phoneDisplayPortBusy =>
      'Port 6327 ist belegt: Eine andere App (Timer Sidekick oder Match Sidekick) ist auf diesem Telefon im Anzeigemodus. Beende dort den Anzeigemodus oder schließe die App.';

  @override
  String phoneDisplayConnected(String ip) {
    return 'Gesteuert von $ip';
  }

  @override
  String get phoneDisplayWaiting =>
      'Wartet auf eine Steuerung… Auf dem anderen Telefon: Externe Anzeigen → Suchen.';

  @override
  String get phoneDisplayOwnIp => 'Eigene Adresse';

  @override
  String get phoneDisplayHint =>
      'Tippen blendet den Text aus. Der Bildschirm bleibt an, solange diese Seite offen ist.';

  @override
  String get signTitle => 'Warnanzeige';

  @override
  String get signIconLabel => 'Zeichen';

  @override
  String get signIconNone => 'Keins';

  @override
  String get signIconRadiation => 'Strahlungsgefahr';

  @override
  String get signIconBiohazard => 'Biogefährdung';

  @override
  String get signIconChemical => 'Chemikalie';

  @override
  String get signIconToxic => 'Giftiger Stoff';

  @override
  String get signIconWarning => 'Allgemeine Warnung';

  @override
  String get signIconNoEntry => 'Zutritt verboten';

  @override
  String get signIconInfo => 'Information';

  @override
  String get signTextLabel => 'Text';

  @override
  String get signTextHint => 'Eine Nachricht für die Anwesenden vor Ort';

  @override
  String get signPreset1 => 'Strahlungsgefahr – Zutritt verboten';

  @override
  String get signPreset2 => 'Gesperrter Bereich';

  @override
  String get signPreset3 => 'Nur mit Schutzausrüstung';

  @override
  String get signPreset4 => 'Sammelplatz';

  @override
  String get signPreset5 => 'Messung läuft, bitte warten';

  @override
  String get signModeLabel => 'Was angezeigt wird';

  @override
  String get signModeIcon => 'Nur Zeichen';

  @override
  String get signModeText => 'Nur Text';

  @override
  String get signModeAlternate => 'Abwechselnd';

  @override
  String get signColorLabel => 'Textfarbe';

  @override
  String get signBlink => 'Zeichen blinken lassen';

  @override
  String get signDisplaysLabel => 'Anzeigen';

  @override
  String get signNoDisplays =>
      'Noch keine Anzeige. Suche sie auf der Seite Externe Anzeigen.';

  @override
  String get signManageDisplays => 'Anzeigen verwalten';

  @override
  String get signShow => 'Anzeigen';

  @override
  String get signStop => 'Abnehmen';

  @override
  String signShown(int count) {
    return 'Das Schild ist auf $count Anzeige(n).';
  }

  @override
  String get signStopped => 'Schild abgenommen.';

  @override
  String get signNoTarget => 'Wähle mindestens eine Anzeige.';

  @override
  String signActiveHint(int count) {
    return 'Jetzt auf $count Anzeige(n). Dort pausiert der Messwert, bis du es abnimmst.';
  }

  @override
  String get signFirmwareHint =>
      'LED-Anzeigen brauchen Firmware 1.1.20 oder neuer. Die LED-Anzeige schreibt die Umlaute der meisten europäischen Sprachen; fehlende Buchstaben werden ersetzt.';

  @override
  String get firmwareMenu => 'Firmware-Update';

  @override
  String get firmwareTitle => 'Anzeige-Firmware';

  @override
  String get firmwareRecheck => 'Erneut prüfen';

  @override
  String firmwareInstalled(String version) {
    return 'Installierte Version: $version';
  }

  @override
  String get firmwareUnknown => 'Die Version der Anzeige ist nicht lesbar.';

  @override
  String firmwareAvailable(String version) {
    return 'Verfügbare Version: $version';
  }

  @override
  String get firmwareLatestUnknown =>
      'Die verfügbare Version kann nicht geladen werden.';

  @override
  String get firmwareUpToDate => 'Die Anzeige ist aktuell.';

  @override
  String get firmwareBusyNow =>
      'Auf der Anzeige läuft ein Timer oder ein Test. Beende ihn vor dem Update.';

  @override
  String get firmwareStart => 'Update starten';

  @override
  String get firmwareDownloading => 'Wird geladen…';

  @override
  String get firmwareUploading => 'Wird auf die Anzeige übertragen…';

  @override
  String get firmwareRestarting => 'Die Anzeige startet neu…';

  @override
  String firmwareDone(String version) {
    return 'Aktualisiert auf $version.';
  }

  @override
  String firmwareFailed(String message) {
    return 'Update fehlgeschlagen: $message';
  }

  @override
  String get firmwareHint =>
      'Die Anzeige nimmt nur signierte Sidekick-Firmware an. Schalte die Anzeige während des Updates nicht aus und bleib auf dieser Seite.';

  @override
  String get displayNameLabel => 'Name (zum Beispiel Eingang)';

  @override
  String displayFirmwareVersion(String version) {
    return 'Firmware $version';
  }

  @override
  String displayBattery(int percent, String volts) {
    return 'Akku: ~$percent% ($volts V)';
  }

  @override
  String get displayBatteryLow =>
      'Der Akku liegt unter der eingestellten Grenze, lade ihn.';

  @override
  String get displayLockedHint =>
      'Die Anzeige ist passwortgeschützt und RadRecon kennt das Passwort noch nicht. Entsperre sie mit ihrem Passwort.';

  @override
  String get displaySectionPicture => 'Bild';

  @override
  String get displayPowerLabel => 'Bild an';

  @override
  String get displayPowerHint =>
      'Aus: Die Anzeige ist dunkel, bleibt aber im Netz und lässt sich jederzeit wieder einschalten.';

  @override
  String displayBrightness(int percent) {
    return 'Helligkeit: $percent%';
  }

  @override
  String get displayOrientationLabel => 'Drehung';

  @override
  String get displayOrientationUp => 'Oben';

  @override
  String get displayOrientationRight => 'Rechts';

  @override
  String get displayOrientationDown => 'Kopfüber';

  @override
  String get displayOrientationLeft => 'Links';

  @override
  String get displaySettingsSavedHint =>
      'Die Anzeige merkt sich Helligkeit und Drehung und startet nach einem Neustart damit.';

  @override
  String get displayBuzzerTest => 'Summer testen';

  @override
  String get displaySectionAccess => 'Zugriff';

  @override
  String get displayKeyForgotten => 'Passwort vergessen.';

  @override
  String get displayOffShort => 'aus';

  @override
  String get signSpeed => 'Lauftempo';

  @override
  String get signTextSize => 'Schriftgröße';

  @override
  String get signTextSizeSmall => 'klein';

  @override
  String get signTextSizeTall => 'hoch';

  @override
  String get signTextSizeLarge => 'groß';

  @override
  String get autoLogEventsTitle => 'Ereignisse';

  @override
  String get autoLogEventsClear => 'Ereignisse löschen';

  @override
  String autoLogEventsShowAll(int count) {
    return 'Alle $count Ereignisse';
  }

  @override
  String get autoLogEventsShowLess => 'Weniger';

  @override
  String autoLogEventStart(int count) {
    return 'Messung gestartet, $count Kanäle';
  }

  @override
  String autoLogEventStop(int count) {
    return 'Messung gestoppt, $count Punkte erfasst';
  }

  @override
  String autoLogEventAlarm(String channel, String value) {
    return 'Alarmstufe überschritten: $channel, $value';
  }

  @override
  String autoLogEventWarning(String channel, String value) {
    return 'Warnstufe überschritten: $channel, $value';
  }

  @override
  String autoLogEventNormal(String channel, String value) {
    return 'Wieder normal: $channel, $value';
  }

  @override
  String autoLogEventReadError(String instrument, String message) {
    return 'Lesefehler: $instrument: $message';
  }

  @override
  String autoLogEventRecovered(String instrument, int count) {
    return 'Verbindung wiederhergestellt: $instrument (nach $count fehlgeschlagenen Lesungen)';
  }

  @override
  String get autoLogEventWifiBound =>
      'Das WLAN hat kein Internet: Der Gerätedatenverkehr bleibt im WLAN, nicht im Mobilnetz.';

  @override
  String get autoLogFullScreen => 'Vollbild-Messgerät';

  @override
  String get autoLogFullScreenExit => 'Vollbild verlassen';

  @override
  String get navDocuments => 'Doku';

  @override
  String get navWarningSign => 'Anzeige';

  @override
  String get navExtDisplays => 'Anzeigen';

  @override
  String get navPhoneDisplay => 'Telefonanzeige';

  @override
  String get phoneDisplayNormalStyle => 'Telefonansicht';

  @override
  String get phoneDisplayLedStyle => 'LED-Ansicht';

  @override
  String get signPresetAdd => 'Hinzufügen';

  @override
  String get signPresetEditTitle => 'Häufiger Text';

  @override
  String get signPresetEditHint =>
      'Tippen zum Übernehmen, × löscht, lange drücken zum Bearbeiten.';

  @override
  String signPresetDeleted(String text) {
    return 'Gelöscht: $text';
  }

  @override
  String get signPresetUndo => 'Rückgängig';

  @override
  String get autoLogEventsCopy => 'In die Zwischenablage kopieren';

  @override
  String get autoLogEventsCopied => 'Ereignisse in die Zwischenablage kopiert.';

  @override
  String get autoLogEventsShare => 'Senden (E-Mail, Nachricht, Datei)';

  @override
  String get autoLogEventsFileTitle =>
      'RadRecon – Ereignisse der automatischen Erfassung';

  @override
  String get navFullScreen => 'Messgerät';

  @override
  String get navSaveAndNew => 'Speichern + neu';

  @override
  String get navAutoLog => 'Auto-Erfassung';

  @override
  String get navProtocol => 'Protokoll';

  @override
  String get navSearching => 'Suche…';

  @override
  String get navAddIp => 'IP-Adresse';

  @override
  String get navNewCompany => 'Neue Firma';

  @override
  String get navCompanyFromFile => 'Aus Datei';

  @override
  String get extDisplayLayoutValueUnit => 'Wert und Einheit';

  @override
  String get extDisplayLayoutValueUnitHint =>
      'Oben groß der Wert, darunter die Einheit (z. B. nSv/h).';

  @override
  String autoLogEventFirstValue(String value) {
    return 'Erster Wert empfangen: $value';
  }

  @override
  String get autoLogAvgSwitch => 'Gemittelte Speicherung';

  @override
  String get autoLogAvgSwitchHint =>
      'Speichert statt jedes Messwerts den Mittelwert mit Unsicherheit. Während der Mittelung nicht bewegen.';

  @override
  String get autoLogAvgFixed => 'Feste Zeit';

  @override
  String get autoLogAvgPrecision => 'Zielgenauigkeit';

  @override
  String get autoLogAvgSecondsLabel => 'Mittelungszeit (Sekunden)';

  @override
  String get autoLogAvgTargetLabel => 'Zielunsicherheit (k=2), %';

  @override
  String get autoLogAvgMaxLabel => 'Höchstens (Sekunden)';

  @override
  String autoLogAvgInvalid(int seconds) {
    return 'Die Mittelungszeit muss mindestens $seconds Sekunden betragen (5 s und das Doppelte des Intervalls), die Zielunsicherheit zwischen 0,5 und 100 %.';
  }

  @override
  String get autoLogAvgStayStill =>
      'Mittelung läuft – Messgerät nicht bewegen!';

  @override
  String autoLogAvgProgress(int elapsed, int total, int count) {
    return 'Mittelung: $elapsed / $total s · $count Messwerte';
  }

  @override
  String autoLogAvgUncertainty(String percent) {
    return 'Unsicherheit jetzt: ±$percent % (k=2)';
  }

  @override
  String get autoLogAvgUncertaintyPending =>
      'Unsicherheit: noch zu wenige Messwerte';

  @override
  String autoLogAvgStartFixed(int seconds) {
    return 'Gemittelte Speicherung: alle $seconds Sekunden ein Mittelwert';
  }

  @override
  String autoLogAvgStartTarget(String percent, int seconds) {
    return 'Gemittelte Speicherung: bis ±$percent % (k=2), höchstens $seconds s';
  }

  @override
  String autoLogAvgSaved(String channel, String value, int count, int seconds) {
    return 'Mittelwert gespeichert ($channel): $value (1σ, n=$count, $seconds s)';
  }

  @override
  String autoLogAvgTargetMissed(int seconds) {
    return 'Die Zielgenauigkeit wurde in $seconds s nicht erreicht; der Mittelwert wurde trotzdem gespeichert.';
  }

  @override
  String autoLogAvgMoved(String instrument, int meters) {
    return 'Bewegung während der Mittelung: $instrument, etwa $meters m';
  }

  @override
  String autoLogAvgMovedNote(int meters) {
    return 'Während der Mittelung etwa $meters m bewegt';
  }

  @override
  String get simShot => 'Angriffszeit';

  @override
  String get simGame => 'Spielzeit';

  @override
  String get simScore => 'Spielstand';

  @override
  String get simExclusions => 'Hinausstellungen';

  @override
  String get simTimeout => 'Auszeit';

  @override
  String get simLap => 'Rundenzeit';

  @override
  String get simTotal => 'Gesamtzeit';

  @override
  String get simLaps => 'Runden';

  @override
  String get simTimeOfDay => 'Uhrzeit';

  @override
  String get bgSectionTitle => 'Im Hintergrund';

  @override
  String get bgAutomatic => 'Automatisch (Standard)';

  @override
  String get bgAutomaticHint =>
      'Eine laufende automatische Erfassung sammelt im Hintergrund weiter Daten und aktualisiert die Anzeigen. Ohne Erfassung wird der Anzeige-Port frei, sodass Timer Sidekick oder Match Sidekick auf demselben Telefon die Anzeigen erreichen.';

  @override
  String get bgAlwaysStop => 'Stoppt immer';

  @override
  String get bgAlwaysStopHint =>
      'Die automatische Erfassung stoppt, wenn die App in den Hintergrund geht oder der Bildschirm sperrt, und der Anzeige-Port wird frei.';

  @override
  String get bgAlwaysRun => 'Läuft immer weiter';

  @override
  String get bgAlwaysRunHint =>
      'Der Anzeige-Port wird im Hintergrund nicht frei. Timer Sidekick und Match Sidekick auf demselben Telefon erreichen die Anzeigen dann nicht.';

  @override
  String get bgPhoneNote =>
      'Das Telefon kann eine App im Hintergrund nach einer Weile anhalten, vor allem ein iPhone. Für lange Erfassungen die App im Vordergrund lassen.';

  @override
  String get signPreview => 'Vorschau';

  @override
  String get signPreviewTooltip =>
      'Die Tafel vor dem Senden im Vollbild auf diesem Telefon anzeigen';

  @override
  String get signPreviewHint =>
      'So erscheint sie auf den Anzeigen. Zum Schließen tippen.';

  @override
  String get displaysPurpose =>
      'Auf LED-Anzeigen oder als Anzeige laufenden Telefonen im selben LAN oder WLAN kannst du Warnhinweise für Personen vor Ort anzeigen; bei der automatischen Datenabfrage zeigen sie den Messwert.';

  @override
  String get ocrProfiles => 'Kameraprofile';

  @override
  String get ocrProfile => 'Profil';

  @override
  String get ocrProfileTitle => 'Kameraprofil';

  @override
  String get ocrProfilesEmpty =>
      'Noch kein Kameraprofil. Legen Sie eines für eine Messgeräteanzeige an, und die App liest den Wert aus dem Kamerabild.';

  @override
  String get ocrNewProfile => 'Neues Profil';

  @override
  String get ocrGeneric => 'Kamera (allgemein)';

  @override
  String get ocrDuplicate => 'Duplizieren';

  @override
  String ocrCopyName(String name) {
    return '$name (Kopie)';
  }

  @override
  String get ocrDeleteTitle => 'Profil löschen';

  @override
  String ocrDeleteBody(String name) {
    return 'Dieses Profil löschen: $name? Die damit erfassten Messungen bleiben erhalten.';
  }

  @override
  String get ocrSettingsTitle => 'Kameraeinstellungen';

  @override
  String get ocrUnitApp => 'Nur die Zahl, mit der Einheit der App';

  @override
  String get ocrNumberOnlyHelper =>
      'Buchstaben auf der Anzeige werden ignoriert. Ist eindeutig eine andere Einheit zu sehen, wird der Wert nicht übernommen.';

  @override
  String get ocrIssueUnitDiffers =>
      'Die Anzeige zeigt eine andere Einheit als die eingestellte.';

  @override
  String get ocrTabCamera => 'Vorschau';

  @override
  String get ocrTabSettings => 'Einstellungen';

  @override
  String get ocrProfileName => 'Profilname';

  @override
  String get ocrManufacturer => 'Hersteller (optional)';

  @override
  String get ocrModel => 'Modell (optional)';

  @override
  String get ocrInstrumentHelper =>
      'Die Punkte erhalten dieses Messgerät und seine Kalibrierung.';

  @override
  String get ocrRoiValue => 'Wert';

  @override
  String get ocrRoiUnit => 'Einheit';

  @override
  String get ocrUnitPlace => 'Wo die Einheit angezeigt wird';

  @override
  String get ocrUnitTogether => 'Zusammen mit dem Wert';

  @override
  String get ocrUnitSeparate => 'In einem eigenen Bereich';

  @override
  String get ocrUnitAlternating => 'Abwechselnd mit dem Wert';

  @override
  String get ocrUnitManual => 'Nur die Zahl, mit fester Einheit';

  @override
  String get ocrConfiguredUnit => 'Eingestellte Einheit';

  @override
  String get ocrConfiguredUnitHelper =>
      'Die Messung erhält die Werte in dieser Einheit. Eine andere erkannte Einheit wird nur mit bekanntem Faktor umgerechnet.';

  @override
  String get ocrAliasHelper =>
      'Wird eine Einheit immer anders gelesen (z. B. pSv/h statt µSv/h), ordnen Sie sie hier der richtigen Einheit zu.';

  @override
  String get ocrAliasAdd => 'Schreibweise hinzufügen';

  @override
  String get ocrAliasText => 'Erkannter Text';

  @override
  String get ocrSectionRecognition => 'Erkennung';

  @override
  String get ocrDisplayType => 'Anzeigetyp';

  @override
  String get ocrDisplayDotMatrix => 'Punktmatrix';

  @override
  String get ocrDisplayOther => 'Andere';

  @override
  String get ocrMethod => 'Erkennungsmethode';

  @override
  String get ocrMethodHelper =>
      'Siebensegment für Segmentziffern auf LCD und LED, allgemein für Punktmatrix- oder Grafikanzeigen.';

  @override
  String get ocrMethodAuto => 'Beide, müssen übereinstimmen';

  @override
  String get ocrMethodGeneral => 'Allgemeine Texterkennung';

  @override
  String get ocrMethodSevenSegment => 'Siebensegment';

  @override
  String get ocrDecimalSeparator => 'Dezimaltrennzeichen auf der Anzeige';

  @override
  String get ocrDecimalAuto => 'Automatisch';

  @override
  String get ocrDecimalDot => 'Punkt (1.23)';

  @override
  String get ocrDecimalComma => 'Komma (1,23)';

  @override
  String get ocrDecimalNone => 'Keines, ganze Zahlen';

  @override
  String get ocrDecimals => 'Anzahl Dezimalstellen (optional)';

  @override
  String get ocrDecimalsHelper =>
      'Nur angeben, wenn das Gerät immer gleich viele Dezimalstellen zeigt. Schützt vor einem verlorenen Dezimalpunkt.';

  @override
  String get ocrRangeMin => 'Erwartetes Minimum';

  @override
  String get ocrRangeMax => 'Erwartetes Maximum';

  @override
  String get ocrRangeInvalid => 'Das Minimum muss unter dem Maximum liegen.';

  @override
  String get ocrMinConfidence => 'Mindestkonfidenz';

  @override
  String get ocrStableFrames => 'Nötige übereinstimmende Ablesungen';

  @override
  String get ocrFrequency => 'Erkennungsfrequenz';

  @override
  String get ocrFrequencyHelper =>
      'Aktualisiert die Anzeige jede Sekunde, muss die Frequenz über der Zahl der nötigen Ablesungen liegen, sonst wird der Wert nie stabil.';

  @override
  String get ocrSectionImage => 'Bild';

  @override
  String get ocrRotation => 'Bilddrehung';

  @override
  String get ocrBrightness => 'Helligkeit';

  @override
  String get ocrContrast => 'Kontrast';

  @override
  String get ocrDenoise => 'Rauschunterdrückung';

  @override
  String get ocrAcquisitionMode => 'Aufzeichnungsart';

  @override
  String get ocrAcquisitionHelper =>
      'Das Intervall wird in der automatischen Erfassung eingestellt. Gemittelte Speicherung und Erfassung nach Strecke folgen immer ihrem eigenen Takt.';

  @override
  String get ocrModeTime => 'In Intervallen';

  @override
  String get ocrModeChange => 'Bei Änderung';

  @override
  String get ocrModeCombined => 'In Intervallen und bei Änderung';

  @override
  String get ocrChangeThreshold => 'Kleinste relevante Änderung';

  @override
  String get ocrChangeHelper => '0 erfasst jede stabile Änderung.';

  @override
  String get ocrStatusStarting => 'Kamera startet…';

  @override
  String get ocrStatusSearching => 'Anzeige wird gesucht';

  @override
  String get ocrStatusConfirming => 'Prüfung, bitte ruhig halten';

  @override
  String get ocrStatusStable => 'Stabile Ablesung';

  @override
  String get ocrStatusUncertain => 'Unsichere Ablesung';

  @override
  String get ocrStatusUnknownUnit => 'Unbekannte Einheit';

  @override
  String get ocrStatusInvalid => 'Ungültige Ablesung';

  @override
  String get ocrStatusPaused => 'Pausiert';

  @override
  String get ocrStatusCameraError => 'Kamerafehler';

  @override
  String get ocrStatusEngineError => 'Fehler bei der Texterkennung';

  @override
  String get ocrIssueNoNumber => 'Keine lesbare Zahl im markierten Bereich.';

  @override
  String get ocrIssueMultiple =>
      'Mehrere Zahlen sichtbar. Bereich auf einen Wert verkleinern.';

  @override
  String get ocrIssueAmbiguous => 'Mehrdeutiges Zeichen in der Zahl.';

  @override
  String get ocrIssueIncomplete => 'Die Zahl ist unvollständig.';

  @override
  String get ocrIssueSeparator =>
      'Das Dezimaltrennzeichen ist mehrdeutig. Im Profil einstellen.';

  @override
  String get ocrIssueSeparatorMissing =>
      'Wahrscheinlich fehlt das Dezimaltrennzeichen. Anzeige prüfen.';

  @override
  String get ocrIssueOverRange =>
      'Das Gerät zeigt Überlauf oder einen Fehler an.';

  @override
  String get ocrIssueUnitMissing =>
      'Keine Einheit sichtbar. Markieren oder manuell festlegen.';

  @override
  String get ocrIssueUnitUnknown =>
      'Die Einheit ist nicht erkennbar oder nicht umrechenbar.';

  @override
  String get ocrIssueOutOfRange =>
      'Der Wert liegt außerhalb des erwarteten Bereichs. Bestätigen, falls korrekt.';

  @override
  String get ocrIssueLowConfidence =>
      'Geringe Konfidenz. Näher herangehen oder Licht verbessern.';

  @override
  String get ocrIssueDisagree =>
      'Die beiden Methoden lesen verschiedene Werte.';

  @override
  String get ocrNoValidReading => 'keine aktuelle stabile Ablesung der Anzeige';

  @override
  String ocrConfidenceValue(int percent) {
    return 'Konfidenz: $percent %';
  }

  @override
  String get ocrRawText => 'Erkannter Text';

  @override
  String get ocrVerifyNotice =>
      'Kameraablesungen immer mit der Geräteanzeige vergleichen, besonders bei Strahlenschutz- und CBRN-Einsätzen.';

  @override
  String get ocrCorrect => 'Korrigieren';

  @override
  String get ocrCorrectTitle => 'Wert korrigieren oder bestätigen';

  @override
  String get ocrCorrectInvalid => 'Zahl eingeben und Einheit wählen.';

  @override
  String get ocrTorch => 'Taschenlampe';

  @override
  String get ocrRetry => 'Erneut versuchen';

  @override
  String get ocrPause => 'Pause';

  @override
  String get ocrResume => 'Fortsetzen';

  @override
  String get ocrAim => 'Bereich anpassen';

  @override
  String get ocrScanButton => 'Von der Anzeige ablesen';

  @override
  String get ocrScanTitle => 'Anzeige ablesen';

  @override
  String get ocrUseValue => 'Wert übernehmen';

  @override
  String ocrNoteRead(String text, String confidence) {
    return 'Mit Kamera abgelesen: „$text“, Konfidenz $confidence';
  }

  @override
  String ocrNoteCorrected(String text) {
    return 'Mit Kamera abgelesen, von Hand bestätigt oder korrigiert; erkannter Text: „$text“';
  }

  @override
  String ocrNoteAveraged(int count, String confidence) {
    return 'Mittelwert aus $count Kameraablesungen, niedrigste Konfidenz $confidence';
  }

  @override
  String get navPhoto => 'Foto';

  @override
  String get ocrStatusHeld => 'Fertig, Wert gehalten';

  @override
  String get ocrReset => 'Standardwerte wiederherstellen';

  @override
  String get ocrResetDone =>
      'Standardwerte wiederhergestellt. Zum Übernehmen speichern.';

  @override
  String get ocrSaveAsNew => 'Als neues Profil speichern';

  @override
  String get ocrProfileSaved => 'Profil gespeichert';

  @override
  String get ocrUnsavedTitle => 'Änderungen speichern?';

  @override
  String get ocrDiscard => 'Verwerfen';

  @override
  String get ocrHintSwitch => 'Andere Erkennung anbieten';

  @override
  String get ocrHintSwitchHelper =>
      'Wenn kein Wert zustande kommt. Gilt für alle Profile.';

  @override
  String get ocrTryOther => 'Versuchen mit';

  @override
  String get ocrReadAgain => 'Neu ablesen';
}
