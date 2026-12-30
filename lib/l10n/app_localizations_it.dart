// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'RadRecon';

  @override
  String get instrumentsTooltip => 'Strumenti';

  @override
  String get searchHint => 'Cerca';

  @override
  String get searchNoResults => 'Nessun risultato corrispondente';

  @override
  String get alertThresholdsTooltip => 'Soglie di allarme';

  @override
  String get noSurveysYet =>
      'Ancora nessun sopralluogo. Avviane uno con il pulsante +.';

  @override
  String get newSurveyButton => 'Nuovo sopralluogo';

  @override
  String get newSurveyDialogTitle => 'Nuovo sopralluogo';

  @override
  String get surveyNameLabel => 'Nome';

  @override
  String get surveyLocationLabel => 'Luogo (facoltativo)';

  @override
  String get editSurveyDetailsTooltip => 'Modifica nome e luogo';

  @override
  String get editSurveyDetailsTitle => 'Modifica i dati del sopralluogo';

  @override
  String get cancelButton => 'Annulla';

  @override
  String get deletePointTooltip => 'Elimina punto di misura';

  @override
  String get deletePointTitle => 'Elimina punto di misura';

  @override
  String get deletePointBody =>
      'Eliminare questo punto di misura? Verranno eliminate anche le assegnazioni delle sorgenti e il registro delle modifiche. L\'operazione non è reversibile.';

  @override
  String get startButton => 'Avvia';

  @override
  String surveyDefaultTitle(String date) {
    return 'Sopralluogo – $date';
  }

  @override
  String get noLocationPlaceholder => '—';

  @override
  String get doseUnitSectionTitle => 'Unità predefinita del rateo di dose';

  @override
  String get doseUnitSectionHint =>
      'Queste unità sono preselezionate per le nuove misure. Durante la registrazione se ne può scegliere un\'altra da un elenco, senza digitare, e il numero inserito viene convertito automaticamente al cambio di unità. Anche la soglia di allarme del rateo di dose viene convertita.';

  @override
  String get unitsSectionTitle => 'Unità';

  @override
  String get activityUnitLabel => 'Unità predefinita dell\'attività';

  @override
  String get decimalSeparatorLabel => 'Separatore decimale nel verbale';

  @override
  String get decimalSeparatorHint =>
      'I numeri del verbale (Word e PDF) usano questo separatore. Le coordinate GPS usano sempre il punto.';

  @override
  String get decimalSeparatorAuto => 'Secondo la lingua dell\'app';

  @override
  String get decimalSeparatorComma => 'Virgola (1,5)';

  @override
  String get decimalSeparatorDot => 'Punto (1.5)';

  @override
  String get distanceUnitLabel => 'Unità predefinita della distanza';

  @override
  String get activityPlainLabel => 'Attività';

  @override
  String get measuredDoseRatePlainLabel => 'Rateo di dose misurato';

  @override
  String get distanceFromSourcePlainLabel => 'Distanza dalla sorgente';

  @override
  String get sourceDistancePlainLabel => 'Distanza dal punto di misura';

  @override
  String get activityAtManufacturePlainLabel => 'Attività alla fabbricazione';

  @override
  String get invalidDistancePlainError =>
      'Inserisci una distanza valida e positiva.';

  @override
  String get invalidActivityPlainError => 'Inserisci un\'attività valida.';

  @override
  String get invalidDoseRatePlainError => 'Inserisci un rateo di dose valido.';

  @override
  String get distanceFromSourceShortLabel => 'Distanza dalla sorgente';

  @override
  String get calculatedActivityResultLabel => 'Attività calcolata';

  @override
  String get distanceIntervalPlainLabel => 'Intervallo di distanza';

  @override
  String get modbusQuantityLabel => 'Cosa restituisce il registro';

  @override
  String get modbusRegisterUnitLabel => 'Unità del registro';

  @override
  String get modbusQuantityHelper =>
      'Durante la registrazione l\'app converte il valore nell\'unità predefinita scelta nelle Impostazioni.';

  @override
  String get autoLogTypeFromInstrument =>
      'La registrazione automatica salva la grandezza configurata per lo strumento.';

  @override
  String get nuclideIdSectionTitle => 'Identificazione del nuclide';

  @override
  String get nuclideStatusNone => 'Non indicato';

  @override
  String get nuclideStatusIdentified => 'Nuclide/i identificato/i';

  @override
  String get nuclideStatusUnknown => 'Sconosciuto';

  @override
  String get nuclideStatusOther => 'Altro (non in elenco)';

  @override
  String get nuclideStatusMixture => 'Presumibilmente più sorgenti (miscela)';

  @override
  String get nuclideKnownListLabel => 'Nuclidi dall\'elenco';

  @override
  String get nuclideCustomLabel => 'Nome di un altro nuclide';

  @override
  String get nuclideAddButton => 'Aggiungi';

  @override
  String get nuclideRequiredError =>
      'Inserisci almeno un nuclide o scegli Sconosciuto.';

  @override
  String get csvHeaderNuclides => 'Identificazione del nuclide';

  @override
  String get nuclideDoneButton => 'Fatto';

  @override
  String get unshieldedActivityLabel => 'Attività (senza schermatura)';

  @override
  String get shieldingSectionTitle => 'Schermatura (facoltativa)';

  @override
  String get shieldingHint =>
      'Se la sorgente è dietro una schermatura, inserisci materiale e spessore: l\'app stimerà anche l\'attività reale della sorgente schermata.';

  @override
  String get shieldingMaterialLabel => 'Materiale della schermatura';

  @override
  String get shieldingNoneOption => 'Nessuna schermatura';

  @override
  String get shieldingThicknessLabel => 'Spessore della schermatura';

  @override
  String get shieldingThicknessError => 'Inserisci uno spessore positivo';

  @override
  String get shieldedActivityLabel =>
      'Attività stimata della sorgente schermata';

  @override
  String get shieldingDisclaimer =>
      'Stima approssimativa: l\'attenuazione è modellata con strati di dimezzamento (ogni strato dimezza il rateo di dose) usando valori indicativi. La radiazione diffusa (build-up), la geometria della sorgente e lo spettro sono semplificati, quindi il risultato tende a sovrastimare l\'attività. Per i protocolli ufficiali, verifica con una fonte autorevole.';

  @override
  String get shieldingMaterialLead => 'Piombo';

  @override
  String get shieldingMaterialSteel => 'Acciaio (ferro)';

  @override
  String get shieldingMaterialConcrete => 'Calcestruzzo';

  @override
  String get shieldingMaterialTungsten => 'Tungsteno';

  @override
  String get shieldingMaterialAluminium => 'Alluminio';

  @override
  String get shieldingMaterialWater => 'Acqua';

  @override
  String get csvUnshieldedNote => 'senza schermatura';

  @override
  String get csvShieldedSourceNote => 'sorgente schermata';

  @override
  String get shieldingAddLayer => 'Aggiungi strato';

  @override
  String get shieldingLayerLabel => 'Strato';

  @override
  String get shieldingRemoveLayer => 'Rimuovi strato';

  @override
  String get doseRateUnshieldedLabel => 'Rateo di dose (senza schermatura)';

  @override
  String get doseRateShieldedLabel => 'Rateo di dose dietro la schermatura';

  @override
  String get calibrationSectionTitle => 'Verifica e taratura';

  @override
  String get calibrationKindVerification => 'Verifica';

  @override
  String get calibrationKindCalibration => 'Taratura';

  @override
  String get calibrationAddButton => 'Aggiungi registrazione';

  @override
  String get calibrationDialogTitle => 'Registrazione di verifica / taratura';

  @override
  String get calibrationKindLabel => 'Tipo';

  @override
  String get calibrationPerformedOnLabel => 'Data di esecuzione';

  @override
  String get calibrationValidUntilLabel => 'Valido fino al';

  @override
  String get calibrationCertificateLabel => 'Numero del certificato';

  @override
  String get calibrationPerformedByLabel =>
      'Eseguita da (laboratorio / autorità)';

  @override
  String get calibrationAttachFile => 'Allega certificato';

  @override
  String get calibrationRemoveFile => 'Rimuovi allegato';

  @override
  String get calibrationOpenFile => 'Apri / condividi certificato';

  @override
  String get calibrationEmptyList => 'Ancora nessuna registrazione.';

  @override
  String get calibrationStatusValid => 'Valido';

  @override
  String get calibrationStatusSoon => 'In scadenza';

  @override
  String get calibrationStatusExpired => 'SCADUTO';

  @override
  String get calibrationStatusUnknown => 'Nessun dato';

  @override
  String get calibrationExpiredWarning =>
      'Attenzione: la verifica/taratura dello strumento selezionato è scaduta. Valido fino al:';

  @override
  String get calibrationSoonWarning =>
      'Attenzione: la verifica/taratura dello strumento selezionato scade a breve. Valido fino al:';

  @override
  String get calibrationUnknownWarning =>
      'Lo strumento selezionato non ha dati di verifica/taratura.';

  @override
  String get calibrationSaveAnywayTitle => 'Verifica/taratura scaduta';

  @override
  String get calibrationSaveAnywayBody =>
      'La misura è stata eseguita con uno strumento la cui verifica/taratura è scaduta; il protocollo lo segnalerà. Salvare comunque?';

  @override
  String get calibrationSaveAnywayConfirm => 'Salva comunque';

  @override
  String get calibrationValidUntilBeforeError =>
      'La validità non può essere precedente alla data di esecuzione';

  @override
  String get csvHeaderInstrumentCalibration =>
      'Verifica/taratura dello strumento';

  @override
  String get personPhoneLabel => 'Numero di telefono';

  @override
  String get personEmailLabel => 'Indirizzo e-mail';

  @override
  String get personAddEmail => 'Aggiungi indirizzo e-mail';

  @override
  String get personRemoveEmail => 'Rimuovi e-mail';

  @override
  String get personEmailInvalidError => 'Indirizzo e-mail non valido';

  @override
  String get personCertificatesTitle => 'Certificati';

  @override
  String get personCertificateAdd => 'Aggiungi certificato';

  @override
  String get personCertificateDialogTitle => 'Certificato';

  @override
  String get personCertificateNameLabel =>
      'Denominazione (es. esame di radioprotezione)';

  @override
  String get personCertificateNumberLabel => 'Numero del certificato';

  @override
  String get personCertificateIssuerLabel => 'Ente emittente';

  @override
  String get personCertificateIssuedLabel => 'Data di emissione';

  @override
  String get personCertificateNameRequired =>
      'Inserisci la denominazione del certificato';

  @override
  String get personCertificateValidBeforeError =>
      'La validità non può essere precedente alla data di emissione';

  @override
  String get personCertificatesEmpty => 'Ancora nessun certificato.';

  @override
  String get sourceCertificateTitle => 'Certificato della sorgente';

  @override
  String get sourceCertificateAttach => 'Allega certificato';

  @override
  String get sourceCertificateEmpty => 'Nessun certificato allegato.';

  @override
  String get companyDocumentsTooltip =>
      'Documenti e autorizzazioni dell\'azienda';

  @override
  String get companyDocumentNew => 'Nuovo documento';

  @override
  String get companyDocumentEdit => 'Modifica documento';

  @override
  String get companyDocumentTitleLabel => 'Nome del documento';

  @override
  String get companyDocumentIdentifierLabel =>
      'Identificativo (n. pratica / autorizzazione)';

  @override
  String get companyDocumentIssuerLabel => 'Ente emittente / autorità';

  @override
  String get companyDocumentIssuedLabel =>
      'Data di emissione / entrata in vigore';

  @override
  String get companyDocumentValidUntilLabel => 'Valido / da rivedere fino al';

  @override
  String get companyDocumentFilesTitle => 'File allegati';

  @override
  String get companyDocumentAttach => 'Allega file';

  @override
  String get companyDocumentsEmpty => 'Ancora nessun documento.';

  @override
  String get companyDocumentDeleteTitle => 'Elimina documento';

  @override
  String get companyDocumentDeleteConfirm => 'Eliminare questo documento?';

  @override
  String get companyDocSuggestionsLabel => 'Documenti comuni';

  @override
  String get companyDocSuggestRadiationPolicy =>
      'Regolamento di radioprotezione del luogo di lavoro';

  @override
  String get companyDocSuggestRadiationDescription =>
      'Descrizione della radioprotezione';

  @override
  String get companyDocSuggestPhysicalProtection =>
      'Piano di protezione fisica';

  @override
  String get companyDocSuggestEmergencyPlan => 'Piano di emergenza';

  @override
  String get companyDocSuggestOfficialLicense =>
      'Autorizzazione amministrativa';

  @override
  String get nuclideEditButton => 'Modifica nuclidi';

  @override
  String get languageSectionTitle => 'Lingua';

  @override
  String get languageSystemOption => 'Lingua del telefono';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get appearanceSectionTitle => 'Aspetto';

  @override
  String get autoLogChartPointsLabel => 'Misura automatica: punti del grafico';

  @override
  String get autoLogChartPointsHint =>
      'Il grafico mostra al massimo questo numero degli ultimi campioni.';

  @override
  String get autoLogChartPointsAll => 'Tutti';

  @override
  String get autoLogChartSourceLabel => 'Canale del grafico';

  @override
  String get autoLogChartResetTooltip => 'Riavvia grafico';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeSystem => 'Sistema';

  @override
  String get alertThresholdExplanation =>
      'Sopra il livello di avviso, il display della misura automatica e le sue barre diventano gialli. Sopra il livello di allarme diventano rossi e, alla registrazione di una misura, l\'app avvisa con un suono e una finestra. Se lasciato vuoto, il livello non viene usato.';

  @override
  String get noThresholdSetHint => 'Nessuna soglia impostata';

  @override
  String get saveButton => 'Salva';

  @override
  String get settingsSavedMessage => 'Impostazioni salvate.';

  @override
  String get measurementTypeDoseRate => 'Rateo di dose';

  @override
  String get measurementTypeSurfaceContamination =>
      'Contaminazione superficiale';

  @override
  String get measurementTypeCps => 'Frequenza di conteggio (cps)';

  @override
  String get measurementTypeNeutronCps =>
      'Frequenza di conteggio neutronico (cps)';

  @override
  String get measurementTypeSample => 'Campionamento';

  @override
  String get instrumentDeleteTitle => 'Elimina strumento';

  @override
  String instrumentDeleteConfirm(String name) {
    return 'Eliminare \"$name\"? Le misure passate collegate vengono mantenute: viene rimosso solo il riferimento allo strumento.';
  }

  @override
  String get deleteButton => 'Elimina';

  @override
  String get noInstrumentsYet =>
      'Ancora nessuno strumento. Aggiungine uno con il pulsante +.';

  @override
  String get noCalibrationData => 'Nessun dato di taratura';

  @override
  String nextCalibrationOn(String date) {
    return 'Prossima taratura: $date';
  }

  @override
  String get noSerialNumber => 'nessun numero di serie';

  @override
  String get newInstrumentButton => 'Nuovo strumento';

  @override
  String get editInstrumentTitle => 'Modifica strumento';

  @override
  String get instrumentNameLabel => 'Nome / tipo dello strumento';

  @override
  String get requiredFieldError => 'Obbligatorio';

  @override
  String get serialNumberLabel => 'Numero di serie';

  @override
  String get nextCalibrationLabel => 'Data della prossima taratura';

  @override
  String get notSetLabel => 'Non impostato';

  @override
  String get calibrationFactorLabel => 'Fattore di taratura';

  @override
  String get modbusConnectedLabel => 'Raggiungibile via WiFi con Modbus/TCP';

  @override
  String get modbusHostLabel => 'Indirizzo IP / host';

  @override
  String get modbusPortLabel => 'Porta (es. 502)';

  @override
  String get modbusUnitIdLabel => 'ID unità Modbus (indirizzo slave)';

  @override
  String get modbusRegisterAddressLabel => 'Indirizzo del registro (es. 294)';

  @override
  String get modbusRegisterAddressHelper =>
      'Registro holding iniziale del valore misurato (float32)';

  @override
  String get modbusGpsEnabledLabel => 'Leggi la posizione GPS via Modbus';

  @override
  String get modbusGpsLatAddressLabel =>
      'Registro della latitudine (float32, predefinito 426)';

  @override
  String get modbusGpsLonAddressLabel =>
      'Registro della longitudine (float32, predefinito 428)';

  @override
  String get pickPositionTitle => 'Scegli una posizione';

  @override
  String get confirmPositionButton => 'Conferma posizione';

  @override
  String get isotopeCalculatorTitle => 'Calcolatore di isotopi';

  @override
  String get gammaConstantsDisclaimer =>
      'Le costanti Γ sono solo indicative. Per un protocollo ufficiale, verificale con una fonte autorevole prima di documentare il risultato.';

  @override
  String get isotopeLabel => 'Isotopo';

  @override
  String get modeDoseFromActivity => 'Attività in\nrateo di dose';

  @override
  String get modeActivityFromDose => 'Rateo di dose in\nattività';

  @override
  String get distanceFromSourceLabel => 'Distanza dalla sorgente (m)';

  @override
  String get activityLabel => 'Attività (MBq)';

  @override
  String get measuredDoseRateLabel => 'Rateo di dose misurato (µSv/h)';

  @override
  String get calculateButton => 'Calcola';

  @override
  String get invalidDistanceError =>
      'Inserisci una distanza (m) valida e positiva.';

  @override
  String get invalidActivityError => 'Inserisci un\'attività (MBq) valida.';

  @override
  String get invalidDoseRateError =>
      'Inserisci un rateo di dose (µSv/h) valido.';

  @override
  String calculationErrorMessage(String error) {
    return 'Errore di calcolo: $error';
  }

  @override
  String calculatedDoseRateResult(String uSvH, String nSvH) {
    return 'Rateo di dose calcolato: $uSvH µSv/h\n($nSvH nSv/h)';
  }

  @override
  String calculatedActivityResult(String mbq, String gbq) {
    return 'Attività calcolata: $mbq MBq\n($gbq GBq)';
  }

  @override
  String get distanceToolTitle => 'Misura della distanza';

  @override
  String get locationServiceDisabledError =>
      'I servizi di localizzazione sono disattivati.';

  @override
  String get locationPermissionDeniedError =>
      'Permesso di localizzazione negato.';

  @override
  String gpsErrorMessage(String error) {
    return 'Errore GPS: $error';
  }

  @override
  String get selectTargetFirstError => 'Scegli prima il punto di destinazione.';

  @override
  String get noGpsPositionError =>
      'Nessuna posizione GPS. Aggiorna o scegli un punto di partenza.';

  @override
  String get selectStartPointError => 'Scegli un punto di partenza.';

  @override
  String get selectTargetPointError => 'Scegli il punto di destinazione.';

  @override
  String get startFromCurrentPositionLabel =>
      'Partenza: la mia posizione attuale';

  @override
  String get noPositionFetchedYet => 'Non ancora acquisita';

  @override
  String get refreshGpsButton => 'Aggiorna GPS';

  @override
  String get startPointLabel => 'Punto di partenza';

  @override
  String get targetPointLabel => 'Punto di destinazione';

  @override
  String get liveTrackingLabel => 'Tracciamento in tempo reale';

  @override
  String get liveTrackingSubtitle =>
      'Aggiorna di continuo distanza e direzione mentre cammini.';

  @override
  String get calculateDistanceButton => 'Calcola';

  @override
  String get liveTrackingRunningHint =>
      'Il tracciamento in tempo reale è attivo: cammina nella direzione della freccia.';

  @override
  String get sourceSearchTitle => 'Ricerca della sorgente';

  @override
  String get measurementTypeLabel => 'Tipo di misura';

  @override
  String pointsRecordedForType(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punti registrati',
      one: '$count punto registrato',
    );
    return '$_temp0 per questo tipo in questo sopralluogo.';
  }

  @override
  String get lowConfidenceWarning =>
      'Pochi punti (< 4): la stima non è affidabile; esegui più misure in punti diversi dell\'area di ricerca.';

  @override
  String gradientEstimateLabel(String value, String unit) {
    return 'Gradiente stimato: $value $unit/m';
  }

  @override
  String get directionEstimateHint =>
      'Si stima che il valore misurato aumenti in questa direzione.';

  @override
  String get sourceSearchDisclaimer =>
      'La direzione suggerita si basa su una semplice stima lineare del gradiente a partire dai punti registrati finora in questo sopralluogo. Può essere imprecisa con dati di campo rumorosi, pochi punti, o quando la sorgente reale è lontana rispetto alle dimensioni dell\'area rilevata. Solo a scopo indicativo: non sostituisce il giudizio professionale.';

  @override
  String get newMeasurementButton => 'Nuova misura';

  @override
  String get mapTitle => 'Mappa';

  @override
  String get noPointsRecordedYet => 'Ancora nessun punto di misura registrato.';

  @override
  String get saveScreenshotTooltip => 'Salva schermata per il protocollo';

  @override
  String get screenshotSavedMessage =>
      'Mappa salvata: sarà allegata all\'esportazione del protocollo.';

  @override
  String screenshotErrorMessage(String error) {
    return 'Errore della schermata: $error';
  }

  @override
  String valueLabel(String value, String unit) {
    return 'Valore: $value $unit';
  }

  @override
  String distanceFromSourceValue(String value) {
    return 'Distanza dalla sorgente: $value m';
  }

  @override
  String timestampLabel(String value) {
    return 'Ora: $value';
  }

  @override
  String get sourcePositionLabel => 'Posizione della sorgente';

  @override
  String get editButton => 'Modifica';

  @override
  String get closeSurveyTitle => 'Chiudi sopralluogo';

  @override
  String get closeSurveyConfirm =>
      'Una volta chiuso, il protocollo mostrerà la data di oggi come ora di fine. I punti non vengono bloccati: potrai ancora modificarli.';

  @override
  String get closeSurveyButton => 'Chiudi';

  @override
  String get surveyClosedMessage => 'Sopralluogo chiuso.';

  @override
  String get listScreenshotSavedMessage =>
      'Schermata dell\'elenco salvata: sarà allegata all\'esportazione del protocollo.';

  @override
  String exportErrorMessage(String error) {
    return 'Errore di esportazione: $error';
  }

  @override
  String importErrorMessage(String error) {
    return 'Errore di importazione: $error';
  }

  @override
  String protocolShareSubject(String title) {
    return 'Protocollo – $title';
  }

  @override
  String dataExportSubject(String title) {
    return 'Punti di misura (dati) – $title';
  }

  @override
  String csvExportSubject(String title) {
    return 'Punti di misura (CSV) – $title';
  }

  @override
  String get importDoneTitle => 'Importazione completata';

  @override
  String importedPointsMessage(int points, int instruments, int sources) {
    return '$points punti importati.\n$instruments nuovi strumenti creati.\n$sources nuove sorgenti radioattive create.';
  }

  @override
  String get okButton => 'OK';

  @override
  String get toolsTooltip => 'Strumenti';

  @override
  String get autoLogMenuItem => 'Registrazione automatica';

  @override
  String get captureListScreenshotMenuItem => 'Salva schermata dell\'elenco';

  @override
  String get protocolFormatTitle => 'Formato del protocollo';

  @override
  String get protocolFormatWord => 'Word (.docx)';

  @override
  String get protocolFormatPdf => 'PDF';

  @override
  String get protocolIncludeImages => 'Immagini nel protocollo';

  @override
  String get protocolShrinkImages => 'Ridimensiona le immagini (max. 1600 px)';

  @override
  String get protocolAutoRotate => 'Ruota automaticamente le immagini (EXIF)';

  @override
  String get pointCopyTooltip => 'Copia: nuova misurazione nello stesso punto';

  @override
  String pointGroupLabel(String index, String total) {
    return '$index/$total misurazioni';
  }

  @override
  String get sessionDoseLabel => 'Dose di misura';

  @override
  String get dosimeterDoseLabel => 'Dosimetro';

  @override
  String get dosimeterValueLabel => 'Dose valutata';

  @override
  String get includeInAnnualLabel => 'Conta nella dose annuale';

  @override
  String get notCountedInAnnualLabel => 'non conteggiato nella dose annuale';

  @override
  String get calcDoseFromPointsButton => 'Calcola dai punti';

  @override
  String get calcDoseNeedTwoPoints =>
      'Servono almeno 2 punti di rateo di dose.';

  @override
  String calcDoseResultInfo(int count) {
    return 'Calcolato da $count punti (interpolazione lineare)';
  }

  @override
  String get dosimetersButton => 'Dosimetri';

  @override
  String get addDosimeterButton => 'Aggiungi dosimetro';

  @override
  String get dosimeterKindEpdGamma => 'EPD gamma (elettronico)';

  @override
  String get dosimeterKindEpdNeutron => 'EPD neutroni (elettronico)';

  @override
  String get dosimeterKindTlOfficial => 'TL/OSL passivo (ufficiale)';

  @override
  String get dosimeterKindTlWorkplace => 'TL/OSL passivo (posto di lavoro)';

  @override
  String get dosimeterTypeLabel => 'Tipo';

  @override
  String get dosimeterIdentifierLabel => 'Identificativo';

  @override
  String get dosimeterPersonLabel => 'Indossato da';

  @override
  String get dosimeterNobody => 'Non assegnato';

  @override
  String get dosimeterStartLabel => 'Lettura iniziale';

  @override
  String get dosimeterEndLabel => 'Lettura finale';

  @override
  String get dosimeterEndBeforeStartError =>
      'La lettura finale non può essere inferiore a quella iniziale.';

  @override
  String get noDosimetersYet => 'Nessun dosimetro per questa misura.';

  @override
  String get dosimeterEditTitle => 'Dosimetro';

  @override
  String get dosimeterNoReading => 'nessun dato';

  @override
  String get dosimeterDeleteTitle => 'Elimina dosimetro';

  @override
  String get dosimeterDeleteMessage => 'Eliminare questa voce del dosimetro?';

  @override
  String get exportProtocolMenuItem => 'Esporta protocollo';

  @override
  String get exportJsonMenuItem => 'Esporta punti (dati, ZIP)';

  @override
  String get exportCsvMenuItem => 'Esporta punti (tabella, CSV)';

  @override
  String get importJsonMenuItem => 'Importa punti (ZIP / JSON)';

  @override
  String get newPointButton => 'Nuovo punto';

  @override
  String sampleTakenListLabel(String date) {
    return 'Campionamento · $date';
  }

  @override
  String get unknownModbusError => 'Errore Modbus sconosciuto.';

  @override
  String get noValidPositionError => 'Nessuna posizione valida indicata.';

  @override
  String get thresholdExceededTitle => 'Soglia di allarme superata';

  @override
  String thresholdExceededMessage(
    String value,
    String unit,
    String type,
    String threshold,
  ) {
    return 'Il valore misurato ($value $unit) raggiunge o supera la soglia impostata per $type ($threshold $unit).';
  }

  @override
  String get newPointTitle => 'Nuovo punto di misura';

  @override
  String get editPointTitle => 'Modifica punto';

  @override
  String get locationLabelFieldLabel => 'Nome del luogo';

  @override
  String get measuredValueLabel => 'Valore misurato';

  @override
  String get numberRequiredError => 'Inserisci un numero';

  @override
  String get unitLabel => 'Unità';

  @override
  String get instrumentLabel => 'Strumento';

  @override
  String get addInstrumentTooltip => 'Aggiungi un nuovo strumento';

  @override
  String get queryingLabel => 'Interrogazione...';

  @override
  String modbusQueryButton(String name) {
    return 'Interrogazione Modbus ($name)';
  }

  @override
  String get sourcePositionSwitchLabel =>
      'Questa è la posizione della sorgente (valore massimo)';

  @override
  String get sampleTakenSwitchLabel =>
      'Qui è stato prelevato un campione fisico';

  @override
  String get sampleContainerLabel => 'ID del contenitore';

  @override
  String get sampleAmountLabel => 'Quantità';

  @override
  String get sampleUnitLabel => 'Unità';

  @override
  String get sampleUnitOther => 'Altro';

  @override
  String get sampleUnitCustomLabel => 'Nome dell\'unità';

  @override
  String get sampleAmountInvalid => 'Inserisci un numero (es. 2,5 o 2.5)';

  @override
  String get sampleMethodLabel => 'Metodo di campionamento';

  @override
  String get notesLabel => 'Note';

  @override
  String get takePhotoLabel => 'Scatta foto';

  @override
  String get retakePhotoLabel => 'Sostituisci foto';

  @override
  String get chooseFromGalleryLabel => 'Scegli dalla galleria';

  @override
  String get positionLabel => 'Posizione';

  @override
  String get latitudeLabel => 'Latitudine';

  @override
  String get longitudeLabel => 'Longitudine';

  @override
  String get invalidValueError => 'Non valido';

  @override
  String get liveGpsButton => 'GPS in tempo reale';

  @override
  String get onMapButton => 'Sulla mappa';

  @override
  String get autoLogDisclaimer =>
      'La registrazione funziona solo finché questa schermata è aperta. Se il telefono si blocca o cambi app, la misura va in pausa: dovrai riavviarla al ritorno.';

  @override
  String get noModbusInstrumentMessage =>
      'Nessuno strumento raggiungibile via Modbus/TCP è configurato. Aggiungine uno nell\'elenco Strumenti (interruttore WiFi Modbus/TCP attivo, IP, ID unità e indirizzo del registro compilati).';

  @override
  String get triggerModeTime => 'A tempo';

  @override
  String get triggerModeDistance => 'A distanza';

  @override
  String get intervalSecondsLabel => 'Intervallo (secondi)';

  @override
  String get distanceIntervalLabel => 'Intervallo di distanza (metri)';

  @override
  String get connectingLabel => 'Connessione...';

  @override
  String get stopButton => 'Stop';

  @override
  String get loggingRunningLabel => 'Registrazione in corso...';

  @override
  String get loggingStoppedLabel => 'Registrazione interrotta';

  @override
  String capturedPointsLabel(int count) {
    return 'Punti registrati: $count';
  }

  @override
  String lastValueLabel(String value, String unit) {
    return 'Ultimo valore: $value $unit';
  }

  @override
  String failedReadingsLabel(int count) {
    return 'Letture non riuscite: $count';
  }

  @override
  String lastErrorSuffix(String error) {
    return ' (ultimo errore: $error)';
  }

  @override
  String get intervalMinError =>
      'L\'intervallo deve essere di almeno 1 secondo.';

  @override
  String get distanceMinError => 'La distanza deve essere di almeno 1 metro.';

  @override
  String modbusConnectErrorMessage(String error) {
    return 'Errore di connessione Modbus: $error';
  }

  @override
  String get csvHeaderSerialNumber => 'N.';

  @override
  String get csvHeaderLocation => 'Luogo';

  @override
  String get csvHeaderType => 'Tipo';

  @override
  String get csvHeaderValue => 'Valore';

  @override
  String get csvHeaderUnit => 'Unità';

  @override
  String get csvHeaderDistanceFromSource => 'Distanza dalla sorgente';

  @override
  String get csvHeaderInstrument => 'Strumento';

  @override
  String get csvHeaderGpsLatitude => 'Latitudine GPS';

  @override
  String get csvHeaderGpsLongitude => 'Longitudine GPS';

  @override
  String get csvHeaderGpsAccuracy => 'Precisione GPS';

  @override
  String get csvHeaderTimestamp => 'Data e ora';

  @override
  String get csvHeaderSample => 'Campionamento';

  @override
  String get csvHeaderNotes => 'Note';

  @override
  String get csvHeaderEstimatedActivity => 'Attività stimata (dalla misura)';

  @override
  String get csvHeaderAttachedSources => 'Sorgente/i associata/e';

  @override
  String get csvHeaderCalculatedDoseRate => 'Rateo di dose calcolato';

  @override
  String get csvHeaderDoseRateDifference => 'Differenza';

  @override
  String get csvYes => 'sì';

  @override
  String get csvNo => 'no';

  @override
  String get importUnknownTypeWarning =>
      'Tipo di misura sconosciuto ignorato per un punto.';

  @override
  String get importMissingGpsWarning =>
      'Un punto è stato ignorato per mancanza della coordinata GPS.';

  @override
  String get manageSourcesLabel => 'Gestisci sorgente/i radioattiva/e';

  @override
  String sourcesCountLabel(int count) {
    return '$count sorgente/i';
  }

  @override
  String get radiationSourcesTitle => 'Sorgenti';

  @override
  String get newSourceButton => 'Aggiungi sorgente';

  @override
  String get newSourceTitle => 'Nuova sorgente';

  @override
  String get editSourceTitle => 'Modifica sorgente';

  @override
  String get noSourcesRecordedYet =>
      'A questo punto non è ancora associata nessuna sorgente.';

  @override
  String get sourcesTooltip => 'Sorgenti';

  @override
  String get pointSourcesTitle => 'Sorgente/i in questo punto';

  @override
  String get attachSourceButton => 'Associa sorgente';

  @override
  String get pickSourceTitle => 'Scegli sorgente';

  @override
  String get noSourcesToAttach =>
      'Ancora nessuna sorgente disponibile: aggiungine prima una nell\'elenco principale delle Sorgenti.';

  @override
  String get noSourcesYet =>
      'Ancora nessuna sorgente aggiunta. Aggiungine una con il pulsante +.';

  @override
  String get enterDistanceDialogTitle => 'Inserisci la distanza';

  @override
  String get detachSourceConfirmTitle => 'Dissocia sorgente';

  @override
  String detachSourceConfirmMessage(String identifier) {
    return 'Dissociare la sorgente \"$identifier\" da questo punto? La sorgente resta nel registro: viene rimosso solo questo collegamento.';
  }

  @override
  String get detachButton => 'Dissocia';

  @override
  String get totalCalculatedDoseRateLabel =>
      'Rateo di dose totale calcolato (tutte le sorgenti)';

  @override
  String sourcesUnknownNuclideSkippedNote(int count) {
    return '$count sorgente/i hanno un nuclide sconosciuto e sono escluse dal totale.';
  }

  @override
  String get sourceIdentifierLabel => 'Identificativo univoco';

  @override
  String get nuclideLabel => 'Nuclide';

  @override
  String get customNuclideOption => 'Altro (inserimento manuale)';

  @override
  String get customNuclideNameLabel => 'Nome del nuclide';

  @override
  String get activityAtManufactureLabel => 'Attività alla fabbricazione (MBq)';

  @override
  String get activityErrorPercentLabel => 'Incertezza dell\'attività (±%)';

  @override
  String get manufactureDateLabel => 'Data di fabbricazione';

  @override
  String get serviceLifeExpiryDateLabel => 'Fine della vita utile';

  @override
  String get nextInspectionDateLabel => 'Data della prossima ispezione';

  @override
  String get sourceDistanceLabel => 'Distanza dal punto di misura (m)';

  @override
  String get asOfDateLabel => 'Data di riferimento dell\'attività';

  @override
  String get currentActivityResultLabel => 'Attività attuale';

  @override
  String get calculatedDoseRateResultLabel => 'Rateo di dose calcolato';

  @override
  String get measuredDoseRateResultLabel =>
      'Rateo di dose misurato (nel punto)';

  @override
  String get doseRateDifferenceResultLabel =>
      'Differenza (misurato − calcolato)';

  @override
  String get unknownNuclideDecayWarning =>
      'Nuclide sconosciuto: emivita e costante gamma non sono memorizzate, quindi attività attuale e rateo di dose calcolato non possono essere determinati. I dati della sorgente possono comunque essere salvati, ma il confronto viene saltato.';

  @override
  String get noMeasuredValueForComparisonNote =>
      'Nessun valore misurato registrato per questo punto: il confronto non è possibile.';

  @override
  String unrecognizedUnitForComparisonNote(String unit) {
    return 'L\'unità di misura ($unit) non può essere convertita automaticamente: il confronto non è possibile.';
  }

  @override
  String get sourceExpiredWarning => 'La vita utile della sorgente è scaduta.';

  @override
  String get deleteSourceConfirmTitle => 'Elimina sorgente';

  @override
  String deleteSourceConfirmMessage(String identifier) {
    return 'Eliminare la sorgente \"$identifier\" dal registro? Verrà rimossa anche da tutti i punti a cui è associata. L\'operazione non può essere annullata.';
  }

  @override
  String get sourceCalculationDisclaimer =>
      'I valori calcolati sono solo indicativi e si basano su costanti gamma ed emivite standard. Per le registrazioni ufficiali, verifica con una fonte autorevole.';

  @override
  String get estimatedActivityFromMeasurementLabel =>
      'Attività stimata (dal valore misurato)';

  @override
  String get personsTooltip => 'Persone';

  @override
  String get personsTitle => 'Persone';

  @override
  String get newPersonButton => 'Aggiungi persona';

  @override
  String get newPersonTitle => 'Nuova persona';

  @override
  String get editPersonTitle => 'Modifica persona';

  @override
  String get noPersonsYet =>
      'Ancora nessuna persona aggiunta. Aggiungine una con il pulsante +.';

  @override
  String get personNameLabel => 'Nome';

  @override
  String get medicalExamExpiryDateLabel => 'Scadenza della visita medica';

  @override
  String get trainingExpiryDateLabel => 'Scadenza della formazione';

  @override
  String get deletePersonConfirmTitle => 'Elimina persona';

  @override
  String deletePersonConfirmMessage(String name) {
    return 'Eliminare \"$name\" dal registro? Verrà rimossa anche da tutti i sopralluoghi a cui è assegnata. L\'operazione non può essere annullata.';
  }

  @override
  String get sessionPersonsTitle => 'Personale di questo sopralluogo';

  @override
  String get noPersonsAttachedYet =>
      'Ancora nessuna persona assegnata a questo sopralluogo.';

  @override
  String get attachPersonButton => 'Assegna persona';

  @override
  String get pickPersonTitle => 'Scegli persona';

  @override
  String get noPersonsToAttach =>
      'Ancora nessuna persona disponibile: aggiungine prima una nell\'elenco principale delle Persone.';

  @override
  String get detachPersonConfirmTitle => 'Rimuovi persona';

  @override
  String detachPersonConfirmMessage(String name) {
    return 'Rimuovere \"$name\" da questo sopralluogo? La persona resta nel registro: viene rimossa solo questa assegnazione.';
  }

  @override
  String get expiryNotificationsSectionTitle => 'Notifiche di scadenza';

  @override
  String get expiryNotificationsSwitchTitle => 'Notifica le scadenze';

  @override
  String get expiryNotificationsSwitchSubtitle =>
      'Per le prossime scadenze di sorgenti (vita utile, ispezione) e persone (visita medica, formazione), inviate alle 8:00 del mattino.';

  @override
  String get expiryLeadTimeLabel => 'Con quanto anticipo notificare';

  @override
  String get expiryLeadSameDay => 'Nello stesso giorno';

  @override
  String get expiryLeadOneDay => '1 giorno prima';

  @override
  String get expiryLeadTwoDays => '2 giorni prima';

  @override
  String get expiryLeadOneWeek => '1 settimana prima';

  @override
  String get expiryLeadTwoWeeks => '2 settimane prima';

  @override
  String expiryLeadMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi prima',
      one: '1 mese prima',
    );
    return '$_temp0';
  }

  @override
  String get expiryNotificationsPermissionDenied =>
      'Le notifiche sono bloccate nelle impostazioni del telefono. Consenti lì le notifiche di RadRecon.';

  @override
  String get expiryNotificationTitleToday => 'Scade oggi';

  @override
  String get expiryNotificationTitleUpcoming => 'In scadenza';

  @override
  String get expiryNotificationChannelName => 'Notifiche di scadenza';

  @override
  String get expiryNotificationChannelDescription =>
      'Prossime scadenze di sorgenti e persone';

  @override
  String get importRegistryCsv => 'Importa CSV';

  @override
  String get exportRegistryCsv => 'Esporta CSV';

  @override
  String get registryCsvExportSubject => 'Dati del registro RadRecon (CSV)';

  @override
  String get duplicatePolicyTitle => 'Quando esiste un record corrispondente';

  @override
  String get duplicateReplace => 'Sostituisci il record esistente';

  @override
  String get duplicateSkip => 'Salta il record corrispondente';

  @override
  String get duplicateKeep => 'Importa come duplicato';

  @override
  String registryImportSummary(int imported, int replaced, int skipped) {
    return 'Importati: $imported, sostituiti: $replaced, saltati: $skipped';
  }

  @override
  String get modbusTestConnectionButton => 'Prova connessione';

  @override
  String get modbusTestingLabel => 'Prova in corso...';

  @override
  String get modbusTestSuccessTitle => 'Connessione riuscita';

  @override
  String get modbusTestFailureTitle => 'Connessione non riuscita';

  @override
  String modbusTestValue(String value) {
    return 'Valore: $value';
  }

  @override
  String modbusTestPosition(String lat, String lon) {
    return 'Lat: $lat, Lon: $lon';
  }

  @override
  String missingFieldMessage(String field) {
    return 'Compila: $field';
  }

  @override
  String get errorTitle => 'Errore';

  @override
  String modbusReadErrorWithCode(String code) {
    return 'Errore Modbus durante la lettura: $code';
  }

  @override
  String get instrumentDidNotSendValidValue =>
      'Lo strumento non ha inviato un valore valido.';

  @override
  String get gpsPositionReadFailed =>
      'Impossibile leggere la posizione GPS dallo strumento.';

  @override
  String get instrumentIPAddressNotSet =>
      'Indirizzo IP dello strumento non impostato.';

  @override
  String get modbusUnitIdNotSet => 'ID unità Modbus non impostato.';

  @override
  String get registerAddressNotSet => 'Indirizzo del registro non impostato.';

  @override
  String get failedToConnectToInstrument =>
      'Impossibile connettersi allo strumento.';

  @override
  String connectionErrorWithDetails(String error) {
    return 'Errore di connessione: $error';
  }

  @override
  String get modbusAccessIncomplete =>
      'I dati di accesso Modbus dello strumento sono incompleti (IP, ID unità, indirizzo del registro).';

  @override
  String get noDisplayableContentForScreenshot =>
      'Nessun contenuto visualizzabile per la schermata.';

  @override
  String get failedToConvertScreenshotToPng =>
      'Impossibile convertire la schermata in PNG.';

  @override
  String get doseSourceOnline => 'Online (dal rivelatore)';

  @override
  String get doseSourceManual => 'Manuale';

  @override
  String get doseSourcePassive => 'Dosimetria passiva';

  @override
  String annualDoseLabel(int year) {
    return 'Dose nel $year';
  }

  @override
  String get doseYearLabel => 'Anno';

  @override
  String doseBreakdownLabel(String online, String manual, String passive) {
    return 'online $online · manuale $manual · passiva $passive';
  }

  @override
  String personDosesTitle(String name) {
    return 'Dosi – $name';
  }

  @override
  String get personDosesTooltip => 'Gestisci le dosi';

  @override
  String get noDosesYet => 'Ancora nessuna dose registrata per quest\'anno.';

  @override
  String get addPassiveDoseButton => 'Aggiungi dosimetria passiva';

  @override
  String get newPassiveDoseTitle => 'Nuova dosimetria passiva';

  @override
  String get editDoseTitle => 'Modifica dose';

  @override
  String get doseValueLabel => 'Dose';

  @override
  String get dosePeriodStartLabel => 'Inizio del periodo di valutazione';

  @override
  String get dosePeriodEndLabel => 'Fine del periodo di valutazione';

  @override
  String get dosePeriodEndBeforeStartError =>
      'La fine non può essere precedente all\'inizio.';

  @override
  String get doseTotalLabel => 'Totale';

  @override
  String get doseDeleteConfirmTitle => 'Elimina registrazione di dose';

  @override
  String get doseDeleteConfirmMessage =>
      'Eliminare questa registrazione di dose? L\'operazione non può essere annullata.';

  @override
  String sessionDoseDialogTitle(String name) {
    return 'Dose di $name';
  }

  @override
  String get onlineDoseLabel => 'Dose online';

  @override
  String get manualDoseLabel => 'Dose manuale';

  @override
  String get closeSurveyDosesTitle => 'Verifica le dosi';

  @override
  String get closeSurveyDosesHint =>
      'Prima di chiudere, verifica o correggi la dose di ogni partecipante.';

  @override
  String autoLogDoseSaved(int count, String dose) {
    return 'Dose salvata per $count persona/e: $dose';
  }

  @override
  String autoLogDoseNoPersons(String dose) {
    return 'La dose misurata ($dose) non è stata salvata perché a questo sopralluogo non è assegnata nessuna persona.';
  }

  @override
  String autoLogDoseLabel(String dose) {
    return 'Dose integrata: $dose';
  }

  @override
  String autoLogDoseGaps(int count) {
    return '$count lacuna/e di dati più lunga/e durante la misura';
  }

  @override
  String get autoLogDoseOnlyDoseRate =>
      'La dose può essere calcolata e salvata solo da misure di rateo di dose.';

  @override
  String get importPersonDosesCsv => 'Importa dosi (CSV)';

  @override
  String get exportPersonDosesCsv => 'Esporta dosi (CSV)';

  @override
  String get dataManagementSectionTitle => 'Gestione dei dati';

  @override
  String get saveDatabaseButton => 'Salva il database in un file';

  @override
  String get loadDatabaseButton => 'Carica il database da un file';

  @override
  String get clearDatabaseButton => 'Cancella il database';

  @override
  String get companySwitchButton => 'Cambia azienda';

  @override
  String get dataManagementHint =>
      'Il file di backup contiene tutti i dati, foto comprese, quindi può servire per passare a un nuovo telefono o per tenere separati i dati di più aziende.';

  @override
  String get saveDatabaseSubject => 'Backup del database di RadRecon';

  @override
  String databaseSavedMessage(String path) {
    return 'Database salvato: $path';
  }

  @override
  String get loadDatabaseConfirmTitle => 'Carica database';

  @override
  String get loadDatabaseConfirmBody =>
      'Il caricamento sovrascrive tutti i dati attualmente presenti su questo dispositivo. Salvali prima se ti servono ancora. Continuare?';

  @override
  String get loadButton => 'Carica';

  @override
  String databaseLoadedMessage(String name) {
    return 'Caricato: $name';
  }

  @override
  String get clearDatabaseConfirmTitle => 'Cancella database';

  @override
  String get clearDatabaseConfirmBody =>
      'Tutti i sopralluoghi, i punti di misura, gli strumenti, le sorgenti, le persone e le foto verranno eliminati definitivamente da questo dispositivo. L\'operazione non può essere annullata: fai prima un backup!';

  @override
  String get databaseClearedMessage => 'Database cancellato.';

  @override
  String get companySwitchTitle => 'Cambia azienda';

  @override
  String get activeCompanyLabel => 'Azienda attiva';

  @override
  String get companiesFolderLabel => 'Cartella delle aziende';

  @override
  String get chooseFolderButton => 'Scegli cartella';

  @override
  String get resetFolderButton => 'Torna alla cartella predefinita';

  @override
  String get noCompaniesYet =>
      'Ancora nessuna azienda salvata in questa cartella. L\'azienda attiva viene salvata automaticamente al primo cambio, oppure creane una nuova / aggiungi un file di backup con i pulsanti qui sopra.';

  @override
  String companyBackupInfo(String date) {
    return 'Salvato: $date';
  }

  @override
  String get newCompanyButton => 'Nuova azienda';

  @override
  String get newCompanyDialogTitle => 'Crea nuova azienda';

  @override
  String get companyNameLabel => 'Nome dell\'azienda';

  @override
  String get companyNameExistsMessage =>
      'Esiste già un\'azienda con questo nome.';

  @override
  String get createButton => 'Crea';

  @override
  String get addCompanyFromFileButton => 'Aggiungi azienda da file di backup';

  @override
  String get companySwitchConfirmTitle => 'Cambia azienda';

  @override
  String companySwitchConfirmBody(String company, String active) {
    return 'Passare a $company? I dati attuali vengono salvati automaticamente come $active.';
  }

  @override
  String get companySwitchAction => 'Cambia';

  @override
  String companySwitchedMessage(String name) {
    return 'Azienda attiva: $name';
  }

  @override
  String get deleteCompanyBackupTitle => 'Elimina backup';

  @override
  String deleteCompanyBackupBody(String name) {
    return 'Eliminare dalla cartella il backup di $name? I dati attualmente caricati non sono interessati.';
  }

  @override
  String get importPersonCsv => 'Importa persone (CSV)';

  @override
  String get exportPersonCsv => 'Esporta persone (CSV)';

  @override
  String get privateFolderHint =>
      'L\'app sta usando la propria cartella privata, a cui le altre app non possono accedere. Scegli una cartella (es. Download o Google Drive) per raggiungere i backup dal gestore file.';

  @override
  String get contributorsTitle => 'Collaboratori';

  @override
  String get contributorsThanks =>
      'Grazie a tutti coloro che aiutano a testare, sviluppare, tradurre e rivedere RadRecon. RadRecon è un\'iniziativa civica senza scopo di lucro realizzata da volontari.';

  @override
  String get contributorsOrganizationsTitle => 'Organizzazioni e aziende';

  @override
  String get contributorsPeopleTitle => 'Persone';

  @override
  String get contributorsEmpty => 'L\'elenco è ancora vuoto. Sii il primo!';

  @override
  String get contributorsLoadError => 'Impossibile caricare l\'elenco.';

  @override
  String get contributorsJoinHint =>
      'Vuoi comparire nell\'elenco? Iscriviti come volontario e dicci come vuoi apparire:';

  @override
  String get contributorsCopyLink => 'Copia link';

  @override
  String get contributorsLinkCopied => 'Link copiato.';

  @override
  String get contributorRoleTesting => 'Test';

  @override
  String get contributorRoleDevelopment => 'Sviluppo';

  @override
  String get contributorRoleReview => 'Revisione esperta';

  @override
  String get contributorRoleTranslation => 'Traduzione';

  @override
  String get contributorRoleOther => 'Altro';

  @override
  String get regulatoryProfileLabel => 'Profilo normativo';

  @override
  String get regulatoryProfileInternational => 'Internazionale (IAEA)';

  @override
  String get regulatoryProfileHungary => 'Ungheria (OAH)';

  @override
  String get classificationTitle => 'Classificazione (D, R, esenzione)';

  @override
  String get classificationDisclaimer =>
      'Calcolo indicativo da tabelle dei nuclidi e dall\'attività attuale (corretta per il decadimento). La classificazione ufficiale è stabilita dalla legge vigente e dall\'autorità. La classe di laboratorio secondo MSZ 62-7 è un valore indicativo ricavato dall\'attività.';

  @override
  String get classificationUnsealedWork =>
      'Lavoro regolare con sorgenti non sigillate';

  @override
  String get classificationOutsideWorkplace =>
      'Uso al di fuori del luogo di lavoro con radiazioni';

  @override
  String get classificationTotal => 'Totale (sorgenti selezionate)';

  @override
  String get classificationPhysCat => 'Categoria di protezione fisica';

  @override
  String get classificationProtCat => 'Categoria di radioprotezione';

  @override
  String get classificationUnknownCount =>
      'Sorgenti senza R (nuclide sconosciuto)';

  @override
  String get classificationActivity => 'Attività';

  @override
  String get classificationNotDecayCorrected =>
      'non corretta per il decadimento';

  @override
  String get classificationDInfinite => 'D = ∞ (non contribuisce a R)';

  @override
  String get classificationDUnknown =>
      'Nessun valore D per questo nuclide, R non può essere calcolato';

  @override
  String get classificationExemptUnknown =>
      'Nessun valore di esenzione per questo nuclide';

  @override
  String get classificationExemptActivity => 'Attività esente';

  @override
  String get classificationSpecificConc =>
      'Concentrazione di esenzione specifica';

  @override
  String get classificationGeneralConc => 'generale';

  @override
  String get classificationBelowExempt =>
      'L\'attività è pari o inferiore all\'attività esente';

  @override
  String get classificationAboveExempt =>
      'L\'attività supera l\'attività esente';

  @override
  String get classificationProtLevel => 'Livello di protezione fisica';

  @override
  String get classificationAdrConsignmentLimit => 'limite del collo esente';

  @override
  String get classificationAdrBelow => 'l\'attività è inferiore (non Classe 7)';

  @override
  String get classificationAdrAbove =>
      'l\'attività è superiore (conta anche la concentrazione)';

  @override
  String get classificationLabIndustrial => 'Laboratorio industriale';

  @override
  String get classificationLabMedical => 'Laboratorio medico';

  @override
  String get classificationLabAboveIII => '> III';

  @override
  String get classificationLabOps => 'Tipi di operazione consentiti';

  @override
  String get classificationLabUnknown =>
      'MSZ 62-7: nessun valore AM per questo nuclide';

  @override
  String get autoLogChartTitle => 'Valore misurato nel tempo';

  @override
  String get gpsAverageButton => 'GPS mediato';

  @override
  String get gpsAverageTitle => 'Media della posizione';

  @override
  String get gpsAverageHint =>
      'Resta fermo nello stesso punto durante la misura. Un tempo di media più lungo dà un risultato più affidabile; a cielo aperto funziona meglio. I campioni sono pesati in base alla precisione e le posizioni anomale vengono scartate.';

  @override
  String get gpsAverageStart => 'Avvia';

  @override
  String get gpsAverageUse => 'Usa';

  @override
  String get gpsAverageSamples => 'Campioni';

  @override
  String get gpsAverageCurrent => 'Precisione attuale';

  @override
  String get gpsAverageResult => 'Precisione stimata della media';

  @override
  String get modbusAverageButton => 'Misura mediata';

  @override
  String get modbusAverageRunning => 'Media in corso';

  @override
  String get modbusAverageDone => 'Fatto';

  @override
  String get modbusAverageTooFew =>
      'Servono almeno 2 campioni validi per calcolare l\'incertezza; è stato inserito solo il valore.';

  @override
  String get modbusNoChannelForType =>
      'Nessun registro Modbus è configurato per questo tipo di misura su questo strumento.';

  @override
  String get modbusChannelsTitle => 'Grandezze misurate e registri';

  @override
  String get modbusChannelsHelper =>
      'Un registro e un\'unità per tipo di misura. Lettura manuale, media e registrazione automatica leggono il registro del tipo selezionato.';

  @override
  String get modbusAddChannelButton => 'Aggiungi registro';

  @override
  String get modbusDuplicateChannelType =>
      'Questa grandezza ha già un registro. È consentito un solo registro per tipo.';

  @override
  String get modbusChannelsRequired => 'Inserisca almeno un registro Modbus.';

  @override
  String get measurementErrorLabel => 'Incertezza (±)';

  @override
  String get measurementErrorHelper =>
      'In una misura mediata è l\'incertezza standard della media (1σ); per i valori inseriti manualmente può essere inserita anche a mano. È incluso nel protocollo.';

  @override
  String get measurementAveragedLabel => 'Misura mediata';

  @override
  String get csvHeaderValueError => 'Incertezza (±)';

  @override
  String get csvHeaderAveraging => 'Media (campioni; s)';

  @override
  String get helpManualTitle => 'Guida (manuale utente)';

  @override
  String get helpManualOpenError => 'Impossibile aprire il manuale.';

  @override
  String get appVersionLabel => 'Versione';

  @override
  String get appUpdateTitle => 'Nuova versione disponibile';

  @override
  String appUpdateAvailableMessage(String version) {
    return 'La versione $version è disponibile. Aggiorna l\'app per le ultime migliorie.';
  }

  @override
  String appUpdateRequiredMessage(String version) {
    return 'Questa versione non è più supportata. Aggiorna alla versione $version per continuare.';
  }

  @override
  String get appUpdateLater => 'Più tardi';

  @override
  String get appUpdateNow => 'Aggiorna';

  @override
  String get rrRoleSurveyor => 'Operatore';

  @override
  String get rrRoleVictim => 'Persona coinvolta / vittima';

  @override
  String get rrTriageNone => 'Non classificato';

  @override
  String get rrTriageRed => 'Rosso – cure immediate';

  @override
  String get rrTriageYellow => 'Giallo – cure differite';

  @override
  String get rrTriageGreen => 'Verde – lesione lieve';

  @override
  String get rrTriageBlack => 'Nero – deceduto / nessuna cura';

  @override
  String get rrConditionInjury => 'Lesione';

  @override
  String get rrConditionIllness => 'Malattia';

  @override
  String get rrAffectedPrefix => 'Coinvolto';

  @override
  String get rrEditStatusTooltip => 'Ruolo, triage, lesioni';

  @override
  String get rrRoleLabel => 'Ruolo';

  @override
  String get rrTriageCategoryLabel => 'Categoria di triage';

  @override
  String get rrInjuriesAndIllnesses => 'Lesioni e malattie';

  @override
  String get rrDescriptionHint => 'Descrizione';

  @override
  String get rrAddItem => 'Aggiungi voce';

  @override
  String get rrDeleteTooltip => 'Elimina';

  @override
  String get rrMeteoSection => 'Meteorologia (facoltativo)';

  @override
  String get rrMetTemp => 'Temperatura dell\'aria (°C)';

  @override
  String get rrMetHumidity => 'Umidità relativa (%)';

  @override
  String get rrMetPressure => 'Pressione atmosferica (hPa)';

  @override
  String get rrMetWind => 'Velocità del vento (m/s)';

  @override
  String get rrMetWindDir => 'Direzione del vento (°)';

  @override
  String get rrMetGust => 'Raffica di vento (m/s)';

  @override
  String get rrMetPrecipIntensity => 'Intensità delle precipitazioni (mm/h)';

  @override
  String get rrMetSolar => 'Radiazione solare (W/m²)';

  @override
  String get rrMetCloud => 'Copertura nuvolosa (ottavi, 0–8)';

  @override
  String get rrMetVisibility => 'Visibilità (m)';

  @override
  String get rrMetSoil => 'Umidità del suolo (%)';

  @override
  String get rrMetAerosol => 'Concentrazione di aerosol (µg/m³)';

  @override
  String get rrPrecipState => 'Stato delle precipitazioni';

  @override
  String get rrPrecipNone => 'Nessuna precipitazione';

  @override
  String get rrPrecipDrizzle => 'Pioggerella';

  @override
  String get rrPrecipRain => 'Pioggia';

  @override
  String get rrPrecipSnow => 'Neve';

  @override
  String get rrPrecipSleet => 'Nevischio';

  @override
  String get rrPrecipHail => 'Grandine';

  @override
  String get rrMetOther => 'Altra osservazione';

  @override
  String get rrGasSection => 'Misura dei gas';

  @override
  String get rrAddGas => 'Aggiungi gas';

  @override
  String get rrGasSpecies => 'Composto';

  @override
  String get rrGasOther => 'Altro';

  @override
  String get rrGasOtherName => 'Nome del composto';

  @override
  String get rrFormulaLabel => 'Formula';

  @override
  String get rrGasConcentration => 'Concentrazione';

  @override
  String get rrGasUnit => 'Unità';

  @override
  String get rrInvalidValue => 'Valore non valido';

  @override
  String get rrGasAmmonia => 'Ammoniaca';

  @override
  String get rrGasBenzene => 'Benzene';

  @override
  String get rrGasPhosphine => 'Fosfina';

  @override
  String get rrGasPhosgene => 'Fosgene';

  @override
  String get rrGasHydrogen => 'Idrogeno';

  @override
  String get rrGasHydrogenCyanide => 'Acido cianidrico';

  @override
  String get rrGasVoc => 'Composti organici volatili';

  @override
  String get rrGasSulfurDioxide => 'Biossido di zolfo';

  @override
  String get rrGasSulfurHexafluoride => 'Esafluoruro di zolfo';

  @override
  String get rrGasHydrogenSulfide => 'Solfuro di idrogeno';

  @override
  String get rrGasChlorine => 'Cloro';

  @override
  String get rrGasMethane => 'Metano';

  @override
  String get rrGasMethanol => 'Metanolo';

  @override
  String get rrGasMethylSalicylate => 'Salicilato di metile';

  @override
  String get rrGasNitricOxide => 'Monossido di azoto';

  @override
  String get rrGasNitrogenDioxide => 'Biossido di azoto';

  @override
  String get rrGasNitrogenOxides => 'Ossidi di azoto';

  @override
  String get rrGasOxygen => 'Ossigeno';

  @override
  String get rrGasOzone => 'Ozono';

  @override
  String get rrGasPropane => 'Propano';

  @override
  String get rrGasCarbonDioxide => 'Anidride carbonica';

  @override
  String get rrGasCarbonMonoxide => 'Monossido di carbonio';

  @override
  String get rrGasToluene => 'Toluene';

  @override
  String get rrGasTributylPhosphate => 'Tributilfosfato';

  @override
  String get measurementTypeMeteorology => 'Meteorologia';

  @override
  String get measurementTypeGasMeasurement => 'Misura dei gas';

  @override
  String get mapAreaButtonTooltip => 'Segna un\'area';

  @override
  String get mapAreaListTooltip => 'Aree segnate';

  @override
  String get mapAreaNewTitle => 'Nuova area';

  @override
  String get mapAreaNameLabel => 'Nome (es. Area rilevata)';

  @override
  String get mapAreaNameRequired => 'Inserisci il nome dell\'area.';

  @override
  String get mapAreaShapeLabel => 'Forma';

  @override
  String get mapAreaPolygon => 'Poligono';

  @override
  String get mapAreaCircle => 'Cerchio';

  @override
  String get mapAreaColorLabel => 'Colore';

  @override
  String get mapAreaStartDrawing => 'Disegna';

  @override
  String get mapAreaHintPolygon => 'Tocca gli angoli, poi premi Fatto.';

  @override
  String get mapAreaHintCircle =>
      'Tocca il centro, poi un punto del bordo per impostare il raggio.';

  @override
  String get mapAreaMinPointsError => 'Servono almeno 3 angoli.';

  @override
  String get mapAreaCircleIncomplete => 'Segna sia il centro sia il raggio.';

  @override
  String get mapAreaUndo => 'Annulla';

  @override
  String get mapAreaDone => 'Fatto';

  @override
  String get mapAreaNoAreas => 'Nessuna area segnata.';

  @override
  String get mapAreaDeleteConfirm => 'Eliminare l\'area selezionata?';

  @override
  String get mapAreaDeleteTooltip => 'Elimina area';

  @override
  String get unitConverterTitle => 'Convertitore di unità';

  @override
  String get unitConverterCategoryLabel => 'Grandezza';

  @override
  String get unitConverterValueLabel => 'Valore';

  @override
  String get unitConverterFromLabel => 'Unità di partenza';

  @override
  String get unitConverterMolarMassLabel => 'Massa molare (g/mol)';

  @override
  String get unitConverterMolarMassHint =>
      'Per convertire tra concentrazione in massa e in volume serve la massa molare, es. CO: 28,01. Calcolo a 25 °C, 1 atm.';

  @override
  String get unitConverterNeedsMolarMass =>
      'Inserisci la massa molare per convertire tra unità di massa e di volume.';

  @override
  String get unitConverterEnterValue => 'Inserisci un valore.';

  @override
  String get unitConverterTapHint =>
      'Tocca una riga: il valore viene convertito in quell\'unità, che diventa l\'unità di partenza.';

  @override
  String get unitConverterGasNote =>
      'L\'unità %LIE della concentrazione di gas non si può convertire, perché dipende dal limite del gas.';

  @override
  String get unitCatDose => 'Dose';

  @override
  String get unitCatDoseRate => 'Rateo di dose';

  @override
  String get unitCatActivity => 'Attività';

  @override
  String get unitCatActivityConcentration => 'Concentrazione di attività';

  @override
  String get unitCatSurfaceContamination => 'Contaminazione superficiale';

  @override
  String get unitCatCountRate => 'Tasso di conteggio';

  @override
  String get unitCatLength => 'Lunghezza';

  @override
  String get unitCatArea => 'Area';

  @override
  String get unitCatVolume => 'Volume';

  @override
  String get unitCatMass => 'Massa';

  @override
  String get unitCatTemperature => 'Temperatura';

  @override
  String get unitCatPressure => 'Pressione';

  @override
  String get unitCatSpeed => 'Velocità';

  @override
  String get unitCatTime => 'Tempo';

  @override
  String get unitCatIrradiance => 'Irradianza';

  @override
  String get unitCatRainRate => 'Intensità della precipitazione';

  @override
  String get unitCatMassConcentration => 'Concentrazione in massa (aerosol)';

  @override
  String get unitCatGasConcentration => 'Concentrazione di gas';

  @override
  String get unitConverterGasPick => 'Scegli il gas (compila la massa molare)';

  @override
  String get decayCalcTitle => 'Calcolatore di decadimento';

  @override
  String get decayCalcIsotope => 'Isotopo';

  @override
  String get decayCalcCustom => 'Altro (emivita personalizzata)';

  @override
  String get decayCalcHalfLife => 'Emivita';

  @override
  String get decayCalcInitialActivity => 'Attività iniziale';

  @override
  String get decayCalcElapsed => 'Tempo trascorso';

  @override
  String get decayCalcTargetActivity => 'Attività obiettivo';

  @override
  String get decayCalcModeForward => 'Attività dopo il tempo t';

  @override
  String get decayCalcModeBackward => 'Tempo fino all\'attività obiettivo';

  @override
  String get decayCalcDistance => 'Distanza (m, facoltativo)';

  @override
  String get decayCalcResultActivity => 'Attività';

  @override
  String get decayCalcResultRemaining => 'Frazione rimanente';

  @override
  String get decayCalcResultHalfLives => 'Numero di emivite';

  @override
  String get decayCalcResultDoseRate => 'Rateo di dose alla distanza';

  @override
  String get decayCalcResultTime => 'Tempo necessario';

  @override
  String get decayCalcErrorTarget =>
      'L\'attività obiettivo deve essere positiva e inferiore a quella iniziale.';

  @override
  String get decayCalcNeedsInput => 'Inserisci i numeri.';

  @override
  String get decayCalcNoHalfLife => 'Inserisci l\'emivita.';

  @override
  String get decayCalcNote =>
      'Decadimento esponenziale puro; non include i figli né altre radiazioni.';

  @override
  String get doseLimitTitle => 'Limite di dose annuale';

  @override
  String get doseLimitCategoryOccupational => 'Professionale';

  @override
  String get doseLimitCategoryPublic => 'Pubblico';

  @override
  String get doseLimitSourceOah => 'Decreto OAH 2/2022 (IV. 29.)';

  @override
  String get doseLimitSourceIaea => 'IAEA GSR Part 3';

  @override
  String get doseLimitUsedLabel => 'utilizzato';

  @override
  String get doseLimitStatusOk => 'entro il limite';

  @override
  String get doseLimitStatusWarning => 'livello di avviso raggiunto';

  @override
  String get doseLimitStatusExceeded => 'limite superato';

  @override
  String get doseLimitNote =>
      'Verifica su un anno; la media su cinque anni dello IAEA non è applicata.';

  @override
  String get displayUnitsHint =>
      'La visualizzazione e il protocollo usano queste unità. Esportazioni (CSV, ZIP) e backup mantengono sempre l\'unità salvata.';

  @override
  String get displayDoseUnitLabel => 'Unità della dose personale';

  @override
  String get displayDoseAutoOption => 'Automatico (µSv, mSv sopra 1 mSv)';

  @override
  String get displaySurfaceUnitLabel =>
      'Unità della contaminazione superficiale';

  @override
  String get displayTemperatureUnitLabel => 'Unità di temperatura';

  @override
  String get displayPressureUnitLabel => 'Unità di pressione';

  @override
  String get displayWindUnitLabel => 'Unità della velocità del vento';

  @override
  String get protoTitle => 'Verbale di misura radiometrica sul campo';

  @override
  String get protoCompany => 'Azienda';

  @override
  String get protoSurveyName => 'Denominazione del rilievo';

  @override
  String get protoLocation => 'Luogo';

  @override
  String get protoStarted => 'Inizio del rilievo';

  @override
  String get protoClosed => 'Fine del rilievo';

  @override
  String get protoNotes => 'Note';

  @override
  String get protoOngoing => 'in corso';

  @override
  String get protoDate => 'Data';

  @override
  String get protoSignature => 'Firma';

  @override
  String get protoSurveyedBy => 'Rilievo eseguito da';

  @override
  String get protoColon => ': ';

  @override
  String get protoDecimalSep => ',';

  @override
  String get protoDateTimeFormat => 'dd/MM/yyyy HH:mm';

  @override
  String get protoDateFormat => 'dd/MM/yyyy';

  @override
  String get protoPointsHeading => 'Punti di misura';

  @override
  String get protoSourceHeading => 'Analisi della sorgente';

  @override
  String get protoNoSourcePoints =>
      'Nessun punto di misura con sorgente assegnata o stima di attività.';

  @override
  String get protoSourceNote =>
      'Sono riportati solo i punti di misura con sorgente assegnata o stima di attività. I valori calcolati hanno solo carattere indicativo.';

  @override
  String get protoDosimeterHeading => 'Dosimetri';

  @override
  String get protoVictimsHeading => 'Persone coinvolte (vittime)';

  @override
  String get protoAreasHeading => 'Aree contrassegnate';

  @override
  String get protoMeteoHeading => 'Meteorologia';

  @override
  String get protoGasHeading => 'Misura dei gas';

  @override
  String get protoPhotosHeading => 'Foto';

  @override
  String get protoScreenshotsHeading => 'Schermate';

  @override
  String get protoPhotoUnreadable => '(foto non leggibile)';

  @override
  String get protoNoDosimeter => 'Nessun dosimetro registrato';

  @override
  String get protoYes => 'sì';

  @override
  String get protoNo => 'no';

  @override
  String get protoColType => 'Tipo';

  @override
  String get protoColValue => 'Valore';

  @override
  String get protoColUnit => 'Unità';

  @override
  String protoColDistance(String unit) {
    return 'Distanza dalla sorgente ($unit)';
  }

  @override
  String get protoColInstrument => 'Strumento';

  @override
  String get protoColGps => 'Coordinate GPS';

  @override
  String protoColGpsAccuracy(String unit) {
    return 'Precisione GPS ($unit)';
  }

  @override
  String get protoColTime => 'Data e ora';

  @override
  String get protoColPhoto => 'File foto';

  @override
  String get protoColEstActivity => 'Attività stimata (dalla misura)';

  @override
  String get protoColAttached => 'Sorgente/i assegnata/e';

  @override
  String get protoColCalcTotal => 'Rateo di dose calcolato';

  @override
  String get protoColMeasured => 'Rateo di dose misurato';

  @override
  String get protoColDiff => 'Scostamento';

  @override
  String get protoColIdentifier => 'Identificativo';

  @override
  String get protoColWearer => 'Portatore';

  @override
  String get protoColReading => 'Lettura (inizio → fine)';

  @override
  String get protoColDose => 'Dose';

  @override
  String get protoColCounted => 'Conteggiato';

  @override
  String get protoColFormula => 'Formula';

  @override
  String get protoColName => 'Nome';

  @override
  String get protoColTriage => 'Triage';

  @override
  String get protoColInjuries => 'Lesioni';

  @override
  String get protoColIllnesses => 'Malattie';

  @override
  String get protoColAreaName => 'Denominazione dell’area';

  @override
  String get protoColShape => 'Forma';

  @override
  String get protoColGeometry => 'Geometria';

  @override
  String get protoColAreaSize => 'Superficie (m²)';

  @override
  String protoColTemp(String unit) {
    return 'Temp. ($unit)';
  }

  @override
  String get protoColHumidity => 'Umidità (%)';

  @override
  String protoColPressure(String unit) {
    return 'Pressione ($unit)';
  }

  @override
  String protoColWind(String unit) {
    return 'Vento ($unit)';
  }

  @override
  String get protoColWindDir => 'Direzione del vento (°)';

  @override
  String protoColGust(String unit) {
    return 'Raffica ($unit)';
  }

  @override
  String get protoColPrecip => 'Precipitazioni';

  @override
  String get protoColPrecipIntensity => 'Intensità precip. (mm/h)';

  @override
  String get protoColSolar => 'Radiazione solare (W/m²)';

  @override
  String get protoColCloud => 'Nuvolosità (ottavi)';

  @override
  String get protoColVisibility => 'Visibilità (m)';

  @override
  String get protoColSoil => 'Umidità del suolo (%)';

  @override
  String get protoColAerosol => 'Aerosol (µg/m³)';

  @override
  String get protoColOther => 'Altro';

  @override
  String get protoShapePolygon => 'Poligono';

  @override
  String get protoShapeCircle => 'Cerchio';

  @override
  String protoCornerPoints(String count) {
    return '$count vertici';
  }

  @override
  String protoCenterRadius(String lat, String lon, String radius) {
    return 'centro: $lat, $lon; raggio: $radius m';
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
    return 'misura $dose';
  }

  @override
  String protoDoseDosimeter(String dose) {
    return 'dosimetro $dose';
  }

  @override
  String protoInstrumentWithSerial(String name, String serial) {
    return '$name (S/N: $serial)';
  }

  @override
  String protoCalibValidUntil(String date) {
    return 'valido fino al $date';
  }

  @override
  String protoCalibCertificate(String number) {
    return 'certificato: $number';
  }

  @override
  String get protoCalibExpiredAtMeasure => ' – SCADUTO al momento della misura';

  @override
  String protoCalibFallback(String date) {
    return 'Calibrazione valida fino al $date';
  }

  @override
  String get protoUnshielded => 'senza schermatura';

  @override
  String protoShieldedActivity(String activity) {
    return 'schermato: $activity';
  }

  @override
  String protoInputData(String measured, String distance) {
    return 'Dati di ingresso: misurato $measured, distanza $distance';
  }

  @override
  String get protoShieldingInline => 'schermatura';

  @override
  String protoTransmission(String value) {
    return 'trasmissione T = $value';
  }

  @override
  String protoNuclideIdPrefix(String text) {
    return 'Identificazione del nuclide: $text';
  }

  @override
  String get protoShotMap => 'Mappa';

  @override
  String get protoShotList => 'Elenco dei punti';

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
  String get mapMeasureTooltip => 'Misura della distanza';

  @override
  String get mapMeasureHint =>
      'Tocca due punti per tracciare una linea. Tocca l’etichetta di una linea per selezionarla, colorarla o eliminarla.';

  @override
  String get mapMeasureClear => 'Cancella tutto';

  @override
  String get mapMeasureDeleteSelected => 'Elimina selezione';

  @override
  String get measurementTypeActivity => 'Attività';

  @override
  String get measurementTypeActivityConcentration =>
      'Concentrazione di attività';

  @override
  String get measurementTypeSpectrum => 'Spettro';

  @override
  String get spectrumKindLabel => 'Tipo di spettro';

  @override
  String get spectrumKindAlpha => 'Alfa';

  @override
  String get spectrumKindBeta => 'Beta';

  @override
  String get spectrumKindGamma => 'Gamma';

  @override
  String get spectrumFileButton => 'Seleziona il file dello spettro (N42)';

  @override
  String get spectrumFileChangeButton => 'Sostituisci il file dello spettro';

  @override
  String get spectrumFileRequiredError =>
      'Seleziona un file dello spettro (N42) o fotografa lo spettro.';

  @override
  String get spectrumParseError =>
      'Il file non può essere letto come spettro N42 (compresso o non valido).';

  @override
  String get spectrumLogScaleLabel => 'Scala logaritmica';

  @override
  String get spectrumChannelAxis => 'Canale';

  @override
  String get spectrumEnergyAxis => 'Energia';

  @override
  String spectrumSummaryText(
    String kind,
    String channels,
    String liveTime,
    String counts,
  ) {
    return '$kind · $channels canali · tempo vivo $liveTime · $counts conteggi';
  }

  @override
  String get spectrumNoFileLabel => 'Nessun file dello spettro';

  @override
  String get basisKindLabel => 'Base del campione';

  @override
  String get basisMass => 'Massa';

  @override
  String get basisVolume => 'Volume';

  @override
  String get basisArea => 'Superficie';

  @override
  String get basisAmountLabel => 'Quantità del campione';

  @override
  String get concentrationCalcTitle =>
      'Calcola la concentrazione dall\'attività totale';

  @override
  String get concentrationTotalActivityLabel => 'Attività totale';

  @override
  String get concentrationCalcButton => 'Calcola nel campo';

  @override
  String get concentrationCalcError =>
      'Inserisci un\'attività totale valida e una quantità di campione positiva.';

  @override
  String protoSpectrumCaption(String idx, String kind, String location) {
    return 'Spettro n. $idx ($kind): $location';
  }

  @override
  String protoSpectrumFile(String name) {
    return 'File dello spettro: $name';
  }

  @override
  String get spectrumKindNeutron => 'Neutrone';

  @override
  String get basisMassSettingLabel =>
      'Unità di massa predefinita (concentrazione)';

  @override
  String get basisVolumeSettingLabel =>
      'Unità di volume predefinita (concentrazione)';

  @override
  String get basisAreaSettingLabel =>
      'Unità di superficie predefinita (concentrazione)';

  @override
  String get spectrumChooseTitle =>
      'Il file contiene più spettri – sceglierne uno';

  @override
  String get csvHeaderBasis => 'Campione (quantità e unità)';

  @override
  String get csvHeaderSpectrum =>
      'Spettro (tipo; canali; tempo vivo; conteggi)';

  @override
  String get measurementTypeCountRate => 'Tasso di conteggio';

  @override
  String get radiationAlpha => 'Alfa';

  @override
  String get radiationBeta => 'Beta';

  @override
  String get radiationGamma => 'Gamma';

  @override
  String get radiationNeutron => 'Neutrone';

  @override
  String get radiationKindLabel => 'Tipo di radiazione';

  @override
  String get doseQuantityLabel => 'Grandezza';

  @override
  String get doseQuantityH10 =>
      'Rateo di equivalente di dose ambientale (H*(10))';

  @override
  String get doseQuantityHp => 'Rateo di equivalente di dose personale (Hp(d))';

  @override
  String get doseQuantityHprime =>
      'Rateo di equivalente di dose direzionale (H\'(d,Ω))';

  @override
  String get doseQuantityKerma => 'Rateo di kerma in aria (K)';

  @override
  String get doseDepthLabel => 'Profondità (d, mm)';

  @override
  String get csvHeaderRadiation => 'Radiazione';

  @override
  String get csvHeaderQuantity => 'Grandezza (dose)';

  @override
  String get surveyPurposeLabel => 'Finalità del rilievo';

  @override
  String get surveyPurposeGeneral => 'Generale (nessuna finalità)';

  @override
  String get purposeWaste => 'Rilievo dei rifiuti';

  @override
  String get purposeEnvironmental => 'Misura ambientale';

  @override
  String get purposeAccident => 'Sopralluogo incidentale';

  @override
  String get purposeSampling => 'Prelievo di campioni';

  @override
  String get protocolFieldsTooltip => 'Campi del verbale';

  @override
  String get protocolFieldsTitle => 'Campi del verbale';

  @override
  String get protocolFieldsWasteSection => 'Dati del collo di rifiuti';

  @override
  String get protocolFieldsCustomSection => 'Campi personalizzati';

  @override
  String get addCustomFieldButton => 'Aggiungi campo';

  @override
  String get customFieldNameLabel => 'Nome del campo';

  @override
  String get customFieldValueLabel => 'Valore';

  @override
  String get registryClassificationTitle => 'Totale del registro';

  @override
  String get sourceNotifyLabel => 'Promemoria di scadenza per questa sorgente';

  @override
  String get activityUnknownCalcWarning =>
      'Attività o data di riferimento ignote: nessun rateo di dose calcolato.';

  @override
  String get surveyClassEmpty =>
      'Questo rilievo non contiene sorgenti. Assegna una sorgente a un punto di misura o aggiungila come sorgente trovata.';

  @override
  String get surveyClassNoRSum =>
      'Nessun R calcolabile: nessuna sorgente inclusa, o nessuna con attività e radionuclide noti.';

  @override
  String get surveyClassLowerBound =>
      'Dati incompleti: la categoria è solo una stima per difetto. Le sorgenti mancanti possono richiedere un livello più severo.';

  @override
  String get surveyClassIncompleteSource =>
      'Dati incompleti: manca attività o radionuclide, quindi non conteggiata nel totale.';

  @override
  String get surveyClassCalcDate => 'Data di calcolo';

  @override
  String get surveyClassCalcDateDefault => 'Predefinito: inizio del rilievo';

  @override
  String get surveyClassIncluded => 'Inclusa nella classificazione del rilievo';

  @override
  String get foundSourceButton => 'Aggiungi sorgente trovata';

  @override
  String get foundSourceTitle => 'Sorgente trovata';

  @override
  String get foundSourceNuclideLabel => 'Radionuclide';

  @override
  String get foundSourceActivityLabel => 'Attività';

  @override
  String get foundSourceOriginLabel => 'Origine';

  @override
  String get foundSourceAddNuclide => 'Aggiungi radionuclide';

  @override
  String get foundSourceUnknownHint =>
      'Se attività o composizione sono ignote, lasciare vuoto. Tale sorgente non entra nel totale di classificazione, viene solo segnalata.';

  @override
  String get foundSourceOriginMeasurement => 'Stimata dal rateo di dose';

  @override
  String get foundSourceOriginShielded =>
      'Da rateo di dose, corretto per schermatura';

  @override
  String get foundSourceOriginSpectrum => 'Dallo spettro';

  @override
  String get foundSourceOriginManual => 'Manuale';

  @override
  String get foundSourceNuclideRequiredError =>
      'Inserire il nome del radionuclide o eliminare la riga.';

  @override
  String get foundSourceNoDistanceError =>
      'Inserire la distanza dalla sorgente.';

  @override
  String get removeFieldTooltip => 'Rimuovi campo';

  @override
  String get protocolFieldPackageId => 'Identificativo del collo';

  @override
  String get protocolFieldMassKg => 'Massa (kg)';

  @override
  String get protocolFieldOrigin => 'Origine (edificio, locale)';

  @override
  String get protocolFieldHalfLife => 'Categoria di emivita';

  @override
  String get protocolFieldContainer => 'Imballaggio';

  @override
  String get protocolFieldStorage => 'Luogo di deposito';

  @override
  String get protocolFieldBetaWork => 'Lavoro con isotopi beta';

  @override
  String get protocolFieldWipeResult => 'Risultato del campione di striscio';

  @override
  String get protocolFieldWasteCategory => 'Classificazione (VLLW / LLW / ILW)';

  @override
  String get protocolFieldMeasuredBy => 'Misurato da';

  @override
  String get halfLifeVeryShort => 'Molto breve (< 65 giorni)';

  @override
  String get halfLifeShortMedium => 'Breve–media (≤ 30 anni)';

  @override
  String get halfLifeLong => 'Lunga (> 30 anni)';

  @override
  String get answerYes => 'Sì';

  @override
  String get answerNo => 'No';

  @override
  String get protoFieldsHeading => 'Dati aggiuntivi';

  @override
  String get protoFieldsColField => 'Campo';

  @override
  String get protoFieldsColValue => 'Valore';

  @override
  String get wasteLimitLabel => 'Limite di kerma in aria (10 cm, 10 mGy/h)';

  @override
  String get wasteLimitNoKerma =>
      'Nessuna misura di kerma in aria (K), limite non verificabile';

  @override
  String get wasteLimitNoValidPoint =>
      'Nessun punto di kerma in aria misurato a 10 cm o meno';

  @override
  String get wasteLimitMaxPrefix => 'massimo';

  @override
  String get wasteLimitOk => 'conforme';

  @override
  String get wasteLimitExceeded => 'non conforme';

  @override
  String get wasteLimitOtherNote => 'i punti H*(10)/Hp non sono confrontati';

  @override
  String get wasteIsotopesLabel => 'Nuclidi';

  @override
  String get wasteNoIsotopes => 'Nessun nuclide inserito';

  @override
  String get wasteIsotopeRowLabel => 'Nuclide';

  @override
  String get wasteHalfLifeLe30 => 'T½ ≤ 30 anni';

  @override
  String get wasteHalfLifeGt30 => 'T½ > 30 anni';

  @override
  String get wasteSLabel => 'Valore S (Σ AK_i / SMEAK_i)';

  @override
  String get wasteSNotComputable =>
      'non calcolabile (massa, attività o valore SMEAK mancante)';

  @override
  String get wasteCategoryLabel => 'Classificazione (indicativa)';

  @override
  String get isotopesSectionTitle => 'Nuclidi e attività';

  @override
  String get isotopeNameLabel => 'Nuclide (es. Co-60)';

  @override
  String get isotopeActivityLabel => 'Attività (Bq)';

  @override
  String get isotopeHalfLifeLabel => 'Emivita';

  @override
  String get addIsotopeButton => 'Aggiungi nuclide';

  @override
  String get removeIsotopeTooltip => 'Rimuovi nuclide';

  @override
  String get purposeDecommissioning =>
      'Declassificazione (fine della sorveglianza)';

  @override
  String get protocolFieldsDecomSection => 'Dati della declassificazione';

  @override
  String get decomLimitLabel =>
      'Limite di equivalente di dose ambientale (10 cm, 1 µSv/h)';

  @override
  String get decomLimitNoH10 =>
      'Nessuna misura H*(10), limite non verificabile';

  @override
  String get decomLimitNoValidPoint =>
      'Nessun punto H*(10) misurato a 10 cm o meno';

  @override
  String get decomLimitOtherNote =>
      'i punti di altre grandezze non sono confrontati';

  @override
  String get decomSurfaceLabel => 'Contaminazione superficiale (3.1–3.3)';

  @override
  String get decomSurfaceMaxPrefix => 'valore massimo misurato';

  @override
  String get decomSurfaceReview =>
      'valutazione necessaria (i limiti dipendono da contaminazione fissa/non fissa e tipo di radiazione)';

  @override
  String get decomSurfaceNone =>
      'nessuna contaminazione superficiale misurata (Bq/cm²)';

  @override
  String get decomWorkplaceName => 'Denominazione del posto di lavoro';

  @override
  String get decomWorkplaceAddress => 'Indirizzo del posto di lavoro';

  @override
  String get decomUsePermit =>
      'Numero di autorizzazione all\'uso di materiale radioattivo';

  @override
  String get decomDeconPermit =>
      'Numero e titolare dell\'autorizzazione alla decontaminazione/smantellamento';

  @override
  String get decomUseEndDate =>
      'Data di fine dell\'uso del materiale radioattivo';

  @override
  String get decomWorkplaceDescription =>
      'Descrizione del posto di lavoro (layout, qualità delle superfici, cappe di aspirazione, raccoglitori di acque reflue)';

  @override
  String get decomDeconMethod =>
      'Metodo di decontaminazione e contaminazione superficiale iniziale';

  @override
  String get decomDismantledEquipment =>
      'Apparecchiature smontate: denominazione e quantità';

  @override
  String get decomWasteRemoved =>
      'Rifiuti radioattivi: tipo, attività, quantità, copia del verbale di ritiro';

  @override
  String get decomReleasedMaterials =>
      'Materiali liberati: tipo, attività, quantità, numero di autorizzazione o notifica di svincolo, copia del verbale di ritiro';

  @override
  String get decomTransferredMaterials =>
      'Materiali radioattivi ceduti ad altro titolare: tipo, attività, quantità, copia del verbale di cessione';

  @override
  String get decomSurfaceMethod =>
      'Metodo di misura della contaminazione superficiale';

  @override
  String get decomSurfaceInstruments =>
      'Strumenti di contaminazione superficiale: tipo, sensibilità, numero di taratura e validità';

  @override
  String get decomDoseInstruments =>
      'Strumenti di rateo di equivalente di dose: tipo, numero di taratura e validità';

  @override
  String get decomSoilMethod =>
      'Materiali strutturali, pareti, pavimento, suolo: metodo di misura e punti di campionamento';

  @override
  String get decomMeasuringOrg =>
      'Nome dell\'organizzazione che effettua le misure';

  @override
  String get decomMeasurers =>
      'Mansione, qualifica professionale e di radioprotezione di chi misura e valuta';

  @override
  String get decomSummary =>
      'Valutazione riassuntiva delle condizioni radiologiche del posto di lavoro';

  @override
  String get decomAssessor =>
      'Qualifica professionale e di radioprotezione del valutatore, numero di abilitazione di esperto';

  @override
  String get decomNoSources =>
      'Nessuna sorgente radioattiva o rifiuto presente nel posto di lavoro (3.7)';

  @override
  String get decomResidualMaterials =>
      'Concentrazione di attività dei materiali che restano nel posto di lavoro (3.8)';

  @override
  String get wasteShortLived => 'a vita breve';

  @override
  String get wasteLongLived => 'a vita lunga';

  @override
  String get planGpsFailed => 'Impossibile ottenere la posizione GPS.';

  @override
  String get planCoordDialogTitle => 'Coordinate del punto di ancoraggio';

  @override
  String get planLatLabel => 'Latitudine';

  @override
  String get planLonLabel => 'Longitudine';

  @override
  String get planInvalidValue => 'Valore non valido.';

  @override
  String get planDistanceLabel => 'Distanza reale A–B (m)';

  @override
  String get planCalibrationTitle => 'Calibra la planimetria';

  @override
  String get planCalibrationHint =>
      '1. Segna il punto A (dove rilevi la posizione GPS), 2. segna il punto B, 3. inserisci la distanza reale tra i due punti in metri.';

  @override
  String get planPointA => 'Punto A';

  @override
  String get planPointB => 'Punto B';

  @override
  String get planGpsAtAButton => 'GPS al punto A';

  @override
  String get planManualCoordButton => 'Inserisci coordinate';

  @override
  String get planDistanceButton => 'Distanza A–B';

  @override
  String get planSaveButton => 'Salva calibrazione';

  @override
  String get surveyMapModeOnline => 'Mappa online';

  @override
  String get surveyMapModePlan => 'Planimetria offline';

  @override
  String get planImageUnreadable => 'Impossibile leggere la planimetria.';

  @override
  String get planSourceImage => 'Immagine caricata';

  @override
  String get planSourceGenerated => 'Sfondo generato';

  @override
  String get planBgWidthLabel => 'Larghezza (m)';

  @override
  String get planBgHeightLabel => 'Altezza (m)';

  @override
  String get planBgColorLabel => 'Colore dello sfondo';

  @override
  String get planColorWhite => 'Bianco';

  @override
  String get planColorLightGrey => 'Grigio chiaro';

  @override
  String get planColorCream => 'Crema';

  @override
  String get planColorLightBlue => 'Azzurro chiaro';

  @override
  String get planColorLightGreen => 'Verde chiaro';

  @override
  String get planCalibrationHintGenerated =>
      'Segna il punto A sulla planimetria (dove rilevi la posizione GPS), poi registra le sue coordinate GPS.';

  @override
  String get planLocalModeSwitch => 'Senza GPS (coordinate locali)';

  @override
  String get planLocalModeHint =>
      'Senza GPS: le posizioni dei punti sono memorizzate in metri (X/Y) all\'interno della planimetria. La scala deriva dalla distanza misurata o dal foglio generato.';

  @override
  String get planAccuracyLabel => 'Precisione';

  @override
  String get planLocalCoordLabel => 'Coordinate locali';

  @override
  String get mapPlaceSourceTooltip => 'Posiziona sorgente';

  @override
  String get mapPlaceSourceCancelTooltip => 'Annulla posizionamento';

  @override
  String get mapPlaceSourceTitle => 'Scegli una sorgente';

  @override
  String get mapPlaceSourceHint =>
      'Tocca la mappa nel punto in cui si trova la sorgente.';

  @override
  String get mapNoSources => 'Nessuna sorgente nell\'elenco centrale.';

  @override
  String get mapSourceRelocate => 'Sposta';

  @override
  String get mapSourceClearPosition => 'Cancella posizione';

  @override
  String get mapSourceDialogClose => 'Chiudi';

  @override
  String get surveyFilterActive => 'Attive';

  @override
  String get surveyFilterOpen => 'Aperte';

  @override
  String get surveyFilterClosed => 'Chiuse';

  @override
  String get surveyFilterArchived => 'Archiviate';

  @override
  String get surveyTimeAll => 'Qualsiasi data';

  @override
  String get surveyTimeLast7 => 'Ultimi 7 giorni';

  @override
  String get surveyTimeLast30 => 'Ultimi 30 giorni';

  @override
  String get surveyTimeThisYear => 'Quest\'anno';

  @override
  String get surveyTimeCustom => 'Periodo personalizzato…';

  @override
  String get surveySortTimeNewest => 'Data: più recenti prima';

  @override
  String get surveySortTimeOldest => 'Data: più vecchie prima';

  @override
  String get surveySortNameAsc => 'Nome: A–Z';

  @override
  String get surveySortNameDesc => 'Nome: Z–A';

  @override
  String get surveyArchiveAction => 'Archivia';

  @override
  String get surveyArchiveConfirmTitle => 'Archiviare questo rilevamento?';

  @override
  String get surveyArchiveConfirmMessage =>
      'Un rilevamento archiviato non compare più nella lista predefinita. I dati restano invariati e si può annullare in qualsiasi momento.';

  @override
  String get surveyUnarchiveAction => 'Ripristina dall\'archivio';

  @override
  String get measurementFilterAllKinds => 'Tutti i tipi';

  @override
  String get measurementFilterSourceOnly => 'Solo posizioni sorgente';

  @override
  String get measurementSortValueHighest => 'Valore: più alto prima';

  @override
  String get measurementSortValueLowest => 'Valore: più basso prima';

  @override
  String get measurementCountShown => 'Risultati';

  @override
  String get sourceOnMapListLabel => 'Sorgente sulla mappa';

  @override
  String get protoPlanHeading => 'Planimetria';

  @override
  String get protoPlanCaption =>
      'Planimetria con i punti di misura (numero) e le sorgenti posizionate sulla mappa (identificativo)';

  @override
  String get protoSourcesOnMapHeading => 'Sorgenti posizionate sulla mappa';

  @override
  String get protoColPosition => 'Posizione';

  @override
  String get measurementTypeChemical => 'Sostanza chimica';

  @override
  String get rrAddChemical => 'Aggiungi sostanza chimica';

  @override
  String get rrChemicalSpecies => 'Sostanza chimica';

  @override
  String get physicalStateLabel => 'Stato fisico';

  @override
  String get physStateGas => 'Gas';

  @override
  String get physStateLiquid => 'Liquido';

  @override
  String get physStateSolid => 'Solido';

  @override
  String get physStateAerosol => 'Aerosol';

  @override
  String get sampleAnalysisTitle => 'Analisi del campione';

  @override
  String get sampleAnalysisAddButton => 'Aggiungi analisi';

  @override
  String get sampleAnalysisEmpty => 'Nessuna analisi per questo campione.';

  @override
  String get sampleAnalysisTooltip => 'Analisi';

  @override
  String get analysisMethodLabel => 'Metodo';

  @override
  String get analysisMethodOther => 'Altro';

  @override
  String get analysisInstrumentLabel => 'Strumento';

  @override
  String get analysisPerformedAtLabel => 'Ora dell\'analisi';

  @override
  String get analysisOperatorLabel => 'Operatore';

  @override
  String get analysisResultLabel => 'Risultato / identificazione';

  @override
  String get analysisNotesLabel => 'Note';

  @override
  String get analysisAttachFile => 'Allega file';

  @override
  String get analysisFileLabel => 'File allegato';

  @override
  String get analysisDeleteConfirm =>
      'Eliminare questa analisi? Anche il file allegato verrà eliminato.';

  @override
  String get rrUnitMode => 'Tipo';

  @override
  String get rrUnitRatio => 'Rapporto';

  @override
  String get rrUnitMassPerBasis => 'Massa / base';

  @override
  String get rrUnitMass => 'Massa';

  @override
  String get rrUnitBasis => 'Base';

  @override
  String get measurementTypeBiological => 'Materiale biologico';

  @override
  String get rrAddBioAgent => 'Aggiungi materiale biologico';

  @override
  String get rrBioAgentName => 'Denominazione';

  @override
  String get rrBioKindLabel => 'Tipo';

  @override
  String get rrBioQuantityLabel => 'Quantità (testo libero)';

  @override
  String get bioKindBacterium => 'Batterio';

  @override
  String get bioKindVirus => 'Virus';

  @override
  String get bioKindToxin => 'Tossina';

  @override
  String get bioKindFungus => 'Fungo';

  @override
  String get bioKindOther => 'Altro';

  @override
  String get pcrTargetLabel => 'Bersaglio (gene, organismo)';

  @override
  String get pcrOutcomeLabel => 'Risultato PCR';

  @override
  String get pcrCtLabel => 'Valore Ct';

  @override
  String get pcrOutcomePositive => 'Positivo';

  @override
  String get pcrOutcomeNegative => 'Negativo';

  @override
  String get pcrOutcomeInvalid => 'Non valido';

  @override
  String get protoBioHeading => 'Materiali biologici';

  @override
  String get protoSampleAnalysesHeading => 'Analisi dei campioni';

  @override
  String get victimDetailsTooltip =>
      'Dati e mappa corporea della persona ferita';

  @override
  String get victimDetailsTitle => 'Persona ferita';

  @override
  String get victimSexLabel => 'Sesso';

  @override
  String get victimSexFemale => 'Donna';

  @override
  String get victimSexMale => 'Uomo';

  @override
  String get victimSexUnknown => 'Sconosciuto';

  @override
  String get victimAgeLabel => 'Età (anni)';

  @override
  String get victimWeightLabel => 'Peso (kg, circa)';

  @override
  String get victimPhantomFront => 'Vista frontale';

  @override
  String get victimPhantomBack => 'Vista posteriore';

  @override
  String get victimPhantomHint =>
      'Tocca la figura per aggiungere un segnalino, tocca un segnalino per modificarlo.';

  @override
  String get victimMarkerTitleNew => 'Nuovo segnalino';

  @override
  String get victimMarkerTitleEdit => 'Modifica segnalino';

  @override
  String get victimMarkerKindLabel => 'Tipo di segnalino';

  @override
  String get victimMarkerKindInjury => 'Lesione';

  @override
  String get victimMarkerKindContamination => 'Contaminazione';

  @override
  String get victimMarkerIsotopeLabel => 'Isotopo';

  @override
  String get victimMarkerNoteLabel => 'Nota (es. ustione, frattura)';

  @override
  String get victimMarkerDelete => 'Elimina segnalino';

  @override
  String get victimMarkersHeading => 'Segnalini';

  @override
  String get victimNoMarkers => 'Nessun segnalino.';

  @override
  String get protoHandoverHeading => 'Dati per il passaggio ospedaliero';

  @override
  String get protoColContamination => 'Contaminazione (isotopo)';

  @override
  String get protoColInjuryLocations => 'Sede della lesione';

  @override
  String get victimMarkerChemicalLabel => 'Contaminante chimico';

  @override
  String get victimMarkerBioLabel => 'Contaminante biologico';

  @override
  String get victimContaminantHeading => 'Contaminazione (facoltativo)';

  @override
  String get victimHeightLabel => 'Altezza (cm)';

  @override
  String get personPhysicalHeading => 'Dati fisici (persone ferite)';

  @override
  String get victimPersonDataHeading => 'Dati personali';

  @override
  String get victimPersonDataHint =>
      'Sesso, età, peso e altezza si modificano nella scheda della persona.';

  @override
  String get personIdentifierLabel => 'Identificativo';

  @override
  String get personAddressLabel => 'Indirizzo';

  @override
  String get lastUsedRoleLabel => 'Ultimo';

  @override
  String get personPatientSheetsHeading => 'Schede pazienti';

  @override
  String get personPatientSheetsEmpty => 'Nessuna scheda paziente.';

  @override
  String get protoIdentityHeading => 'Identificativi delle persone';

  @override
  String get protoPhantomHeading => 'Mappa corporea';

  @override
  String get btnSectionTitle => 'Pulsanti Bluetooth';

  @override
  String get btnEnabledLabel => 'Controllo con pulsanti Bluetooth';

  @override
  String get btnEnabledHelp =>
      'Un telecomando Bluetooth con tasti multimediali (riproduzione, avanti, indietro) e un telecomando a tastiera o per girare le pagine inviano comandi all\'app. Funzionano solo quando l\'app è in primo piano. Su iPhone non si possono usare i tasti del volume.';

  @override
  String get btnKeyboardSectionTitle =>
      'Telecomando a tastiera / per girare pagine';

  @override
  String get btnKeyboardHelp =>
      'Aggiungi un tasto premendolo sul telecomando. Ogni tasto registrato esegue un comando. Riproduzione, avanti e indietro si impostano nei pulsanti sopra.';

  @override
  String get btnKeyboardAdd => 'Aggiungi tasto';

  @override
  String get btnKeyboardLearnTitle => 'Premi un tasto del telecomando';

  @override
  String get btnKeyboardLearnBody =>
      'In attesa della pressione di un tasto. Tocca Annulla per interrompere.';

  @override
  String get btnKeyboardEmpty => 'Nessun tasto aggiunto.';

  @override
  String get pointSavedMessage => 'Misura salvata';

  @override
  String get cameraUnavailableError =>
      'La fotocamera non è disponibile. Controlla l\'autorizzazione alla fotocamera.';

  @override
  String get saveValidationError => 'Alcuni campi sono mancanti o non validi.';

  @override
  String get keepScreenOnLabel => 'Schermo sempre acceso';

  @override
  String get keepScreenOnHelp =>
      'Finché l\'app è aperta, lo schermo non si spegne. Consuma più batteria.';

  @override
  String get btnKeyVolumeUp => 'Volume su';

  @override
  String get btnKeyVolumeDown => 'Volume giù';

  @override
  String get btnKeyPlay => 'Riproduci / pausa';

  @override
  String get btnKeyNext => 'Pulsante successivo';

  @override
  String get btnKeyPrevious => 'Pulsante precedente';

  @override
  String get btnCommandNothing => 'Nessuna';

  @override
  String get btnCommandNewPoint => 'Nuovo punto di misura';

  @override
  String get btnCommandTakePhoto => 'Scatta foto';

  @override
  String get btnCommandModbus => 'Leggi valore Modbus';

  @override
  String get btnCommandSavePoint => 'Salva punto di misura';

  @override
  String get btnCommandSaveAndNew => 'Salva e nuovo punto';

  @override
  String get btnCommandDiscard => 'Annulla (senza salvare)';

  @override
  String get btnCommandNextType => 'Tipo di misura successivo';

  @override
  String get btnCommandPrevType => 'Tipo di misura precedente';

  @override
  String get btnCommandAveraging => 'Avvia / termina media Modbus';

  @override
  String get btnCommandSourcePosition => 'Posizione sorgente sì/no';

  @override
  String get btnCommandToggleAutoLog =>
      'Avvia / ferma la registrazione automatica';

  @override
  String get discardConfirmHint =>
      'Premi di nuovo entro 3 secondi per annullare';

  @override
  String get modbusChannelQuantityLabel => 'Grandezza';

  @override
  String get modbusAverageRadiationOnly =>
      'La media è disponibile solo per i tipi di misura radiometrica (rateo di dose, contaminazione superficiale, rateo di conteggio).';

  @override
  String get autoLogSourcesTitle => 'Canali da registrare';

  @override
  String get autoLogSourcesHelper =>
      'Scelga quali valori degli strumenti registrare. È possibile registrare più strumenti contemporaneamente, ad esempio il CPS di uno e la concentrazione di gas di un altro.';

  @override
  String get autoLogSelectChannel => 'Selezioni almeno un canale.';

  @override
  String get mapColorScaleTitle => 'Grandezza colorata';

  @override
  String get mapScaleRangeSettings => 'Intervallo della scala cromatica';

  @override
  String get mapScaleAutomatic => 'Automatico';

  @override
  String get mapScaleManual => 'Manuale';

  @override
  String get mapScaleMinimum => 'Limite inferiore';

  @override
  String get mapScaleMaximum => 'Limite superiore';

  @override
  String get mapScaleInvalidNumber => 'Inserire un numero valido.';

  @override
  String get mapScaleInvalidRange =>
      'Il limite superiore deve essere maggiore di quello inferiore.';

  @override
  String get mapScaleHideOutside => 'Nascondi i punti fuori intervallo';

  @override
  String get mapScaleOutsideHint =>
      'Altrimenti i punti fuori intervallo sono grigi. Sono sempre esclusi dall\'interpolazione.';

  @override
  String get mapScaleOutsideLegend => 'Fuori intervallo';

  @override
  String get mapInterpolationTitle => 'Livello di interpolazione';

  @override
  String get mapInterpolationSubtitle =>
      'Superficie stimata tra i punti (IDW). Non è una misura, solo una stima.';

  @override
  String get mapInterpolationLegend => 'Stimato (IDW)';

  @override
  String get mapNoScalableValues =>
      'In questo rilievo non ci sono misure numeriche colorabili.';

  @override
  String get mapToolsTooltip => 'Disegno e misura';

  @override
  String get mapLayersTooltip => 'Livelli';

  @override
  String get mapMeasureStopTooltip => 'Termina la misura di distanza';

  @override
  String get mapVisibilityTitle => 'Visualizzazione';

  @override
  String get mapPointsLayerTitle => 'Punti di misura';

  @override
  String get mapAreasLayerTitle => 'Aree';

  @override
  String get mapSourcesLayerTitle => 'Posizioni delle sorgenti';

  @override
  String get mapDistancesLayerTitle => 'Distanze';

  @override
  String get mapToggleAllLabel => 'Attiva/disattiva tutti';

  @override
  String get mapScaleGroupTypes => 'Tipi di misura';

  @override
  String get mapLineDeleteConfirm => 'Eliminare questa linea di misura?';

  @override
  String get mapLineDeleteTooltip => 'Elimina linea di misura';

  @override
  String get mapNoDistanceLines => 'Nessuna linea di misura salvata.';

  @override
  String get personListFieldsTitle => 'Dati visualizzati';

  @override
  String get personListFieldExpiry => 'Date di scadenza';

  @override
  String get personListFieldContact => 'Telefono ed e-mail';

  @override
  String get personListFieldAnnualDose => 'Dose annuale';

  @override
  String get personListFieldDoseBreakdown => 'Dose per fonte';

  @override
  String get personListFieldLimit => 'Utilizzo del limite di dose';

  @override
  String get personListFieldLastStatus => 'Ultimo stato';

  @override
  String get personFilterAll => 'Tutti';

  @override
  String get personFilterExpired => 'Solo scaduti';

  @override
  String get modbusToolTitle => 'Assistente Modbus';

  @override
  String get modbusToolEmpty =>
      'Nessun registro ancora. Aggiungine uno con il pulsante «Nuovo registro».';

  @override
  String get modbusToolAddRegister => 'Nuovo registro';

  @override
  String get modbusToolEditRegister => 'Modifica registro';

  @override
  String get modbusToolReadAll => 'Leggi tutto';

  @override
  String get modbusToolRead => 'Leggi';

  @override
  String get modbusToolWrite => 'Scrivi';

  @override
  String get modbusToolSend => 'Invia';

  @override
  String get modbusToolNameLabel => 'Nome';

  @override
  String get modbusToolKindLabel => 'Tipo';

  @override
  String get modbusToolAddressLabel => 'Indirizzo';

  @override
  String get modbusToolAddressHint =>
      'Indirizzo di protocollo a partire da 0, anche esadecimale (0x10)';

  @override
  String get modbusToolDataTypeLabel => 'Tipo di dato';

  @override
  String get modbusToolByteOrderLabel => 'Ordine dei byte';

  @override
  String get modbusToolScaleLabel => 'Fattore';

  @override
  String get modbusToolScaleHint =>
      'Valore visualizzato = valore grezzo × fattore';

  @override
  String get modbusToolNoteHint => 'es. 0 = 2400, 1 = 4800, 2 = 9600';

  @override
  String get modbusToolInvalidAddress => 'Numero intero tra 0 e 65535';

  @override
  String get modbusToolInvalidValue => 'Valore non valido o fuori intervallo';

  @override
  String get modbusToolValueLabel => 'Nuovo valore';

  @override
  String get modbusToolWriteWarning =>
      'Il comando viene inviato subito allo strumento. Modificando i parametri di comunicazione (baud rate, parità, ID Modbus) la connessione può interrompersi.';

  @override
  String modbusToolWriteOk(String name) {
    return 'Scritto: $name';
  }

  @override
  String modbusToolWriteError(String code) {
    return 'Errore Modbus in scrittura: $code';
  }

  @override
  String get modbusToolNotRead => 'Non ancora letto';

  @override
  String get modbusToolOn => 'ON';

  @override
  String get modbusToolOff => 'OFF';

  @override
  String get modbusToolExport => 'Salva su file';

  @override
  String get modbusToolImport => 'Carica da file';

  @override
  String get modbusToolCopyFrom => 'Copia da un altro strumento';

  @override
  String get modbusToolImportModeTitle => 'Cosa fare con i registri esistenti?';

  @override
  String get modbusToolImportAppend => 'Aggiungi agli esistenti';

  @override
  String get modbusToolImportReplace => 'Sostituisci gli esistenti';

  @override
  String modbusToolImported(int count) {
    return '$count registri aggiunti';
  }

  @override
  String get modbusToolImportInvalid => 'Il file non contiene registri Modbus.';

  @override
  String get modbusToolNoOtherSource =>
      'Nessun altro strumento ha registri salvati.';

  @override
  String get modbusToolPollTitle => 'Interrogazione periodica';

  @override
  String get modbusToolPollInterval => 'Intervallo (s)';

  @override
  String get modbusToolPollStart => 'Avvia';

  @override
  String get modbusToolPollStop => 'Ferma';

  @override
  String modbusToolPollSamples(int count) {
    return '$count interrogazioni';
  }

  @override
  String get modbusToolPollSave => 'Salva interrogazioni';

  @override
  String get modbusToolPollSelectHint => 'Seleziona le righe da interrogare.';

  @override
  String get modbusToolTimeColumn => 'Ora';

  @override
  String get pingButton => 'Ping';

  @override
  String pingOkResult(int ms) {
    return 'Raggiungibile ($ms ms)';
  }

  @override
  String pingFailedResult(String error) {
    return 'Non raggiungibile: $error';
  }

  @override
  String get pingTimeoutResult => 'Nessuna risposta (timeout)';

  @override
  String get scanUnitIdsButton => 'Cerca';

  @override
  String get scanDialogTitle => 'Ricerca Unit ID';

  @override
  String get scanFromLabel => 'Primo ID';

  @override
  String get scanToLabel => 'Ultimo ID';

  @override
  String get scanRangeHint => 'Intervallo valido: 1–247';

  @override
  String get scanRangeInvalid =>
      'Inserisci un numero tra 1 e 247; il primo non deve superare l’ultimo.';

  @override
  String get scanStartButton => 'Avvia';

  @override
  String get scanStopButton => 'Ferma';

  @override
  String get scanRestartButton => 'Nuova ricerca';

  @override
  String scanProgress(int done, int total) {
    return '$done / $total controllati';
  }

  @override
  String scanFoundItem(int id) {
    return 'Unit ID $id – ha risposto';
  }

  @override
  String get scanNoneFound =>
      'Nessun ID ha risposto. Verifica l’indirizzo IP, la porta e l’indirizzo del canale di misura.';

  @override
  String get scanMultipleHint =>
      'Hanno risposto più ID. Con connessione TCP diretta lo strumento spesso risponde a qualsiasi ID; verifica il valore corretto nella documentazione.';

  @override
  String get scanCancelled => 'Interrotto.';

  @override
  String scanProbeChannel(int address) {
    return 'La ricerca interroga l’indirizzo del canale di misura (registro holding $address).';
  }

  @override
  String get scanProbeDefault =>
      'Nessun canale di misura impostato: la ricerca interroga il registro holding 0 e la coil 0. Se lo strumento non risponde, imposta un canale di misura e ripeti la ricerca.';

  @override
  String get autoLogPositionTitle => 'Posizione per strumento';

  @override
  String get autoLogPositionHelper =>
      'I punti di ogni strumento ricevono questa posizione.';

  @override
  String get autoLogPositionSourceLabel => 'Origine della posizione';

  @override
  String get autoLogPositionPhone => 'GPS del telefono';

  @override
  String get autoLogPositionFixed => 'Coordinata fissa';

  @override
  String get autoLogPositionModbus => 'GPS dello strumento (Modbus)';

  @override
  String get autoLogPositionFixedNotSet => 'Nessuna coordinata';

  @override
  String get autoLogPositionPickMap => 'Sulla mappa';

  @override
  String get autoLogPositionType => 'Inserisci';

  @override
  String get autoLogCoordinatesTitle => 'Inserisci coordinate';

  @override
  String get autoLogLatLabel => 'Latitudine (°)';

  @override
  String get autoLogLonLabel => 'Longitudine (°)';

  @override
  String get autoLogCoordinatesInvalid =>
      'La latitudine deve essere tra −90 e 90, la longitudine tra −180 e 180.';

  @override
  String autoLogPositionModbusError(String name) {
    return '$name: GPS Modbus non attivo.';
  }

  @override
  String autoLogPositionFixedError(String name) {
    return '$name: nessuna coordinata fissa.';
  }

  @override
  String get autoLogDistanceNeedsMoving =>
      'La modalità distanza richiede almeno uno strumento con GPS del telefono o Modbus.';

  @override
  String autoLogNoPosition(String name) {
    return 'Nessuna posizione per $name. Il punto viene saltato.';
  }

  @override
  String get autoLogDoseSourceLabel => 'Fonte di dose salvata per le persone';

  @override
  String get autoLogDoseSourceHelper =>
      'Solo la dose di questo strumento viene salvata alle persone. Le altre sono visibili solo durante la misura.';

  @override
  String autoLogDoseSourceLine(String channel, String dose) {
    return 'Dose accumulata ($channel): $dose';
  }

  @override
  String get autoLogDoseSavedMark => ' · salvata per le persone all’arresto';

  @override
  String get mapTimeFilterTooltip => 'Filtro temporale';

  @override
  String get mapTimeFilterStart => 'Inizio';

  @override
  String get mapTimeFilterEnd => 'Fine';

  @override
  String get mapTimeFilterPlay => 'Riproduci';

  @override
  String get mapTimeFilterPause => 'Pausa';

  @override
  String get mapTimeFilterReset => 'Intervallo completo';

  @override
  String mapTimeFilterCount(int count) {
    return '$count punti nel periodo selezionato';
  }

  @override
  String get mapTimeFilterNoSpan =>
      'Tutti i punti sono stati presi nello stesso momento.';

  @override
  String get mapTimeFilterStepBack => 'Un istante indietro';

  @override
  String get mapTimeFilterStepForward => 'Un istante avanti';

  @override
  String get mapTimeFilterSingleMoment => 'Solo l’istante attuale';

  @override
  String get timelapseMenuTooltip => 'Esporta periodo (GIF / PNG)';

  @override
  String get timelapseDialogTitle => 'Esporta periodo';

  @override
  String get timelapseFormatLabel => 'Formato';

  @override
  String get timelapseResolutionLabel => 'Risoluzione (larghezza)';

  @override
  String get timelapseFormatGif => 'GIF';

  @override
  String get timelapseFormatZip => 'PNG (ZIP)';

  @override
  String get timelapseModeLabel => 'Fotogrammi';

  @override
  String get timelapseModeMoment => 'Per istante di misura';

  @override
  String get timelapseModeStep => 'Passo temporale fisso';

  @override
  String get timelapseStepLabel => 'Passo (secondi di misura)';

  @override
  String get timelapseDelayLabel => 'Ritardo per fotogramma (ms)';

  @override
  String timelapseFrameCount(int count) {
    return '$count fotogrammi';
  }

  @override
  String timelapseTooMany(int max) {
    return 'Al massimo $max fotogrammi. Aumenta il passo o riduci il periodo.';
  }

  @override
  String get timelapseStart => 'Esporta';

  @override
  String get timelapseNoPoints => 'Nessun punto di misura da esportare.';

  @override
  String get timelapseNoFrames => 'Nessun fotogramma prodotto.';

  @override
  String timelapseProgress(int done, int total) {
    return 'Fotogramma $done / $total';
  }

  @override
  String get timelapseEncoding => 'Codifica…';

  @override
  String get timelapseExporting => 'Esportazione in corso';

  @override
  String timelapseFailed(String error) {
    return 'Esportazione non riuscita: $error';
  }

  @override
  String get timelapseCancelled => 'Esportazione annullata.';

  @override
  String get warningLevelLabel => 'Livello di avviso';

  @override
  String get alarmLevelLabel => 'Livello di allarme';

  @override
  String warningAboveAlarmError(String type) {
    return '$type: il livello di avviso deve essere inferiore al livello di allarme.';
  }

  @override
  String get autoLogAlarmExceeded => 'Livello di allarme superato';

  @override
  String get autoLogWarningExceeded => 'Livello di avviso superato';

  @override
  String get autoLogStatusMeasuring => 'Misura in corso';

  @override
  String get autoLogStatusStopped => 'Misura arrestata';

  @override
  String get autoLogChartNow => 'ora';

  @override
  String get extDisplayTitle => 'Display esterni';

  @override
  String get extDisplayEnable => 'Mostra la misura sui display';

  @override
  String get extDisplayEnableHint =>
      'Il valore attuale del canale mostrato nella misura automatica viene inviato ai display dell\'elenco.';

  @override
  String get extDisplayLayoutTitle => 'Immagine sul display';

  @override
  String get extDisplayLayoutValueBars => 'Valore e barre';

  @override
  String get extDisplayLayoutValueBarsHint =>
      'In alto il valore, sotto le ultime 16 misure come barre.';

  @override
  String get extDisplayLayoutBigValue => 'Valore grande';

  @override
  String get extDisplayLayoutBigValueHint =>
      'Solo il valore, con cifre a doppia altezza.';

  @override
  String get extDisplayLayoutScroll => 'Testo scorrevole';

  @override
  String get extDisplayLayoutScrollHint =>
      'Il valore e l\'unità scorrono sul display.';

  @override
  String get extDisplayColorLabel => 'Colore normale';

  @override
  String get extDisplayColorHint =>
      'Giallo al livello di avviso, rosso al livello di allarme.';

  @override
  String get extDisplayAlarmTitle => 'Sopra il livello di allarme';

  @override
  String get extDisplayAlarmBlink => 'Fai lampeggiare il valore';

  @override
  String get extDisplayAlarmBeep => 'Fai suonare il cicalino';

  @override
  String get extDisplayAlarmBeepHint =>
      'Il cicalino del display LED emette un breve bip, un display telefono vibra. Suona quando il valore supera il livello di allarme.';

  @override
  String get extDisplayListTitle => 'Display';

  @override
  String get extDisplayPortBusy =>
      'La porta 6328 è occupata e le risposte dei display non arrivano. Probabilmente su questo telefono è aperto Timer Sidekick o Match Sidekick: chiudilo, oppure in Timer Sidekick imposta Impostazioni > In background su Automatico o Si ferma sempre, poi riapri questa pagina.';

  @override
  String get extDisplaySearch => 'Cerca';

  @override
  String get extDisplayAddIp => 'Inserisci IP';

  @override
  String get extDisplayIpLabel => 'Indirizzo IP';

  @override
  String get extDisplayIpInvalid => 'Indirizzo IP non valido.';

  @override
  String get extDisplayEmpty =>
      'Nessun display. Accendi il display sulla stessa Wi-Fi e tocca Cerca.';

  @override
  String get extDisplayKindPhone => 'telefono';

  @override
  String get extDisplayKindLed => 'display LED';

  @override
  String get extDisplayStatusOnline => 'raggiungibile';

  @override
  String get extDisplayStatusOffline => 'non raggiungibile';

  @override
  String get extDisplayStatusLocked => 'protetto da password';

  @override
  String get extDisplayHasPassword => 'sbloccato';

  @override
  String get extDisplayTest => 'Immagine di prova';

  @override
  String get extDisplayUnlock => 'Sblocca con password';

  @override
  String get extDisplayUnlockButton => 'Sblocca';

  @override
  String get extDisplayUnlockHint =>
      'La password del display impostata in Timer Sidekick o Match Sidekick.';

  @override
  String get extDisplayPasswordLabel => 'Password';

  @override
  String get extDisplayUnlocking => 'Sblocco in corso…';

  @override
  String get extDisplayUnlocked => 'Display sbloccato.';

  @override
  String get extDisplayWrongPassword => 'Password errata.';

  @override
  String get extDisplayNoId =>
      'L\'identificativo del display non è leggibile. Serve il firmware 1.1.18 o successivo, e il display deve essere raggiungibile.';

  @override
  String extDisplayPasswordTooShort(int min) {
    return 'La password ha almeno $min caratteri.';
  }

  @override
  String get extDisplayNoAnswer =>
      'Il display non ha risposto. La password è salvata e funzionerà quando il display sarà raggiungibile.';

  @override
  String get extDisplayForgetKey => 'Dimentica password';

  @override
  String get extDisplayRemove => 'Rimuovi';

  @override
  String get extDisplayFirmwareHint =>
      'I display LED mostrano la misura e l\'avviso dal firmware 1.1.20 in poi (nel menu ⋮ del display: Aggiornamento firmware). Se il display è configurato senza password con la chiave comune di Timer Sidekick/Match Sidekick, RadRecon non può controllarlo: impostagli una password lì e sbloccalo qui con la stessa.';

  @override
  String get phoneDisplayTitle => 'Telefono come display';

  @override
  String get phoneDisplayPassword => 'Password del display';

  @override
  String get phoneDisplayPasswordHint =>
      'Con la password, solo un RadRecon che la conosce può inviare qui. Inserisci la stessa password sul telefono di controllo durante lo sblocco.';

  @override
  String get phoneDisplayPasswordRemove => 'Rimuovi password';

  @override
  String get phoneDisplayPasswordSet => 'Password impostata.';

  @override
  String get phoneDisplayPasswordRemoved => 'Password rimossa.';

  @override
  String get phoneDisplayPortBusy =>
      'La porta 6327 è occupata: un’altra app (Timer Sidekick o Match Sidekick) è in modalità display su questo telefono. Esci da quella modalità o chiudi l’app.';

  @override
  String phoneDisplayConnected(String ip) {
    return 'Controllato da $ip';
  }

  @override
  String get phoneDisplayWaiting =>
      'In attesa di un controller… Sull\'altro telefono: Display esterni → Cerca.';

  @override
  String get phoneDisplayOwnIp => 'Indirizzo';

  @override
  String get phoneDisplayHint =>
      'Tocca per nascondere il testo. Lo schermo resta acceso finché questa pagina è aperta.';

  @override
  String get signTitle => 'Display di avviso';

  @override
  String get signIconLabel => 'Simbolo';

  @override
  String get signIconNone => 'Nessuno';

  @override
  String get signIconRadiation => 'Pericolo radiazioni';

  @override
  String get signIconBiohazard => 'Rischio biologico';

  @override
  String get signIconChemical => 'Sostanza chimica';

  @override
  String get signIconToxic => 'Sostanza tossica';

  @override
  String get signIconWarning => 'Avvertenza generica';

  @override
  String get signIconNoEntry => 'Divieto di accesso';

  @override
  String get signIconInfo => 'Informazione';

  @override
  String get signTextLabel => 'Testo';

  @override
  String get signTextHint => 'Un messaggio per chi è sul posto';

  @override
  String get signPreset1 => 'Pericolo radiazioni – divieto di accesso';

  @override
  String get signPreset2 => 'Area interdetta';

  @override
  String get signPreset3 => 'Solo con dispositivi di protezione';

  @override
  String get signPreset4 => 'Punto di raccolta';

  @override
  String get signPreset5 => 'Misura in corso, attendere';

  @override
  String get signModeLabel => 'Cosa mostrare';

  @override
  String get signModeIcon => 'Solo il simbolo';

  @override
  String get signModeText => 'Solo il testo';

  @override
  String get signModeAlternate => 'Alternati';

  @override
  String get signColorLabel => 'Colore del testo';

  @override
  String get signBlink => 'Fai lampeggiare il simbolo';

  @override
  String get signDisplaysLabel => 'Display';

  @override
  String get signNoDisplays =>
      'Nessun display. Cercali nella pagina Display esterni.';

  @override
  String get signManageDisplays => 'Gestisci i display';

  @override
  String get signShow => 'Mostra';

  @override
  String get signStop => 'Rimuovi';

  @override
  String signShown(int count) {
    return 'L\'avviso è su $count display.';
  }

  @override
  String get signStopped => 'Avviso rimosso.';

  @override
  String get signNoTarget => 'Seleziona almeno un display.';

  @override
  String signActiveHint(int count) {
    return 'Visibile su $count display. Lì la misura è in pausa finché non lo rimuovi.';
  }

  @override
  String get signFirmwareHint =>
      'I display LED richiedono il firmware 1.1.20 o successivo. Il display LED scrive le lettere accentate della maggior parte delle lingue europee; quelle mancanti vengono sostituite.';

  @override
  String get firmwareMenu => 'Aggiornamento firmware';

  @override
  String get firmwareTitle => 'Firmware del display';

  @override
  String get firmwareRecheck => 'Controlla di nuovo';

  @override
  String firmwareInstalled(String version) {
    return 'Versione installata: $version';
  }

  @override
  String get firmwareUnknown => 'La versione del display non è leggibile.';

  @override
  String firmwareAvailable(String version) {
    return 'Versione disponibile: $version';
  }

  @override
  String get firmwareLatestUnknown =>
      'La versione disponibile non si può scaricare.';

  @override
  String get firmwareUpToDate => 'Il display è aggiornato.';

  @override
  String get firmwareBusyNow =>
      'Sul display è in corso un timer o un test. Fermalo prima dell\'aggiornamento.';

  @override
  String get firmwareStart => 'Avvia aggiornamento';

  @override
  String get firmwareDownloading => 'Download…';

  @override
  String get firmwareUploading => 'Invio al display…';

  @override
  String get firmwareRestarting => 'Il display si riavvia…';

  @override
  String firmwareDone(String version) {
    return 'Aggiornato a $version.';
  }

  @override
  String firmwareFailed(String message) {
    return 'Aggiornamento non riuscito: $message';
  }

  @override
  String get firmwareHint =>
      'Il display accetta solo firmware Sidekick firmato. Non spegnere il display durante l\'aggiornamento e resta su questa pagina.';

  @override
  String get displayNameLabel => 'Nome (per esempio Ingresso)';

  @override
  String displayFirmwareVersion(String version) {
    return 'firmware $version';
  }

  @override
  String displayBattery(int percent, String volts) {
    return 'Batteria: ~$percent% ($volts V)';
  }

  @override
  String get displayBatteryLow =>
      'La batteria è sotto il limite impostato, ricaricala.';

  @override
  String get displayLockedHint =>
      'Il display è protetto da password e RadRecon non la conosce ancora. Sbloccalo con la sua password.';

  @override
  String get displaySectionPicture => 'Immagine';

  @override
  String get displayPowerLabel => 'Immagine accesa';

  @override
  String get displayPowerHint =>
      'Spento, il display è buio ma resta in rete e si può riaccendere in qualsiasi momento.';

  @override
  String displayBrightness(int percent) {
    return 'Luminosità: $percent%';
  }

  @override
  String get displayOrientationLabel => 'Rotazione';

  @override
  String get displayOrientationUp => 'Su';

  @override
  String get displayOrientationRight => 'Destra';

  @override
  String get displayOrientationDown => 'Capovolto';

  @override
  String get displayOrientationLeft => 'Sinistra';

  @override
  String get displaySettingsSavedHint =>
      'Il display ricorda luminosità e rotazione e si riavvia con esse.';

  @override
  String get displayBuzzerTest => 'Prova cicalino';

  @override
  String get displaySectionAccess => 'Accesso';

  @override
  String get displayKeyForgotten => 'Password dimenticata.';

  @override
  String get displayOffShort => 'spento';

  @override
  String get signSpeed => 'Velocità di scorrimento';

  @override
  String get signTextSize => 'Dimensione lettere';

  @override
  String get signTextSizeSmall => 'piccola';

  @override
  String get signTextSizeTall => 'alta';

  @override
  String get signTextSizeLarge => 'grande';

  @override
  String get autoLogEventsTitle => 'Eventi';

  @override
  String get autoLogEventsClear => 'Cancella eventi';

  @override
  String autoLogEventsShowAll(int count) {
    return 'Tutti i $count eventi';
  }

  @override
  String get autoLogEventsShowLess => 'Meno';

  @override
  String autoLogEventStart(int count) {
    return 'Misura avviata, $count canali';
  }

  @override
  String autoLogEventStop(int count) {
    return 'Misura arrestata, $count punti registrati';
  }

  @override
  String autoLogEventAlarm(String channel, String value) {
    return 'Livello di allarme superato: $channel, $value';
  }

  @override
  String autoLogEventWarning(String channel, String value) {
    return 'Livello di avviso superato: $channel, $value';
  }

  @override
  String autoLogEventNormal(String channel, String value) {
    return 'Tornato normale: $channel, $value';
  }

  @override
  String autoLogEventReadError(String instrument, String message) {
    return 'Errore di lettura: $instrument: $message';
  }

  @override
  String autoLogEventRecovered(String instrument, int count) {
    return 'Connessione ripristinata: $instrument (dopo $count letture fallite)';
  }

  @override
  String get autoLogEventWifiBound =>
      'La Wi-Fi non ha internet: il traffico dello strumento resta sulla Wi-Fi, non sui dati mobili.';

  @override
  String get autoLogFullScreen => 'Strumento a schermo intero';

  @override
  String get autoLogFullScreenExit => 'Esci dallo schermo intero';

  @override
  String get navDocuments => 'Doc';

  @override
  String get navWarningSign => 'Display';

  @override
  String get navExtDisplays => 'Display';

  @override
  String get navPhoneDisplay => 'Display telefono';

  @override
  String get phoneDisplayNormalStyle => 'Vista telefono';

  @override
  String get phoneDisplayLedStyle => 'Vista LED';

  @override
  String get signPresetAdd => 'Aggiungi';

  @override
  String get signPresetEditTitle => 'Testo frequente';

  @override
  String get signPresetEditHint =>
      'Tocca per usarlo, × lo elimina, tieni premuto per modificarlo.';

  @override
  String signPresetDeleted(String text) {
    return 'Eliminato: $text';
  }

  @override
  String get signPresetUndo => 'Annulla';

  @override
  String get autoLogEventsCopy => 'Copia negli appunti';

  @override
  String get autoLogEventsCopied => 'Eventi copiati negli appunti.';

  @override
  String get autoLogEventsShare => 'Invia (e-mail, messaggio, file)';

  @override
  String get autoLogEventsFileTitle =>
      'RadRecon – eventi della registrazione automatica';

  @override
  String get navFullScreen => 'Strumento';

  @override
  String get navSaveAndNew => 'Salva + nuovo';

  @override
  String get navAutoLog => 'Reg. auto';

  @override
  String get navProtocol => 'Verbale';

  @override
  String get navSearching => 'Ricerca…';

  @override
  String get navAddIp => 'Indirizzo IP';

  @override
  String get navNewCompany => 'Nuova azienda';

  @override
  String get navCompanyFromFile => 'Da file';

  @override
  String get extDisplayLayoutValueUnit => 'Valore e unità';

  @override
  String get extDisplayLayoutValueUnitHint =>
      'Il valore in grande, sotto l’unità (es. nSv/h).';

  @override
  String autoLogEventFirstValue(String value) {
    return 'Primo valore ricevuto: $value';
  }

  @override
  String get autoLogAvgSwitch => 'Salvataggio mediato';

  @override
  String get autoLogAvgSwitchHint =>
      'Salva la media con la sua incertezza invece di ogni lettura. Resta fermo durante la media.';

  @override
  String get autoLogAvgFixed => 'Tempo fisso';

  @override
  String get autoLogAvgPrecision => 'Precisione obiettivo';

  @override
  String get autoLogAvgSecondsLabel => 'Tempo di media (secondi)';

  @override
  String get autoLogAvgTargetLabel => 'Incertezza obiettivo (k=2), %';

  @override
  String get autoLogAvgMaxLabel => 'Al massimo (secondi)';

  @override
  String autoLogAvgInvalid(int seconds) {
    return 'Il tempo di media deve essere di almeno $seconds secondi (5 s e il doppio dell’intervallo), l’incertezza obiettivo tra 0,5 e 100 %.';
  }

  @override
  String get autoLogAvgStayStill => 'Media in corso: non muovere lo strumento!';

  @override
  String autoLogAvgProgress(int elapsed, int total, int count) {
    return 'Media: $elapsed / $total s · $count letture';
  }

  @override
  String autoLogAvgUncertainty(String percent) {
    return 'Incertezza ora: ±$percent % (k=2)';
  }

  @override
  String get autoLogAvgUncertaintyPending => 'Incertezza: ancora poche letture';

  @override
  String autoLogAvgStartFixed(int seconds) {
    return 'Salvataggio mediato: un punto medio ogni $seconds secondi';
  }

  @override
  String autoLogAvgStartTarget(String percent, int seconds) {
    return 'Salvataggio mediato: fino a ±$percent % (k=2), al massimo $seconds s';
  }

  @override
  String autoLogAvgSaved(String channel, String value, int count, int seconds) {
    return 'Media salvata ($channel): $value (1σ, n=$count, $seconds s)';
  }

  @override
  String autoLogAvgTargetMissed(int seconds) {
    return 'La precisione obiettivo non è stata raggiunta in $seconds s; la media è stata salvata comunque.';
  }

  @override
  String autoLogAvgMoved(String instrument, int meters) {
    return 'Spostamento durante la media: $instrument, circa $meters m';
  }

  @override
  String autoLogAvgMovedNote(int meters) {
    return 'Spostamento di circa $meters m durante la media';
  }

  @override
  String get simShot => 'Tempo d’attacco';

  @override
  String get simGame => 'Tempo di gioco';

  @override
  String get simScore => 'Punteggio';

  @override
  String get simExclusions => 'Espulsioni';

  @override
  String get simTimeout => 'Time-out';

  @override
  String get simLap => 'Tempo sul giro';

  @override
  String get simTotal => 'Tempo totale';

  @override
  String get simLaps => 'Giri';

  @override
  String get simTimeOfDay => 'Ora';

  @override
  String get bgSectionTitle => 'In background';

  @override
  String get bgAutomatic => 'Automatico (predefinito)';

  @override
  String get bgAutomaticHint =>
      'Una registrazione automatica in corso continua a raccogliere dati e ad aggiornare i display in background. Senza registrazione la porta dei display viene liberata, così Timer Sidekick o Match Sidekick sullo stesso telefono possono raggiungerli.';

  @override
  String get bgAlwaysStop => 'Si ferma sempre';

  @override
  String get bgAlwaysStopHint =>
      'La registrazione automatica si ferma quando l’app va in background o lo schermo si blocca, e la porta dei display viene liberata.';

  @override
  String get bgAlwaysRun => 'Continua sempre';

  @override
  String get bgAlwaysRunHint =>
      'La porta dei display non viene liberata in background. Timer Sidekick e Match Sidekick sullo stesso telefono non possono allora raggiungere i display.';

  @override
  String get bgPhoneNote =>
      'Il telefono può sospendere un’app in background dopo un po’, soprattutto un iPhone. Per registrazioni lunghe tieni l’app in primo piano.';

  @override
  String get signPreview => 'Anteprima';

  @override
  String get signPreviewTooltip =>
      'Mostra il cartello a schermo intero su questo telefono prima di inviarlo';

  @override
  String get signPreviewHint =>
      'Ecco come apparirà sui display. Tocca per chiudere.';

  @override
  String get displaysPurpose =>
      'Mostra avvisi per le persone sul posto su display LED o telefoni in modalità display della stessa rete LAN o Wi-Fi; durante l’acquisizione automatica mostrano il valore misurato.';

  @override
  String get ocrProfiles => 'Profili fotocamera';

  @override
  String get ocrProfile => 'Profilo';

  @override
  String get ocrProfileTitle => 'Profilo fotocamera';

  @override
  String get ocrProfilesEmpty =>
      'Nessun profilo fotocamera. Aggiungine uno per il display di uno strumento e l’app leggerà il valore dall’immagine.';

  @override
  String get ocrNewProfile => 'Nuovo profilo';

  @override
  String get ocrGeneric => 'Fotocamera (generica)';

  @override
  String get ocrDuplicate => 'Duplica';

  @override
  String ocrCopyName(String name) {
    return '$name (copia)';
  }

  @override
  String get ocrDeleteTitle => 'Elimina profilo';

  @override
  String ocrDeleteBody(String name) {
    return 'Eliminare questo profilo: $name? Le misure registrate con esso restano.';
  }

  @override
  String get ocrSettingsTitle => 'Impostazioni fotocamera';

  @override
  String get ocrUnitApp => 'Solo il numero, con l’unità dell’app';

  @override
  String get ocrNumberOnlyHelper =>
      'Le lettere sul display vengono ignorate. Se è chiaramente visibile un’altra unità, il valore non viene accettato.';

  @override
  String get ocrIssueUnitDiffers =>
      'Il display mostra un’unità diversa da quella impostata.';

  @override
  String get ocrTabCamera => 'Anteprima';

  @override
  String get ocrTabSettings => 'Impostazioni';

  @override
  String get ocrProfileName => 'Nome del profilo';

  @override
  String get ocrManufacturer => 'Produttore (facoltativo)';

  @override
  String get ocrModel => 'Modello (facoltativo)';

  @override
  String get ocrInstrumentHelper =>
      'I punti vengono salvati con questo strumento e la sua taratura.';

  @override
  String get ocrRoiValue => 'Valore';

  @override
  String get ocrRoiUnit => 'Unità';

  @override
  String get ocrUnitPlace => 'Dove compare l’unità';

  @override
  String get ocrUnitTogether => 'Insieme al valore';

  @override
  String get ocrUnitSeparate => 'In un’area separata';

  @override
  String get ocrUnitAlternating => 'Alternata al valore';

  @override
  String get ocrUnitManual => 'Solo il numero, con un’unità impostata';

  @override
  String get ocrConfiguredUnit => 'Unità impostata';

  @override
  String get ocrConfiguredUnitHelper =>
      'La misura riceve i valori in questa unità. Un’altra unità riconosciuta viene convertita solo con un fattore noto.';

  @override
  String get ocrAliasHelper =>
      'Se un’unità viene sempre letta in modo diverso (ad es. pSv/h invece di µSv/h), associala qui a quella corretta.';

  @override
  String get ocrAliasAdd => 'Aggiungi grafia';

  @override
  String get ocrAliasText => 'Testo riconosciuto';

  @override
  String get ocrSectionRecognition => 'Riconoscimento';

  @override
  String get ocrDisplayType => 'Tipo di display';

  @override
  String get ocrDisplayDotMatrix => 'Matrice di punti';

  @override
  String get ocrDisplayOther => 'Altro';

  @override
  String get ocrMethod => 'Metodo di riconoscimento';

  @override
  String get ocrMethodHelper =>
      'Sette segmenti per le cifre LCD e LED a segmenti, generale per i display grafici o a matrice di punti.';

  @override
  String get ocrMethodAuto => 'Entrambi, devono coincidere';

  @override
  String get ocrMethodGeneral => 'Riconoscimento testo generale';

  @override
  String get ocrMethodSevenSegment => 'Sette segmenti';

  @override
  String get ocrDecimalSeparator => 'Separatore decimale sul display';

  @override
  String get ocrDecimalAuto => 'Automatico';

  @override
  String get ocrDecimalDot => 'Punto (1.23)';

  @override
  String get ocrDecimalComma => 'Virgola (1,23)';

  @override
  String get ocrDecimalNone => 'Nessuno, numeri interi';

  @override
  String get ocrDecimals => 'Numero di decimali (facoltativo)';

  @override
  String get ocrDecimalsHelper =>
      'Impostalo solo se lo strumento mostra sempre lo stesso numero di decimali. Protegge da un punto decimale perso.';

  @override
  String get ocrRangeMin => 'Minimo atteso';

  @override
  String get ocrRangeMax => 'Massimo atteso';

  @override
  String get ocrRangeInvalid => 'Il minimo deve essere inferiore al massimo.';

  @override
  String get ocrMinConfidence => 'Affidabilità minima';

  @override
  String get ocrStableFrames => 'Letture concordanti richieste';

  @override
  String get ocrFrequency => 'Frequenza di riconoscimento';

  @override
  String get ocrFrequencyHelper =>
      'Se il display si aggiorna ogni secondo, la frequenza deve superare il numero di letture concordanti, altrimenti il valore non diventa mai stabile.';

  @override
  String get ocrSectionImage => 'Immagine';

  @override
  String get ocrRotation => 'Rotazione immagine';

  @override
  String get ocrBrightness => 'Luminosità';

  @override
  String get ocrContrast => 'Contrasto';

  @override
  String get ocrDenoise => 'Riduzione del rumore';

  @override
  String get ocrAcquisitionMode => 'Modalità di registrazione';

  @override
  String get ocrAcquisitionHelper =>
      'L’intervallo si imposta nella registrazione automatica. Il salvataggio mediato e quello a distanza seguono sempre il proprio ritmo.';

  @override
  String get ocrModeTime => 'A intervalli';

  @override
  String get ocrModeChange => 'Al cambiamento';

  @override
  String get ocrModeCombined => 'A intervalli e al cambiamento';

  @override
  String get ocrChangeThreshold => 'Minima variazione significativa';

  @override
  String get ocrChangeHelper => '0 registra ogni variazione stabile.';

  @override
  String get ocrStatusStarting => 'Avvio fotocamera…';

  @override
  String get ocrStatusSearching => 'Ricerca del display';

  @override
  String get ocrStatusConfirming => 'Verifica, tieni fermo';

  @override
  String get ocrStatusStable => 'Lettura stabile';

  @override
  String get ocrStatusUncertain => 'Lettura incerta';

  @override
  String get ocrStatusUnknownUnit => 'Unità sconosciuta';

  @override
  String get ocrStatusInvalid => 'Lettura non valida';

  @override
  String get ocrStatusPaused => 'In pausa';

  @override
  String get ocrStatusCameraError => 'Errore fotocamera';

  @override
  String get ocrStatusEngineError => 'Errore di riconoscimento testo';

  @override
  String get ocrIssueNoNumber =>
      'Nessun numero leggibile nell’area selezionata.';

  @override
  String get ocrIssueMultiple =>
      'Sono visibili più numeri. Restringi l’area a un solo valore.';

  @override
  String get ocrIssueAmbiguous => 'Carattere ambiguo nel numero.';

  @override
  String get ocrIssueIncomplete => 'Il numero è incompleto.';

  @override
  String get ocrIssueSeparator =>
      'Il separatore decimale è ambiguo. Impostalo nel profilo.';

  @override
  String get ocrIssueSeparatorMissing =>
      'Probabilmente manca il separatore decimale. Controlla il display.';

  @override
  String get ocrIssueOverRange =>
      'Lo strumento segnala fuori scala o un errore.';

  @override
  String get ocrIssueUnitMissing =>
      'Nessuna unità visibile. Selezionala o impostala a mano.';

  @override
  String get ocrIssueUnitUnknown =>
      'L’unità non è identificabile o convertibile.';

  @override
  String get ocrIssueOutOfRange =>
      'Il valore è fuori dall’intervallo atteso. Confermalo se è corretto.';

  @override
  String get ocrIssueLowConfidence =>
      'Affidabilità bassa. Avvicinati o migliora l’illuminazione.';

  @override
  String get ocrIssueDisagree => 'I due metodi leggono valori diversi.';

  @override
  String get ocrNoValidReading => 'nessuna lettura stabile recente dal display';

  @override
  String ocrConfidenceValue(int percent) {
    return 'Affidabilità: $percent%';
  }

  @override
  String get ocrRawText => 'Testo riconosciuto';

  @override
  String get ocrVerifyNotice =>
      'Verifica sempre le letture della fotocamera sul display dello strumento, soprattutto in radioprotezione e operazioni NBCR.';

  @override
  String get ocrCorrect => 'Correggi';

  @override
  String get ocrCorrectTitle => 'Correggi o conferma il valore';

  @override
  String get ocrCorrectInvalid => 'Inserisci un numero e scegli un’unità.';

  @override
  String get ocrTorch => 'Torcia';

  @override
  String get ocrRetry => 'Riprova';

  @override
  String get ocrPause => 'Pausa';

  @override
  String get ocrResume => 'Riprendi';

  @override
  String get ocrAim => 'Regola l’area';

  @override
  String get ocrScanButton => 'Leggi dal display';

  @override
  String get ocrScanTitle => 'Leggi display';

  @override
  String get ocrUseValue => 'Usa questo valore';

  @override
  String ocrNoteRead(String text, String confidence) {
    return 'Letto con la fotocamera: «$text», affidabilità $confidence';
  }

  @override
  String ocrNoteCorrected(String text) {
    return 'Letto con la fotocamera, confermato o corretto a mano; testo riconosciuto: «$text»';
  }

  @override
  String ocrNoteAveraged(int count, String confidence) {
    return 'Media di $count letture della fotocamera, affidabilità minima $confidence';
  }

  @override
  String get navPhoto => 'Foto';

  @override
  String get ocrStatusHeld => 'Fatto, valore bloccato';

  @override
  String get ocrReset => 'Ripristina predefinite';

  @override
  String get ocrResetDone =>
      'Impostazioni predefinite ripristinate. Salva per mantenerle.';

  @override
  String get ocrSaveAsNew => 'Salva come nuovo profilo';

  @override
  String get ocrProfileSaved => 'Profilo salvato';

  @override
  String get ocrUnsavedTitle => 'Salvare le modifiche?';

  @override
  String get ocrDiscard => 'Ignora';

  @override
  String get ocrHintSwitch => 'Proponi l’altro riconoscimento';

  @override
  String get ocrHintSwitchHelper =>
      'Quando non si ottiene un valore. Vale per tutti i profili.';

  @override
  String get ocrTryOther => 'Prova con';

  @override
  String get ocrReadAgain => 'Rileggi';
}
