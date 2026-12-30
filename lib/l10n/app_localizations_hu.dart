// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hungarian (`hu`).
class AppLocalizationsHu extends AppLocalizations {
  AppLocalizationsHu([String locale = 'hu']) : super(locale);

  @override
  String get appTitle => 'RadRecon';

  @override
  String get instrumentsTooltip => 'Műszerek';

  @override
  String get searchHint => 'Keresés';

  @override
  String get searchNoResults => 'Nincs találat';

  @override
  String get alertThresholdsTooltip => 'Riasztási küszöbök';

  @override
  String get noSurveysYet => 'Még nincs felmérés. Indíts egyet a + gombbal.';

  @override
  String get newSurveyButton => 'Új felmérés';

  @override
  String get newSurveyDialogTitle => 'Új felmérés';

  @override
  String get surveyNameLabel => 'Megnevezés';

  @override
  String get surveyLocationLabel => 'Helyszín (opcionális)';

  @override
  String get editSurveyDetailsTooltip => 'Megnevezés és helyszín szerkesztése';

  @override
  String get editSurveyDetailsTitle => 'Felmérés adatainak szerkesztése';

  @override
  String get cancelButton => 'Mégse';

  @override
  String get deletePointTooltip => 'Mérési pont törlése';

  @override
  String get deletePointTitle => 'Mérési pont törlése';

  @override
  String get deletePointBody =>
      'Biztosan törlöd ezt a mérési pontot? A hozzá tartozó forrás-hozzárendelések és a módosítási napló is törlődik. Ez nem visszavonható.';

  @override
  String get startButton => 'Indítás';

  @override
  String surveyDefaultTitle(String date) {
    return 'Felmérés – $date';
  }

  @override
  String get noLocationPlaceholder => '—';

  @override
  String get doseUnitSectionTitle => 'Dózisteljesítmény alapegysége';

  @override
  String get doseUnitSectionHint =>
      'Új mérésnél ezek az egységek vannak előre kiválasztva. Rögzítéskor legördülő listából lehet másikat választani, beírni nem kell, és egységváltáskor a beírt szám automatikusan átváltódik. A dózisteljesítmény riasztási küszöbe is átváltódik.';

  @override
  String get unitsSectionTitle => 'Mértékegységek';

  @override
  String get activityUnitLabel => 'Aktivitás alapegysége';

  @override
  String get decimalSeparatorLabel => 'Tizedesjel a jegyzőkönyvben';

  @override
  String get decimalSeparatorHint =>
      'A jegyzőkönyv (Word és PDF) számai ezt használják. A GPS-koordináták mindig ponttal jelennek meg.';

  @override
  String get decimalSeparatorAuto => 'Az alkalmazás nyelve szerint';

  @override
  String get decimalSeparatorComma => 'Vessző (1,5)';

  @override
  String get decimalSeparatorDot => 'Pont (1.5)';

  @override
  String get distanceUnitLabel => 'Távolság alapegysége';

  @override
  String get activityPlainLabel => 'Aktivitás';

  @override
  String get measuredDoseRatePlainLabel => 'Mért dózisteljesítmény';

  @override
  String get distanceFromSourcePlainLabel => 'Távolság a forrástól';

  @override
  String get sourceDistancePlainLabel => 'Távolság a mérési ponttól';

  @override
  String get activityAtManufacturePlainLabel => 'Aktivitás gyártáskor';

  @override
  String get invalidDistancePlainError =>
      'Adj meg egy érvényes, pozitív távolságot.';

  @override
  String get invalidActivityPlainError => 'Adj meg egy érvényes aktivitást.';

  @override
  String get invalidDoseRatePlainError =>
      'Adj meg egy érvényes dózisteljesítményt.';

  @override
  String get distanceFromSourceShortLabel => 'Táv. forrástól';

  @override
  String get calculatedActivityResultLabel => 'Számított aktivitás';

  @override
  String get distanceIntervalPlainLabel => 'Távolságköz';

  @override
  String get modbusQuantityLabel => 'Mit ad vissza a regiszter';

  @override
  String get modbusRegisterUnitLabel => 'A regiszter mértékegysége';

  @override
  String get modbusQuantityHelper =>
      'Rögzítéskor az app a kiolvasott értéket a Beállításokban választott alapegységre váltja.';

  @override
  String get autoLogTypeFromInstrument =>
      'Az automata naplózás a műszerhez beállított mennyiséget rögzíti.';

  @override
  String get nuclideIdSectionTitle => 'Nuklid-azonosítás';

  @override
  String get nuclideStatusNone => 'Nincs megadva';

  @override
  String get nuclideStatusIdentified => 'Azonosított nuklid(ok)';

  @override
  String get nuclideStatusUnknown => 'Ismeretlen';

  @override
  String get nuclideStatusOther => 'Egyéb (nem szerepel a listában)';

  @override
  String get nuclideStatusMixture => 'Feltételezhetően több forrás (keverék)';

  @override
  String get nuclideKnownListLabel => 'Nuklidok a listából';

  @override
  String get nuclideCustomLabel => 'Egyéb nuklid neve';

  @override
  String get nuclideAddButton => 'Hozzáadás';

  @override
  String get nuclideRequiredError =>
      'Adj meg legalább egy nuklidot, vagy válaszd az Ismeretlen lehetőséget.';

  @override
  String get csvHeaderNuclides => 'Nuklid-azonosítás';

  @override
  String get nuclideDoneButton => 'Kész';

  @override
  String get unshieldedActivityLabel => 'Aktivitás (árnyékolás nélkül)';

  @override
  String get shieldingSectionTitle => 'Árnyékolás (opcionális)';

  @override
  String get shieldingHint =>
      'Ha a forrás árnyékolás mögött van, add meg az anyagát és a vastagságát — a program az árnyékolt forrás tényleges aktivitását is megbecsüli.';

  @override
  String get shieldingMaterialLabel => 'Árnyékoló anyag';

  @override
  String get shieldingNoneOption => 'Nincs árnyékolás';

  @override
  String get shieldingThicknessLabel => 'Árnyékolás vastagsága';

  @override
  String get shieldingThicknessError => 'Adj meg pozitív vastagságot';

  @override
  String get shieldedActivityLabel => 'Árnyékolt forrás becsült aktivitása';

  @override
  String get shieldingDisclaimer =>
      'Közelítő becslés: a gyengítést félértékréteg-modell írja le (a vastagság minden HVL-nyi egységén felezi a dózisteljesítményt), tájékoztató HVL-értékekkel. A szórt sugárzás (buildup), a forrás geometriája és a sugárzási spektrum egyszerűsítve szerepel, ezért az eredmény inkább felülbecsli az aktivitást. Hatósági jegyzőkönyvhöz ellenőrizd hiteles forrásból.';

  @override
  String get shieldingMaterialLead => 'Ólom';

  @override
  String get shieldingMaterialSteel => 'Acél (vas)';

  @override
  String get shieldingMaterialConcrete => 'Beton';

  @override
  String get shieldingMaterialTungsten => 'Wolfram';

  @override
  String get shieldingMaterialAluminium => 'Alumínium';

  @override
  String get shieldingMaterialWater => 'Víz';

  @override
  String get csvUnshieldedNote => 'árnyékolás nélkül';

  @override
  String get csvShieldedSourceNote => 'árnyékolt forrás';

  @override
  String get shieldingAddLayer => 'Réteg hozzáadása';

  @override
  String get shieldingLayerLabel => 'Réteg';

  @override
  String get shieldingRemoveLayer => 'Réteg törlése';

  @override
  String get doseRateUnshieldedLabel => 'Dózisteljesítmény (árnyékolás nélkül)';

  @override
  String get doseRateShieldedLabel => 'Dózisteljesítmény az árnyékolás mögött';

  @override
  String get calibrationSectionTitle => 'Hitelesítés és kalibrálás';

  @override
  String get calibrationKindVerification => 'Hitelesítés';

  @override
  String get calibrationKindCalibration => 'Kalibrálás';

  @override
  String get calibrationAddButton => 'Bejegyzés hozzáadása';

  @override
  String get calibrationDialogTitle => 'Hitelesítés / kalibrálás bejegyzés';

  @override
  String get calibrationKindLabel => 'Típus';

  @override
  String get calibrationPerformedOnLabel => 'Elvégzés dátuma';

  @override
  String get calibrationValidUntilLabel => 'Érvényes eddig';

  @override
  String get calibrationCertificateLabel => 'Bizonylat száma';

  @override
  String get calibrationPerformedByLabel => 'Végezte (labor / hatóság)';

  @override
  String get calibrationAttachFile => 'Bizonylat csatolása';

  @override
  String get calibrationRemoveFile => 'Csatolmány törlése';

  @override
  String get calibrationOpenFile => 'Bizonylat megnyitása / megosztása';

  @override
  String get calibrationEmptyList => 'Még nincs bejegyzés.';

  @override
  String get calibrationStatusValid => 'Érvényes';

  @override
  String get calibrationStatusSoon => 'Hamarosan lejár';

  @override
  String get calibrationStatusExpired => 'LEJÁRT';

  @override
  String get calibrationStatusUnknown => 'Nincs adat';

  @override
  String get calibrationExpiredWarning =>
      'Figyelem: a kiválasztott műszer hitelesítése/kalibrálása lejárt. Érvényes eddig:';

  @override
  String get calibrationSoonWarning =>
      'Figyelem: a kiválasztott műszer hitelesítése/kalibrálása hamarosan lejár. Érvényes eddig:';

  @override
  String get calibrationUnknownWarning =>
      'A kiválasztott műszernél nincs hitelesítési/kalibrálási adat.';

  @override
  String get calibrationSaveAnywayTitle => 'Lejárt hitelesítés/kalibrálás';

  @override
  String get calibrationSaveAnywayBody =>
      'A mérés lejárt hitelesítésű/kalibrálású műszerrel készült, a jegyzőkönyvben ez jelölve lesz. Mented?';

  @override
  String get calibrationSaveAnywayConfirm => 'Mentés mégis';

  @override
  String get calibrationValidUntilBeforeError =>
      'Az érvényesség nem lehet az elvégzés előtt';

  @override
  String get csvHeaderInstrumentCalibration =>
      'Műszer hitelesítése/kalibrálása';

  @override
  String get personPhoneLabel => 'Telefonszám';

  @override
  String get personEmailLabel => 'E-mail cím';

  @override
  String get personAddEmail => 'E-mail cím hozzáadása';

  @override
  String get personRemoveEmail => 'E-mail törlése';

  @override
  String get personEmailInvalidError => 'Érvénytelen e-mail cím';

  @override
  String get personCertificatesTitle => 'Bizonyítványok';

  @override
  String get personCertificateAdd => 'Bizonyítvány hozzáadása';

  @override
  String get personCertificateDialogTitle => 'Bizonyítvány';

  @override
  String get personCertificateNameLabel =>
      'Megnevezés (pl. sugárvédelmi vizsga)';

  @override
  String get personCertificateNumberLabel => 'Bizonyítvány száma';

  @override
  String get personCertificateIssuerLabel => 'Kiállító';

  @override
  String get personCertificateIssuedLabel => 'Kiállítás dátuma';

  @override
  String get personCertificateNameRequired =>
      'Add meg a bizonyítvány megnevezését';

  @override
  String get personCertificateValidBeforeError =>
      'Az érvényesség nem lehet a kiállítás előtt';

  @override
  String get personCertificatesEmpty => 'Még nincs bizonyítvány.';

  @override
  String get sourceCertificateTitle => 'Műbizonylat';

  @override
  String get sourceCertificateAttach => 'Műbizonylat csatolása';

  @override
  String get sourceCertificateEmpty => 'Nincs csatolt műbizonylat.';

  @override
  String get companyDocumentsTooltip => 'Cég dokumentumai és engedélyei';

  @override
  String get companyDocumentNew => 'Új dokumentum';

  @override
  String get companyDocumentEdit => 'Dokumentum szerkesztése';

  @override
  String get companyDocumentTitleLabel => 'Dokumentum megnevezése';

  @override
  String get companyDocumentIdentifierLabel =>
      'Azonosító (iktatószám, engedélyszám)';

  @override
  String get companyDocumentIssuerLabel => 'Kiadó / hatóság';

  @override
  String get companyDocumentIssuedLabel => 'Kiadás vagy hatályba lépés dátuma';

  @override
  String get companyDocumentValidUntilLabel =>
      'Érvényes / felülvizsgálandó eddig';

  @override
  String get companyDocumentFilesTitle => 'Csatolt fájlok';

  @override
  String get companyDocumentAttach => 'Fájl csatolása';

  @override
  String get companyDocumentsEmpty => 'Még nincs dokumentum.';

  @override
  String get companyDocumentDeleteTitle => 'Dokumentum törlése';

  @override
  String get companyDocumentDeleteConfirm =>
      'Biztosan törlöd ezt a dokumentumot?';

  @override
  String get companyDocSuggestionsLabel => 'Gyakori dokumentumok';

  @override
  String get companyDocSuggestRadiationPolicy =>
      'Munkahelyi Sugárvédelmi Szabályzat';

  @override
  String get companyDocSuggestRadiationDescription => 'Sugárvédelmi Leírás';

  @override
  String get companyDocSuggestPhysicalProtection => 'Fizikai Védelmi Terv';

  @override
  String get companyDocSuggestEmergencyPlan =>
      'Balesetelhárítási Intézkedési Terv';

  @override
  String get companyDocSuggestOfficialLicense => 'Hatósági engedély';

  @override
  String get nuclideEditButton => 'Nuklidok módosítása';

  @override
  String get languageSectionTitle => 'Nyelv';

  @override
  String get languageSystemOption => 'Telefon nyelve';

  @override
  String get settingsTitle => 'Beállítások';

  @override
  String get appearanceSectionTitle => 'Megjelenés';

  @override
  String get autoLogChartPointsLabel => 'Automatikus mérés: diagram pontjai';

  @override
  String get autoLogChartPointsHint =>
      'Az idődiagram legfeljebb ennyi legutóbbi mintát mutat.';

  @override
  String get autoLogChartPointsAll => 'Mind';

  @override
  String get autoLogChartSourceLabel => 'Diagram csatornája';

  @override
  String get autoLogChartResetTooltip => 'Diagram újraindítása';

  @override
  String get themeLight => 'Világos';

  @override
  String get themeDark => 'Sötét';

  @override
  String get themeSystem => 'Rendszer';

  @override
  String get alertThresholdExplanation =>
      'A figyelmeztetési szint felett az automatikus mérés kijelzője és oszlopai sárgára váltanak. A riasztási szint felett pirosra váltanak, és mérési pont rögzítésekor az app hangjelzéssel és felugró üzenettel figyelmeztet. Üresen hagyva az adott szint nincs használatban.';

  @override
  String get noThresholdSetHint => 'Nincs küszöb beállítva';

  @override
  String get saveButton => 'Mentés';

  @override
  String get settingsSavedMessage => 'Beállítások mentve.';

  @override
  String get measurementTypeDoseRate => 'Dózisteljesítmény';

  @override
  String get measurementTypeSurfaceContamination => 'Felületi szennyezettség';

  @override
  String get measurementTypeCps => 'Beütésszám (cps)';

  @override
  String get measurementTypeNeutronCps => 'Neutron beütésszám (cps)';

  @override
  String get measurementTypeSample => 'Mintavétel';

  @override
  String get instrumentDeleteTitle => 'Műszer törlése';

  @override
  String instrumentDeleteConfirm(String name) {
    return '\"$name\" törlése? A hozzá tartozó korábbi mérések megmaradnak, csak a műszer-hivatkozás törlődik róluk.';
  }

  @override
  String get deleteButton => 'Törlés';

  @override
  String get noInstrumentsYet =>
      'Még nincs felvéve műszer. Adj hozzá egyet a + gombbal.';

  @override
  String get noCalibrationData => 'Nincs kalibrációs adat';

  @override
  String nextCalibrationOn(String date) {
    return 'Következő kalibráció: $date';
  }

  @override
  String get noSerialNumber => 'sorozatszám nélkül';

  @override
  String get newInstrumentButton => 'Új műszer';

  @override
  String get editInstrumentTitle => 'Műszer szerkesztése';

  @override
  String get instrumentNameLabel => 'Műszer neve / típusa';

  @override
  String get requiredFieldError => 'Kötelező';

  @override
  String get serialNumberLabel => 'Sorozatszám';

  @override
  String get nextCalibrationLabel => 'Következő kalibráció dátuma';

  @override
  String get notSetLabel => 'Nincs megadva';

  @override
  String get calibrationFactorLabel => 'Kalibrációs tényező';

  @override
  String get modbusConnectedLabel => 'WiFi Modbus/TCP-n elérhető';

  @override
  String get modbusHostLabel => 'IP cím / host';

  @override
  String get modbusPortLabel => 'Port (pl. 502)';

  @override
  String get modbusUnitIdLabel => 'Modbus Unit ID (slave cím)';

  @override
  String get modbusRegisterAddressLabel => 'Regiszter cím (pl. 294)';

  @override
  String get modbusRegisterAddressHelper =>
      'A mért érték (float32) kezdő holding regisztere';

  @override
  String get modbusGpsEnabledLabel => 'GPS pozíció olvasása Modbuson';

  @override
  String get modbusGpsLatAddressLabel =>
      'Szélesség regiszter (float32, alap: 426)';

  @override
  String get modbusGpsLonAddressLabel =>
      'Hosszúság regiszter (float32, alap: 428)';

  @override
  String get pickPositionTitle => 'Pozíció kiválasztása';

  @override
  String get confirmPositionButton => 'Pozíció megerősítése';

  @override
  String get isotopeCalculatorTitle => 'Izotóp kalkulátor';

  @override
  String get gammaConstantsDisclaimer =>
      'A Γ-állandók tájékoztató referenciaértékek. Hatósági jegyzőkönyvhöz ellenőrizd őket hiteles forrásból, mielőtt dokumentálod az eredményt.';

  @override
  String get isotopeLabel => 'Izotóp';

  @override
  String get modeDoseFromActivity => 'Aktivitásból\ndózisteljesítmény';

  @override
  String get modeActivityFromDose => 'Dózisteljesítményből\naktivitás';

  @override
  String get distanceFromSourceLabel => 'Távolság a forrástól (m)';

  @override
  String get activityLabel => 'Aktivitás (MBq)';

  @override
  String get measuredDoseRateLabel => 'Mért dózisteljesítmény (µSv/h)';

  @override
  String get calculateButton => 'Számítás';

  @override
  String get invalidDistanceError =>
      'Adj meg egy érvényes, pozitív távolságot (m).';

  @override
  String get invalidActivityError => 'Adj meg egy érvényes aktivitást (MBq).';

  @override
  String get invalidDoseRateError =>
      'Adj meg egy érvényes dózisteljesítményt (µSv/h).';

  @override
  String calculationErrorMessage(String error) {
    return 'Számítási hiba: $error';
  }

  @override
  String calculatedDoseRateResult(String uSvH, String nSvH) {
    return 'Számított dózisteljesítmény: $uSvH µSv/h\n($nSvH nSv/h)';
  }

  @override
  String calculatedActivityResult(String mbq, String gbq) {
    return 'Számított aktivitás: $mbq MBq\n($gbq GBq)';
  }

  @override
  String get distanceToolTitle => 'Távolságmérés';

  @override
  String get locationServiceDisabledError =>
      'A helyszolgáltatás ki van kapcsolva.';

  @override
  String get locationPermissionDeniedError =>
      'Helymeghatározási jogosultság megtagadva.';

  @override
  String gpsErrorMessage(String error) {
    return 'GPS hiba: $error';
  }

  @override
  String get selectTargetFirstError => 'Előbb válaszd ki a célpontot.';

  @override
  String get noGpsPositionError =>
      'Nincs GPS pozíció. Frissítsd, vagy válassz kiindulópontot.';

  @override
  String get selectStartPointError => 'Válassz kiindulópontot.';

  @override
  String get selectTargetPointError => 'Válaszd ki a célpontot.';

  @override
  String get startFromCurrentPositionLabel =>
      'Kiindulópont: jelenlegi pozícióm';

  @override
  String get noPositionFetchedYet => 'Nincs lekérve';

  @override
  String get refreshGpsButton => 'GPS frissítése';

  @override
  String get startPointLabel => 'Kiindulópont';

  @override
  String get targetPointLabel => 'Célpont';

  @override
  String get liveTrackingLabel => 'Élő követés';

  @override
  String get liveTrackingSubtitle =>
      'Folyamatosan frissíti a távolságot és az irányt séta közben.';

  @override
  String get calculateDistanceButton => 'Kiszámítás';

  @override
  String get liveTrackingRunningHint =>
      'Élő követés fut — sétálj a nyíl irányába.';

  @override
  String get sourceSearchTitle => 'Forráskereső';

  @override
  String get measurementTypeLabel => 'Mérés típusa';

  @override
  String pointsRecordedForType(int count) {
    return '$count rögzített pont ehhez a típushoz ezen a felmérésen belül.';
  }

  @override
  String get lowConfidenceWarning =>
      'Kevés pont (< 4) — a becslés bizonytalan, vegyél fel több mérést a keresési terület más-más pontjain.';

  @override
  String gradientEstimateLabel(String value, String unit) {
    return 'Becsült gradiens: $value $unit/m';
  }

  @override
  String get directionEstimateHint => 'Erre nő a mért érték a becslés szerint.';

  @override
  String get sourceSearchDisclaimer =>
      'A javasolt irány egyszerű lineáris gradiens-becslésen alapul a felmérésen belül eddig rögzített pontokból. Zajos terepi adatoknál, kevés pontnál, vagy ha a valódi forrás a mért terület méretéhez képest messze van, pontatlan lehet. Csak tájékoztató jellegű, nem helyettesíti a szakmai megítélést.';

  @override
  String get newMeasurementButton => 'Új mérés felvétele';

  @override
  String get mapTitle => 'Térkép';

  @override
  String get noPointsRecordedYet => 'Még nincs rögzített mérési pont.';

  @override
  String get saveScreenshotTooltip => 'Képernyőkép mentése a jegyzőkönyvhöz';

  @override
  String get screenshotSavedMessage =>
      'Térkép elmentve — a jegyzőkönyv exportálásakor csatolva lesz.';

  @override
  String screenshotErrorMessage(String error) {
    return 'Képernyőkép hiba: $error';
  }

  @override
  String valueLabel(String value, String unit) {
    return 'Érték: $value $unit';
  }

  @override
  String distanceFromSourceValue(String value) {
    return 'Táv. forrástól: $value m';
  }

  @override
  String timestampLabel(String value) {
    return 'Időpont: $value';
  }

  @override
  String get sourcePositionLabel => 'Forrás pozíció';

  @override
  String get editButton => 'Szerkesztés';

  @override
  String get closeSurveyTitle => 'Felmérés lezárása';

  @override
  String get closeSurveyConfirm =>
      'Lezárás után a jegyzőkönyv a mai dátumot fogja mutatni befejezési időpontként. A pontokat ez nem zárolja, később is szerkesztheted őket.';

  @override
  String get closeSurveyButton => 'Lezárás';

  @override
  String get surveyClosedMessage => 'Felmérés lezárva.';

  @override
  String get listScreenshotSavedMessage =>
      'Lista képernyőkép elmentve — a jegyzőkönyv exportálásakor csatolva lesz.';

  @override
  String exportErrorMessage(String error) {
    return 'Export hiba: $error';
  }

  @override
  String importErrorMessage(String error) {
    return 'Import hiba: $error';
  }

  @override
  String protocolShareSubject(String title) {
    return 'Jegyzőkönyv – $title';
  }

  @override
  String dataExportSubject(String title) {
    return 'Mérési pontok (adat) – $title';
  }

  @override
  String csvExportSubject(String title) {
    return 'Mérési pontok (CSV) – $title';
  }

  @override
  String get importDoneTitle => 'Importálás kész';

  @override
  String importedPointsMessage(int points, int instruments, int sources) {
    return '$points pont importálva.\n$instruments új műszer létrehozva.\n$sources új sugárforrás létrehozva.';
  }

  @override
  String get okButton => 'Rendben';

  @override
  String get toolsTooltip => 'Eszközök';

  @override
  String get autoLogMenuItem => 'Automatikus mérés';

  @override
  String get captureListScreenshotMenuItem => 'Lista képernyőkép mentése';

  @override
  String get protocolFormatTitle => 'Jegyzőkönyv formátuma';

  @override
  String get protocolFormatWord => 'Word (.docx)';

  @override
  String get protocolFormatPdf => 'PDF';

  @override
  String get protocolIncludeImages => 'Képek a jegyzőkönyvben';

  @override
  String get protocolShrinkImages => 'Képek kicsinyítése (max. 1600 px)';

  @override
  String get protocolAutoRotate => 'Automatikus forgatás (EXIF)';

  @override
  String get pointCopyTooltip => 'Másolat: új mérés ugyanezen a helyen';

  @override
  String pointGroupLabel(String index, String total) {
    return '$index/$total mérés';
  }

  @override
  String get sessionDoseLabel => 'Felmérési dózis';

  @override
  String get dosimeterDoseLabel => 'Doziméter';

  @override
  String get dosimeterValueLabel => 'Kiértékelt dózis';

  @override
  String get includeInAnnualLabel => 'Beszámít az éves dózisba';

  @override
  String get notCountedInAnnualLabel => 'nem számít az éves dózisba';

  @override
  String get calcDoseFromPointsButton => 'Számítás a pontokból';

  @override
  String get calcDoseNeedTwoPoints =>
      'Legalább 2 dózisteljesítmény-pont kell a számításhoz.';

  @override
  String calcDoseResultInfo(int count) {
    return '$count pontból számítva (lineáris interpoláció)';
  }

  @override
  String get dosimetersButton => 'Doziméterek';

  @override
  String get addDosimeterButton => 'Doziméter hozzáadása';

  @override
  String get dosimeterKindEpdGamma => 'EPD gamma (elektronikus)';

  @override
  String get dosimeterKindEpdNeutron => 'EPD neutron (elektronikus)';

  @override
  String get dosimeterKindTlOfficial => 'TL/OSL passzív (hivatalos)';

  @override
  String get dosimeterKindTlWorkplace => 'TL/OSL passzív (munkahelyi)';

  @override
  String get dosimeterTypeLabel => 'Típus';

  @override
  String get dosimeterIdentifierLabel => 'Azonosító';

  @override
  String get dosimeterPersonLabel => 'Viselője';

  @override
  String get dosimeterNobody => 'Nincs hozzárendelve';

  @override
  String get dosimeterStartLabel => 'Kezdő állás';

  @override
  String get dosimeterEndLabel => 'Záró állás';

  @override
  String get dosimeterEndBeforeStartError =>
      'A záró állás nem lehet kisebb a kezdőnél.';

  @override
  String get noDosimetersYet => 'Még nincs doziméter ennél a felmérésnél.';

  @override
  String get dosimeterEditTitle => 'Doziméter';

  @override
  String get dosimeterNoReading => 'nincs adat';

  @override
  String get dosimeterDeleteTitle => 'Doziméter törlése';

  @override
  String get dosimeterDeleteMessage =>
      'Biztosan törlöd ezt a doziméter-bejegyzést?';

  @override
  String get exportProtocolMenuItem => 'Jegyzőkönyv exportálása';

  @override
  String get exportJsonMenuItem => 'Pontok exportálása (adat, ZIP)';

  @override
  String get exportCsvMenuItem => 'Pontok exportálása (táblázat, CSV)';

  @override
  String get importJsonMenuItem => 'Pontok importálása (ZIP / JSON)';

  @override
  String get newPointButton => 'Új pont';

  @override
  String sampleTakenListLabel(String date) {
    return 'Mintavétel · $date';
  }

  @override
  String get unknownModbusError => 'Ismeretlen Modbus hiba.';

  @override
  String get noValidPositionError => 'Nincs érvényes pozíció megadva.';

  @override
  String get thresholdExceededTitle => 'Riasztási küszöb túllépve';

  @override
  String thresholdExceededMessage(
    String value,
    String unit,
    String type,
    String threshold,
  ) {
    return 'A mért érték ($value $unit) eléri vagy meghaladja a(z) $type típushoz beállított küszöböt ($threshold $unit).';
  }

  @override
  String get newPointTitle => 'Új mérési pont';

  @override
  String get editPointTitle => 'Pont szerkesztése';

  @override
  String get locationLabelFieldLabel => 'Helyszín megnevezése';

  @override
  String get measuredValueLabel => 'Mért érték';

  @override
  String get numberRequiredError => 'Számot adj meg';

  @override
  String get unitLabel => 'Egység';

  @override
  String get instrumentLabel => 'Műszer';

  @override
  String get addInstrumentTooltip => 'Új műszer felvétele';

  @override
  String get queryingLabel => 'Lekérdezés...';

  @override
  String modbusQueryButton(String name) {
    return 'Modbus lekérdezés ($name)';
  }

  @override
  String get sourcePositionSwitchLabel => 'Ez a forrás pozíció (max. érték)';

  @override
  String get sampleTakenSwitchLabel => 'Fizikai mintavétel történt itt';

  @override
  String get sampleContainerLabel => 'Edény azonosító';

  @override
  String get sampleAmountLabel => 'Mennyiség';

  @override
  String get sampleUnitLabel => 'Egység';

  @override
  String get sampleUnitOther => 'Egyéb';

  @override
  String get sampleUnitCustomLabel => 'Egység megnevezése';

  @override
  String get sampleAmountInvalid => 'Számot adj meg (pl. 2,5 vagy 2.5)';

  @override
  String get sampleMethodLabel => 'Mintavétel módja';

  @override
  String get notesLabel => 'Megjegyzés';

  @override
  String get takePhotoLabel => 'Fotó készítése';

  @override
  String get retakePhotoLabel => 'Fotó cseréje';

  @override
  String get chooseFromGalleryLabel => 'Kiválasztás a galériából';

  @override
  String get positionLabel => 'Pozíció';

  @override
  String get latitudeLabel => 'Szélesség (lat)';

  @override
  String get longitudeLabel => 'Hosszúság (lon)';

  @override
  String get invalidValueError => 'Érvénytelen';

  @override
  String get liveGpsButton => 'Élő GPS';

  @override
  String get onMapButton => 'Térképen';

  @override
  String get autoLogDisclaimer =>
      'A rögzítés csak addig fut, amíg ez a képernyő nyitva van. Ha a telefon kikapcsol vagy másik appra váltasz, a mérés szünetel — visszatéréskor újra kell indítani.';

  @override
  String get noModbusInstrumentMessage =>
      'Nincs Modbus/TCP-n elérhető műszer beállítva. Vegyél fel egyet a Műszerek listában (WiFi Modbus/TCP kapcsoló be, IP, Unit ID és regiszter cím kitöltve).';

  @override
  String get triggerModeTime => 'Idő alapú';

  @override
  String get triggerModeDistance => 'Táv alapú';

  @override
  String get intervalSecondsLabel => 'Időköz (másodperc)';

  @override
  String get distanceIntervalLabel => 'Távolságköz (méter)';

  @override
  String get connectingLabel => 'Kapcsolódás...';

  @override
  String get stopButton => 'Leállítás';

  @override
  String get loggingRunningLabel => 'Rögzítés fut...';

  @override
  String get loggingStoppedLabel => 'Rögzítés leállítva';

  @override
  String capturedPointsLabel(int count) {
    return 'Rögzített pontok: $count';
  }

  @override
  String lastValueLabel(String value, String unit) {
    return 'Utolsó érték: $value $unit';
  }

  @override
  String failedReadingsLabel(int count) {
    return 'Sikertelen olvasások: $count';
  }

  @override
  String lastErrorSuffix(String error) {
    return ' (utolsó hiba: $error)';
  }

  @override
  String get intervalMinError =>
      'Az időköznek legalább 1 másodpercnek kell lennie.';

  @override
  String get distanceMinError =>
      'A távolságnak legalább 1 méternek kell lennie.';

  @override
  String modbusConnectErrorMessage(String error) {
    return 'Modbus kapcsolódási hiba: $error';
  }

  @override
  String get csvHeaderSerialNumber => 'Sorszám';

  @override
  String get csvHeaderLocation => 'Helyszín';

  @override
  String get csvHeaderType => 'Típus';

  @override
  String get csvHeaderValue => 'Érték';

  @override
  String get csvHeaderUnit => 'Egység';

  @override
  String get csvHeaderDistanceFromSource => 'Táv. forrástól';

  @override
  String get csvHeaderInstrument => 'Műszer';

  @override
  String get csvHeaderGpsLatitude => 'GPS szélesség';

  @override
  String get csvHeaderGpsLongitude => 'GPS hosszúság';

  @override
  String get csvHeaderGpsAccuracy => 'GPS pontosság';

  @override
  String get csvHeaderTimestamp => 'Időpont';

  @override
  String get csvHeaderSample => 'Mintavétel';

  @override
  String get csvHeaderNotes => 'Megjegyzés';

  @override
  String get csvHeaderEstimatedActivity => 'Becsült aktivitás (mérésből)';

  @override
  String get csvHeaderAttachedSources => 'Hozzárendelt forrás(ok)';

  @override
  String get csvHeaderCalculatedDoseRate => 'Számított dózisteljesítmény';

  @override
  String get csvHeaderDoseRateDifference => 'Eltérés';

  @override
  String get csvYes => 'igen';

  @override
  String get csvNo => 'nem';

  @override
  String get importUnknownTypeWarning =>
      'Ismeretlen mérés-típus kihagyva egy ponton.';

  @override
  String get importMissingGpsWarning =>
      'Hiányzó GPS-koordináta miatt kihagyva egy pont.';

  @override
  String get manageSourcesLabel => 'Radioaktív forrás(ok) kezelése';

  @override
  String sourcesCountLabel(int count) {
    return '$count forrás';
  }

  @override
  String get radiationSourcesTitle => 'Források';

  @override
  String get newSourceButton => 'Forrás hozzáadása';

  @override
  String get newSourceTitle => 'Új forrás';

  @override
  String get editSourceTitle => 'Forrás szerkesztése';

  @override
  String get noSourcesRecordedYet =>
      'Ehhez a ponthoz még nincs forrás hozzárendelve.';

  @override
  String get sourcesTooltip => 'Források';

  @override
  String get pointSourcesTitle => 'Forrás(ok) a ponton';

  @override
  String get attachSourceButton => 'Forrás hozzárendelése';

  @override
  String get pickSourceTitle => 'Forrás kiválasztása';

  @override
  String get noSourcesToAttach =>
      'Nincs még felvehető forrás — vedd fel előbb a főoldali Források listában.';

  @override
  String get noSourcesYet =>
      'Még nincs felvéve forrás. Adj hozzá egyet a + gombbal.';

  @override
  String get enterDistanceDialogTitle => 'Távolság megadása';

  @override
  String get detachSourceConfirmTitle => 'Forrás leválasztása';

  @override
  String detachSourceConfirmMessage(String identifier) {
    return 'Leválasztod a \"$identifier\" forrást erről a pontról? A forrás a nyilvántartásban megmarad, csak ez a hozzárendelés törlődik.';
  }

  @override
  String get detachButton => 'Leválasztás';

  @override
  String get totalCalculatedDoseRateLabel =>
      'Források összesített, számított dózisteljesítménye';

  @override
  String sourcesUnknownNuclideSkippedNote(int count) {
    return '$count forrás nuklidja ismeretlen — nem szerepel az összegben.';
  }

  @override
  String get sourceIdentifierLabel => 'Egyedi azonosító';

  @override
  String get nuclideLabel => 'Nuklid';

  @override
  String get customNuclideOption => 'Egyéb (kézi megadás)';

  @override
  String get customNuclideNameLabel => 'Nuklid neve';

  @override
  String get activityAtManufactureLabel => 'Aktivitás gyártáskor (MBq)';

  @override
  String get activityErrorPercentLabel => 'Aktivitás bizonytalansága (±%)';

  @override
  String get manufactureDateLabel => 'Gyártás dátuma';

  @override
  String get serviceLifeExpiryDateLabel => 'Szolgálati idő lejárata';

  @override
  String get nextInspectionDateLabel => 'Következő ellenőrzés dátuma';

  @override
  String get sourceDistanceLabel => 'Távolság a mérési ponttól (m)';

  @override
  String get asOfDateLabel => 'Aktivitás dátuma (számításhoz)';

  @override
  String get currentActivityResultLabel => 'Aktuális aktivitás';

  @override
  String get calculatedDoseRateResultLabel => 'Számított dózisteljesítmény';

  @override
  String get measuredDoseRateResultLabel => 'Mért dózisteljesítmény (a ponton)';

  @override
  String get doseRateDifferenceResultLabel => 'Eltérés (mért − számított)';

  @override
  String get unknownNuclideDecayWarning =>
      'Ismeretlen nuklid: nincs tárolt felezési idő és gamma-állandó, ezért az aktuális aktivitás és a számított dózisteljesítmény nem határozható meg. A forrás adatai elmenthetők, de az összehasonlítás kimarad.';

  @override
  String get noMeasuredValueForComparisonNote =>
      'A ponthoz nincs rögzített mért érték — az összehasonlítás nem végezhető el.';

  @override
  String unrecognizedUnitForComparisonNote(String unit) {
    return 'A mérési egység ($unit) nem alakítható át automatikusan — az összehasonlítás nem végezhető el.';
  }

  @override
  String get sourceExpiredWarning => 'A forrás szolgálati ideje lejárt.';

  @override
  String get deleteSourceConfirmTitle => 'Forrás törlése';

  @override
  String deleteSourceConfirmMessage(String identifier) {
    return 'Biztosan törlöd a \"$identifier\" azonosítójú forrást a nyilvántartásból? Minden ponthoz rendelt hozzárendelése is törlődik vele. A művelet nem vonható vissza.';
  }

  @override
  String get sourceCalculationDisclaimer =>
      'A számított értékek tájékoztató jellegűek, referencia gamma-állandók és felezési idők alapján. Hatósági jegyzőkönyvhöz ellenőrizd hiteles forrásból.';

  @override
  String get estimatedActivityFromMeasurementLabel =>
      'Becsült aktivitás (a mért értékből)';

  @override
  String get personsTooltip => 'Személyek';

  @override
  String get personsTitle => 'Személyek';

  @override
  String get newPersonButton => 'Személy hozzáadása';

  @override
  String get newPersonTitle => 'Új személy';

  @override
  String get editPersonTitle => 'Személy szerkesztése';

  @override
  String get noPersonsYet =>
      'Még nincs felvéve személy. Adj hozzá egyet a + gombbal.';

  @override
  String get personNameLabel => 'Név';

  @override
  String get medicalExamExpiryDateLabel => 'Orvosi vizsgálat érvényessége';

  @override
  String get trainingExpiryDateLabel => 'Oktatás érvényessége';

  @override
  String get deletePersonConfirmTitle => 'Személy törlése';

  @override
  String deletePersonConfirmMessage(String name) {
    return 'Biztosan törlöd \"$name\" nevű személyt a nyilvántartásból? Minden felméréshez rendelt hozzárendelése is törlődik vele. A művelet nem vonható vissza.';
  }

  @override
  String get sessionPersonsTitle => 'Felmérésen résztvevő személyek';

  @override
  String get noPersonsAttachedYet =>
      'Ehhez a felméréshez még nincs személy hozzárendelve.';

  @override
  String get attachPersonButton => 'Személy hozzárendelése';

  @override
  String get pickPersonTitle => 'Személy kiválasztása';

  @override
  String get noPersonsToAttach =>
      'Nincs még felvehető személy — vedd fel előbb a főoldali Személyek listában.';

  @override
  String get detachPersonConfirmTitle => 'Személy leválasztása';

  @override
  String detachPersonConfirmMessage(String name) {
    return 'Leválasztod \"$name\" nevű személyt erről a felmérésről? A személy a nyilvántartásban megmarad, csak ez a hozzárendelés törlődik.';
  }

  @override
  String get expiryNotificationsSectionTitle => 'Lejárati értesítések';

  @override
  String get expiryNotificationsSwitchTitle => 'Értesítés a lejáratokról';

  @override
  String get expiryNotificationsSwitchSubtitle =>
      'A források (szolgálati idő, ellenőrzés) és a személyek (orvosi vizsgálat, oktatás) jövőbeli lejárati dátumairól, reggel 8 órakor.';

  @override
  String get expiryLeadTimeLabel => 'Mennyivel előbb jöjjön az értesítés';

  @override
  String get expiryLeadSameDay => 'Aznap';

  @override
  String get expiryLeadOneDay => '1 nappal előtte';

  @override
  String get expiryLeadTwoDays => '2 nappal előtte';

  @override
  String get expiryLeadOneWeek => '1 héttel előtte';

  @override
  String get expiryLeadTwoWeeks => '2 héttel előtte';

  @override
  String expiryLeadMonths(int count) {
    return '$count hónappal előtte';
  }

  @override
  String get expiryNotificationsPermissionDenied =>
      'Az értesítések le vannak tiltva a telefon beállításaiban, engedélyezd ott a RadRecon értesítéseit.';

  @override
  String get expiryNotificationTitleToday => 'Ma lejár';

  @override
  String get expiryNotificationTitleUpcoming => 'Hamarosan lejár';

  @override
  String get expiryNotificationChannelName => 'Lejárati értesítések';

  @override
  String get expiryNotificationChannelDescription =>
      'Források és személyek közelgő lejárati dátumai';

  @override
  String get importRegistryCsv => 'CSV importálása';

  @override
  String get exportRegistryCsv => 'CSV exportálása';

  @override
  String get registryCsvExportSubject => 'RadRecon nyilvántartás (CSV)';

  @override
  String get duplicatePolicyTitle => 'Ha már létezik ilyen rekord';

  @override
  String get duplicateReplace => 'Meglévő rekord cseréje';

  @override
  String get duplicateSkip => 'Az egyező rekord kihagyása';

  @override
  String get duplicateKeep => 'Importálás duplikátumként';

  @override
  String registryImportSummary(int imported, int replaced, int skipped) {
    return 'Importálva: $imported, cserélve: $replaced, kihagyva: $skipped';
  }

  @override
  String get modbusTestConnectionButton => 'Kapcsolat tesztelése';

  @override
  String get modbusTestingLabel => 'Tesztelés...';

  @override
  String get modbusTestSuccessTitle => 'Kapcsolat sikeres';

  @override
  String get modbusTestFailureTitle => 'Kapcsolat meghiúsult';

  @override
  String modbusTestValue(String value) {
    return 'Érték: $value';
  }

  @override
  String modbusTestPosition(String lat, String lon) {
    return 'Szél: $lat, Hossz: $lon';
  }

  @override
  String missingFieldMessage(String field) {
    return 'Kérjük töltse ki: $field';
  }

  @override
  String get errorTitle => 'Hiba';

  @override
  String modbusReadErrorWithCode(String code) {
    return 'Modbus hiba a kiolvasás során: $code';
  }

  @override
  String get instrumentDidNotSendValidValue =>
      'A műszer nem küldött érvényes értéket.';

  @override
  String get gpsPositionReadFailed =>
      'A GPS pozíció kiolvasása a műszerből sikertelen.';

  @override
  String get instrumentIPAddressNotSet => 'Nincs megadva a műszer IP-címe.';

  @override
  String get modbusUnitIdNotSet => 'Nincs megadva a Modbus Unit ID.';

  @override
  String get registerAddressNotSet => 'Nincs megadva a regiszter cím.';

  @override
  String get failedToConnectToInstrument =>
      'Nem sikerült kapcsolódni a műszerhez.';

  @override
  String connectionErrorWithDetails(String error) {
    return 'Kapcsolódási hiba: $error';
  }

  @override
  String get modbusAccessIncomplete =>
      'A műszerhez nincs teljesen kitöltve a Modbus elérhetőség (IP, Unit ID, regiszter cím).';

  @override
  String get noDisplayableContentForScreenshot =>
      'Nincs megjeleníthető tartalom a képernyőképhez.';

  @override
  String get failedToConvertScreenshotToPng =>
      'Nem sikerült PNG-vé alakítani a képernyőképet.';

  @override
  String get doseSourceOnline => 'Online (detektorból)';

  @override
  String get doseSourceManual => 'Manuális';

  @override
  String get doseSourcePassive => 'Passzív dozimetria';

  @override
  String annualDoseLabel(int year) {
    return '$year. évi dózis';
  }

  @override
  String get doseYearLabel => 'Év';

  @override
  String doseBreakdownLabel(String online, String manual, String passive) {
    return 'online $online · manuális $manual · passzív $passive';
  }

  @override
  String personDosesTitle(String name) {
    return 'Dózisok – $name';
  }

  @override
  String get personDosesTooltip => 'Dózisok kezelése';

  @override
  String get noDosesYet => 'Ebben az évben még nincs dózis-bejegyzés.';

  @override
  String get addPassiveDoseButton => 'Passzív dozimetria rögzítése';

  @override
  String get newPassiveDoseTitle => 'Új passzív dozimetria';

  @override
  String get editDoseTitle => 'Dózis szerkesztése';

  @override
  String get doseValueLabel => 'Dózis';

  @override
  String get dosePeriodStartLabel => 'Kiértékelési időszak kezdete';

  @override
  String get dosePeriodEndLabel => 'Kiértékelési időszak vége';

  @override
  String get dosePeriodEndBeforeStartError => 'A vég nem lehet a kezdet előtt.';

  @override
  String get doseTotalLabel => 'Összesen';

  @override
  String get doseDeleteConfirmTitle => 'Dózis-bejegyzés törlése';

  @override
  String get doseDeleteConfirmMessage =>
      'Biztosan törlöd ezt a dózis-bejegyzést? A művelet nem vonható vissza.';

  @override
  String sessionDoseDialogTitle(String name) {
    return '$name dózisa';
  }

  @override
  String get onlineDoseLabel => 'Online dózis';

  @override
  String get manualDoseLabel => 'Manuális dózis';

  @override
  String get closeSurveyDosesTitle => 'Dózisok ellenőrzése';

  @override
  String get closeSurveyDosesHint =>
      'Lezárás előtt ellenőrizheted vagy korrigálhatod a résztvevők dózisát.';

  @override
  String autoLogDoseSaved(int count, String dose) {
    return 'Dózis rögzítve $count személynek: $dose';
  }

  @override
  String autoLogDoseNoPersons(String dose) {
    return 'A mért dózis ($dose) nem lett elmentve, mert a felméréshez nincs személy rendelve.';
  }

  @override
  String autoLogDoseLabel(String dose) {
    return 'Integrált dózis: $dose';
  }

  @override
  String autoLogDoseGaps(int count) {
    return '$count hosszabb adatkiesés a mérésben';
  }

  @override
  String get autoLogDoseOnlyDoseRate =>
      'A dózis csak dózisteljesítmény típusú mérésből számolható és menthető.';

  @override
  String get importPersonDosesCsv => 'Dózisok importálása (CSV)';

  @override
  String get exportPersonDosesCsv => 'Dózisok exportálása (CSV)';

  @override
  String get dataManagementSectionTitle => 'Adatkezelés';

  @override
  String get saveDatabaseButton => 'Adatbázis mentése fájlba';

  @override
  String get loadDatabaseButton => 'Adatbázis betöltése fájlból';

  @override
  String get clearDatabaseButton => 'Adatbázis törlése';

  @override
  String get companySwitchButton => 'Cégváltás';

  @override
  String get dataManagementHint =>
      'A mentésfájl tartalmazza az összes adatot a fotókkal együtt, így új telefonra költözéshez vagy több cég adatainak külön kezeléséhez is használható.';

  @override
  String get saveDatabaseSubject => 'RadRecon adatbázis mentés';

  @override
  String databaseSavedMessage(String path) {
    return 'Adatbázis elmentve: $path';
  }

  @override
  String get loadDatabaseConfirmTitle => 'Adatbázis betöltése';

  @override
  String get loadDatabaseConfirmBody =>
      'A betöltés felülírja az eszközön lévő összes jelenlegi adatot. Ha szükség van rájuk, előbb mentsd el őket. Folytatod?';

  @override
  String get loadButton => 'Betöltés';

  @override
  String databaseLoadedMessage(String name) {
    return 'Betöltve: $name';
  }

  @override
  String get clearDatabaseConfirmTitle => 'Adatbázis törlése';

  @override
  String get clearDatabaseConfirmBody =>
      'Az összes felmérés, mérési pont, műszer, forrás, személy és fotó véglegesen törlődik az eszközről. Ez nem vonható vissza — előbb készíts mentést!';

  @override
  String get databaseClearedMessage => 'Az adatbázis törölve.';

  @override
  String get companySwitchTitle => 'Cégváltás';

  @override
  String get activeCompanyLabel => 'Aktív cég';

  @override
  String get companiesFolderLabel => 'Cégek mappája';

  @override
  String get chooseFolderButton => 'Mappa kiválasztása';

  @override
  String get resetFolderButton => 'Vissza az alapértelmezett mappához';

  @override
  String get noCompaniesYet =>
      'Ebben a mappában még nincs mentett cég. Az aktív cég az első váltáskor automatikusan elmentődik, vagy hozz létre újat / adj hozzá mentésfájlt a felső gombokkal.';

  @override
  String companyBackupInfo(String date) {
    return 'Mentve: $date';
  }

  @override
  String get newCompanyButton => 'Új cég';

  @override
  String get newCompanyDialogTitle => 'Új cég létrehozása';

  @override
  String get companyNameLabel => 'Cég neve';

  @override
  String get companyNameExistsMessage => 'Ilyen nevű cég már létezik.';

  @override
  String get createButton => 'Létrehozás';

  @override
  String get addCompanyFromFileButton => 'Cég hozzáadása mentésfájlból';

  @override
  String get companySwitchConfirmTitle => 'Cégváltás';

  @override
  String companySwitchConfirmBody(String company, String active) {
    return 'Átváltasz erre: $company? A jelenlegi adatok automatikusan elmentődnek a(z) $active cég alatt.';
  }

  @override
  String get companySwitchAction => 'Váltás';

  @override
  String companySwitchedMessage(String name) {
    return 'Aktív cég: $name';
  }

  @override
  String get deleteCompanyBackupTitle => 'Mentés törlése';

  @override
  String deleteCompanyBackupBody(String name) {
    return 'Törlöd a(z) $name cég mentését a mappából? Az éppen betöltött adatot ez nem érinti.';
  }

  @override
  String get importPersonCsv => 'Személyek importálása (CSV)';

  @override
  String get exportPersonCsv => 'Személyek exportálása (CSV)';

  @override
  String get privateFolderHint =>
      'Az app jelenleg a saját, más appból nem elérhető mappáját használja. Válassz egy mappát (pl. Letöltések vagy Google Drive), hogy a mentéseket a fájlkezelőből is elérd.';

  @override
  String get contributorsTitle => 'Közreműködők';

  @override
  String get contributorsThanks =>
      'Köszönet mindenkinek, aki segít a RadRecon tesztelésében, fejlesztésében, fordításában és szakmai átnézésében. A RadRecon nonprofit civil kezdeményezés, önkéntesek munkájából épül.';

  @override
  String get contributorsOrganizationsTitle => 'Szervezetek és cégek';

  @override
  String get contributorsPeopleTitle => 'Személyek';

  @override
  String get contributorsEmpty => 'A lista még üres. Légy te az első!';

  @override
  String get contributorsLoadError => 'A lista nem tölthető be.';

  @override
  String get contributorsJoinHint =>
      'Szeretnél felkerülni a listára? Jelentkezz önkéntesnek, és írd meg, hogyan szeretnél megjelenni:';

  @override
  String get contributorsCopyLink => 'Link másolása';

  @override
  String get contributorsLinkCopied => 'Link másolva.';

  @override
  String get contributorRoleTesting => 'Tesztelés';

  @override
  String get contributorRoleDevelopment => 'Fejlesztés';

  @override
  String get contributorRoleReview => 'Szakmai átnézés';

  @override
  String get contributorRoleTranslation => 'Fordítás';

  @override
  String get contributorRoleOther => 'Egyéb';

  @override
  String get regulatoryProfileLabel => 'Szabályozási profil';

  @override
  String get regulatoryProfileInternational => 'Nemzetközi (IAEA)';

  @override
  String get regulatoryProfileHungary => 'Magyarország (OAH)';

  @override
  String get classificationTitle => 'Besorolás (D, R, mentesség)';

  @override
  String get classificationDisclaimer =>
      'Tájékoztató számítás a nuklidtáblák és az aktuális (bomlással korrigált) aktivitás alapján. A hatósági besorolás a hatályos jogszabály és a hatóság döntése szerint érvényes. Az MSZ 62-7 szerinti laborosztály az aktivitásból számolt tájékoztató érték.';

  @override
  String get classificationUnsealedWork =>
      'Nyitott sugárforrással végzett rendszeres munka';

  @override
  String get classificationOutsideWorkplace =>
      'Alkalmazás sugárveszélyes munkahelyen kívül';

  @override
  String get classificationTotal => 'Összesített (kijelölt források)';

  @override
  String get classificationPhysCat => 'Fizikai védelmi kategória';

  @override
  String get classificationProtCat => 'Sugárvédelmi kategória';

  @override
  String get classificationUnknownCount =>
      'R nélküli források (ismeretlen nuklid)';

  @override
  String get classificationActivity => 'Aktivitás';

  @override
  String get classificationNotDecayCorrected => 'bomlás nélkül';

  @override
  String get classificationDInfinite => 'D = ∞ (nem járul hozzá az R-hez)';

  @override
  String get classificationDUnknown =>
      'Ehhez a nuklidhoz nincs D érték, R nem számolható';

  @override
  String get classificationExemptUnknown =>
      'Nincs mentességi érték ehhez a nuklidhoz';

  @override
  String get classificationExemptActivity => 'Mentességi aktivitás';

  @override
  String get classificationSpecificConc => 'Specifikus mentességi koncentráció';

  @override
  String get classificationGeneralConc => 'általános';

  @override
  String get classificationBelowExempt =>
      'Az aktivitás a mentességi aktivitás alatt van';

  @override
  String get classificationAboveExempt =>
      'Az aktivitás a mentességi aktivitás felett van';

  @override
  String get classificationProtLevel => 'Fizikai védelmi szint';

  @override
  String get classificationAdrConsignmentLimit => 'mentes küldemény határa';

  @override
  String get classificationAdrBelow =>
      'az aktivitás alatta van (nem 7. osztály)';

  @override
  String get classificationAdrAbove =>
      'az aktivitás felette van (a koncentráció is számít)';

  @override
  String get classificationLabIndustrial => 'Ipari labor';

  @override
  String get classificationLabMedical => 'Orvosi labor';

  @override
  String get classificationLabAboveIII => '> III.';

  @override
  String get classificationLabOps => 'Végezhető művelettípusok';

  @override
  String get classificationLabUnknown =>
      'MSZ 62-7: nincs AM érték ehhez a nuklidhoz';

  @override
  String get autoLogChartTitle => 'Mért érték az idő függvényében';

  @override
  String get gpsAverageButton => 'Átlagolt GPS';

  @override
  String get gpsAverageTitle => 'Pozíció átlagolása';

  @override
  String get gpsAverageHint =>
      'Állj meg egy helyen, és ne mozdulj a mérés alatt. Minél hosszabb az átlagolás, annál megbízhatóbb az eredmény; nyílt ég alatt a legjobb. A telefon a pontosság szerint súlyozza a mintákat, és elhagyja a kiugró pozíciókat.';

  @override
  String get gpsAverageStart => 'Indítás';

  @override
  String get gpsAverageUse => 'Használ';

  @override
  String get gpsAverageSamples => 'Minták';

  @override
  String get gpsAverageCurrent => 'Aktuális pontosság';

  @override
  String get gpsAverageResult => 'Becsült pontosság az átlagból';

  @override
  String get modbusAverageButton => 'Átlagoló mérés';

  @override
  String get modbusAverageRunning => 'Átlagolás';

  @override
  String get modbusAverageDone => 'Kész';

  @override
  String get modbusAverageTooFew =>
      'A bizonytalanság számításához legalább 2 érvényes minta kell, csak az érték került be.';

  @override
  String get modbusNoChannelForType =>
      'Ehhez a mérési típushoz nincs Modbus-regiszter beállítva ezen a műszeren.';

  @override
  String get modbusChannelsTitle => 'Mért mennyiségek és regiszterek';

  @override
  String get modbusChannelsHelper =>
      'Mérési típusonként egy regiszter és egység adható meg. A kézi lekérdezés, az átlagolás és az automatikus naplózás a kiválasztott típus regiszterét olvassa.';

  @override
  String get modbusAddChannelButton => 'Regiszter hozzáadása';

  @override
  String get modbusDuplicateChannelType =>
      'Ehhez a mennyiséghez már van regiszter. Típusonként csak egy adható meg.';

  @override
  String get modbusChannelsRequired =>
      'Adjon meg legalább egy Modbus-regisztert.';

  @override
  String get measurementErrorLabel => 'Bizonytalanság (±)';

  @override
  String get measurementErrorHelper =>
      'Átlagolt mérésnél az átlag standard bizonytalansága (1σ), kézzel feltöltött értéknél kézzel is megadható. A jegyzőkönyvre kerül.';

  @override
  String get measurementAveragedLabel => 'Átlagolt mérés';

  @override
  String get csvHeaderValueError => 'Bizonytalanság (±)';

  @override
  String get csvHeaderAveraging => 'Átlagolás (minta; mp)';

  @override
  String get helpManualTitle => 'Súgó (használati útmutató)';

  @override
  String get helpManualOpenError => 'Az útmutató nem nyitható meg.';

  @override
  String get appVersionLabel => 'Verzió';

  @override
  String get appUpdateTitle => 'Új verzió érhető el';

  @override
  String appUpdateAvailableMessage(String version) {
    return 'A $version verzió elérhető. Frissítsd az alkalmazást a legújabb javításokért és funkciókért.';
  }

  @override
  String appUpdateRequiredMessage(String version) {
    return 'Az alkalmazás ezen verziója már nem támogatott. Frissítsd a $version verzióra a folytatáshoz.';
  }

  @override
  String get appUpdateLater => 'Később';

  @override
  String get appUpdateNow => 'Frissítés';

  @override
  String get rrRoleSurveyor => 'Felmérő';

  @override
  String get rrRoleVictim => 'Érintett / áldozat';

  @override
  String get rrTriageNone => 'Nincs besorolva';

  @override
  String get rrTriageRed => 'Piros – azonnali ellátás';

  @override
  String get rrTriageYellow => 'Sárga – halasztható ellátás';

  @override
  String get rrTriageGreen => 'Zöld – könnyű sérülés';

  @override
  String get rrTriageBlack => 'Fekete – elhunyt / nincs ellátás';

  @override
  String get rrConditionInjury => 'Sérülés';

  @override
  String get rrConditionIllness => 'Betegség';

  @override
  String get rrAffectedPrefix => 'Érintett';

  @override
  String get rrEditStatusTooltip => 'Szerep, triázs, sérülések';

  @override
  String get rrRoleLabel => 'Szerep';

  @override
  String get rrTriageCategoryLabel => 'Triázs-besorolás';

  @override
  String get rrInjuriesAndIllnesses => 'Sérülések és betegségek';

  @override
  String get rrDescriptionHint => 'Leírás';

  @override
  String get rrAddItem => 'Tétel hozzáadása';

  @override
  String get rrDeleteTooltip => 'Törlés';

  @override
  String get rrMeteoSection => 'Meteorológia (opcionális)';

  @override
  String get rrMetTemp => 'Levegő-hőmérséklet (°C)';

  @override
  String get rrMetHumidity => 'Relatív páratartalom (%)';

  @override
  String get rrMetPressure => 'Légnyomás (hPa)';

  @override
  String get rrMetWind => 'Szélsebesség (m/s)';

  @override
  String get rrMetWindDir => 'Szélirány (°)';

  @override
  String get rrMetGust => 'Széllökés (m/s)';

  @override
  String get rrMetPrecipIntensity => 'Csapadékintenzitás (mm/h)';

  @override
  String get rrMetSolar => 'Napsugárzás (W/m²)';

  @override
  String get rrMetCloud => 'Felhőzet (okta, 0–8)';

  @override
  String get rrMetVisibility => 'Látástávolság (m)';

  @override
  String get rrMetSoil => 'Talajnedvesség (%)';

  @override
  String get rrMetAerosol => 'Aeroszolkoncentráció (µg/m³)';

  @override
  String get rrPrecipState => 'Csapadékállapot';

  @override
  String get rrPrecipNone => 'Nincs csapadék';

  @override
  String get rrPrecipDrizzle => 'Szitálás';

  @override
  String get rrPrecipRain => 'Eső';

  @override
  String get rrPrecipSnow => 'Hó';

  @override
  String get rrPrecipSleet => 'Ónos eső';

  @override
  String get rrPrecipHail => 'Jégeső';

  @override
  String get rrMetOther => 'Egyéb megfigyelés';

  @override
  String get rrGasSection => 'Gázmérés';

  @override
  String get rrAddGas => 'Gáz hozzáadása';

  @override
  String get rrGasSpecies => 'Vegyület';

  @override
  String get rrGasOther => 'Egyéb';

  @override
  String get rrGasOtherName => 'Vegyület neve';

  @override
  String get rrFormulaLabel => 'Képlet';

  @override
  String get rrGasConcentration => 'Koncentráció';

  @override
  String get rrGasUnit => 'Egység';

  @override
  String get rrInvalidValue => 'Hibás érték';

  @override
  String get rrGasAmmonia => 'Ammónia';

  @override
  String get rrGasBenzene => 'Benzol';

  @override
  String get rrGasPhosphine => 'Foszfin';

  @override
  String get rrGasPhosgene => 'Foszgén';

  @override
  String get rrGasHydrogen => 'Hidrogén';

  @override
  String get rrGasHydrogenCyanide => 'Hidrogén-cianid';

  @override
  String get rrGasVoc => 'Illékony szerves vegyületek';

  @override
  String get rrGasSulfurDioxide => 'Kén-dioxid';

  @override
  String get rrGasSulfurHexafluoride => 'Kén-hexafluorid';

  @override
  String get rrGasHydrogenSulfide => 'Kén-hidrogén';

  @override
  String get rrGasChlorine => 'Klór';

  @override
  String get rrGasMethane => 'Metán';

  @override
  String get rrGasMethanol => 'Metanol';

  @override
  String get rrGasMethylSalicylate => 'Metil-szalicilát';

  @override
  String get rrGasNitricOxide => 'Nitrogén-monoxid';

  @override
  String get rrGasNitrogenDioxide => 'Nitrogén-dioxid';

  @override
  String get rrGasNitrogenOxides => 'Nitrogén-oxidok';

  @override
  String get rrGasOxygen => 'Oxigén';

  @override
  String get rrGasOzone => 'Ózon';

  @override
  String get rrGasPropane => 'Propán';

  @override
  String get rrGasCarbonDioxide => 'Szén-dioxid';

  @override
  String get rrGasCarbonMonoxide => 'Szén-monoxid';

  @override
  String get rrGasToluene => 'Toluol';

  @override
  String get rrGasTributylPhosphate => 'Tributil-foszfát';

  @override
  String get measurementTypeMeteorology => 'Meteorológia';

  @override
  String get measurementTypeGasMeasurement => 'Gázmérés';

  @override
  String get mapAreaButtonTooltip => 'Terület jelölése';

  @override
  String get mapAreaListTooltip => 'Jelölt területek';

  @override
  String get mapAreaNewTitle => 'Új terület';

  @override
  String get mapAreaNameLabel => 'Név (pl. Felmért terület)';

  @override
  String get mapAreaNameRequired => 'Adja meg a terület nevét.';

  @override
  String get mapAreaShapeLabel => 'Alakzat';

  @override
  String get mapAreaPolygon => 'Poligon';

  @override
  String get mapAreaCircle => 'Kör';

  @override
  String get mapAreaColorLabel => 'Szín';

  @override
  String get mapAreaStartDrawing => 'Rajzolás';

  @override
  String get mapAreaHintPolygon =>
      'Koppintással jelölje a sarokpontokat, majd nyomja meg a Kész gombot.';

  @override
  String get mapAreaHintCircle =>
      'Koppintással jelölje a középpontot, majd egy pontot a sugár megadásához.';

  @override
  String get mapAreaMinPointsError => 'Legalább 3 sarokpont kell.';

  @override
  String get mapAreaCircleIncomplete =>
      'Jelölje meg a középpontot és a sugarat is.';

  @override
  String get mapAreaUndo => 'Visszavonás';

  @override
  String get mapAreaDone => 'Kész';

  @override
  String get mapAreaNoAreas => 'Nincs jelölt terület.';

  @override
  String get mapAreaDeleteConfirm => 'Törli a kijelölt területet?';

  @override
  String get mapAreaDeleteTooltip => 'Terület törlése';

  @override
  String get unitConverterTitle => 'Mértékegység-váltó';

  @override
  String get unitConverterCategoryLabel => 'Mennyiség';

  @override
  String get unitConverterValueLabel => 'Érték';

  @override
  String get unitConverterFromLabel => 'Kiindulási egység';

  @override
  String get unitConverterMolarMassLabel => 'Moláris tömeg (g/mol)';

  @override
  String get unitConverterMolarMassHint =>
      'Tömeg- és térfogat-koncentráció között a gáz moláris tömege kell, pl. CO: 28,01. Számítás 25 °C-on, 1 atm nyomáson.';

  @override
  String get unitConverterNeedsMolarMass =>
      'Adja meg a moláris tömeget a tömeg- és térfogat-egységek közötti számításhoz.';

  @override
  String get unitConverterEnterValue => 'Adjon meg egy értéket.';

  @override
  String get unitConverterTapHint =>
      'Koppintson egy sorra: az érték átíródik arra az egységre, és az lesz a kiindulási egység.';

  @override
  String get unitConverterGasNote =>
      'A gázkoncentráció %LEL egysége nem váltható át, mert a gáz határértékétől függ.';

  @override
  String get unitCatDose => 'Dózis';

  @override
  String get unitCatDoseRate => 'Dózisteljesítmény';

  @override
  String get unitCatActivity => 'Aktivitás';

  @override
  String get unitCatActivityConcentration => 'Aktivitáskoncentráció';

  @override
  String get unitCatSurfaceContamination => 'Felületi szennyezettség';

  @override
  String get unitCatCountRate => 'Beütésszám';

  @override
  String get unitCatLength => 'Hosszúság';

  @override
  String get unitCatArea => 'Terület';

  @override
  String get unitCatVolume => 'Térfogat';

  @override
  String get unitCatMass => 'Tömeg';

  @override
  String get unitCatTemperature => 'Hőmérséklet';

  @override
  String get unitCatPressure => 'Nyomás';

  @override
  String get unitCatSpeed => 'Sebesség';

  @override
  String get unitCatTime => 'Idő';

  @override
  String get unitCatIrradiance => 'Sugárzási teljesítmény';

  @override
  String get unitCatRainRate => 'Csapadék-intenzitás';

  @override
  String get unitCatMassConcentration => 'Tömegkoncentráció (aeroszol)';

  @override
  String get unitCatGasConcentration => 'Gázkoncentráció';

  @override
  String get unitConverterGasPick =>
      'Gáz kiválasztása (kitölti a moláris tömeget)';

  @override
  String get decayCalcTitle => 'Bomlás-számító';

  @override
  String get decayCalcIsotope => 'Izotóp';

  @override
  String get decayCalcCustom => 'Egyéb (kézi felezési idő)';

  @override
  String get decayCalcHalfLife => 'Felezési idő';

  @override
  String get decayCalcInitialActivity => 'Kezdeti aktivitás';

  @override
  String get decayCalcElapsed => 'Eltelt idő';

  @override
  String get decayCalcTargetActivity => 'Célaktivitás';

  @override
  String get decayCalcModeForward => 'Aktivitás t idő után';

  @override
  String get decayCalcModeBackward => 'Idő a célaktivitásig';

  @override
  String get decayCalcDistance => 'Távolság (m, opcionális)';

  @override
  String get decayCalcResultActivity => 'Aktivitás';

  @override
  String get decayCalcResultRemaining => 'Megmaradt hányad';

  @override
  String get decayCalcResultHalfLives => 'Felezési idők száma';

  @override
  String get decayCalcResultDoseRate => 'Dózisteljesítmény a távolságban';

  @override
  String get decayCalcResultTime => 'Szükséges idő';

  @override
  String get decayCalcErrorTarget =>
      'A célaktivitásnak pozitívnak és kisebbnek kell lennie a kezdeti aktivitásnál.';

  @override
  String get decayCalcNeedsInput => 'Adja meg a számokat.';

  @override
  String get decayCalcNoHalfLife => 'Adja meg a felezési időt.';

  @override
  String get decayCalcNote =>
      'Tiszta exponenciális bomlás; a leánynuklidokat és a többi sugárzást nem veszi figyelembe.';

  @override
  String get doseLimitTitle => 'Éves dózis-keret';

  @override
  String get doseLimitCategoryOccupational => 'Foglalkozásszerű';

  @override
  String get doseLimitCategoryPublic => 'Lakosság';

  @override
  String get doseLimitSourceOah => 'OAH 2/2022 (IV. 29.) rendelet';

  @override
  String get doseLimitSourceIaea => 'IAEA GSR Part 3';

  @override
  String get doseLimitUsedLabel => 'kihasználtság';

  @override
  String get doseLimitStatusOk => 'keret rendben';

  @override
  String get doseLimitStatusWarning => 'figyelmeztetési szint elérve';

  @override
  String get doseLimitStatusExceeded => 'keret túllépve';

  @override
  String get doseLimitNote =>
      'Egyéves összeg vizsgálata; az IAEA 5 éves átlagolása nincs figyelembe véve.';

  @override
  String get displayUnitsHint =>
      'A megjelenítés és a jegyzőkönyv ezt használja. Az adatexport (CSV, ZIP) és a mentés mindig az eredeti, tárolt egységben marad.';

  @override
  String get displayDoseUnitLabel => 'Személyes dózis egysége';

  @override
  String get displayDoseAutoOption => 'Automatikus (µSv, 1 mSv felett mSv)';

  @override
  String get displaySurfaceUnitLabel => 'Felületi szennyezettség egysége';

  @override
  String get displayTemperatureUnitLabel => 'Hőmérséklet egysége';

  @override
  String get displayPressureUnitLabel => 'Nyomás egysége';

  @override
  String get displayWindUnitLabel => 'Szélsebesség egysége';

  @override
  String get protoTitle => 'Terepi sugárzásmérési jegyzőkönyv';

  @override
  String get protoCompany => 'Cég';

  @override
  String get protoSurveyName => 'Felmérés megnevezése';

  @override
  String get protoLocation => 'Helyszín';

  @override
  String get protoStarted => 'Felmérés kezdete';

  @override
  String get protoClosed => 'Felmérés lezárása';

  @override
  String get protoNotes => 'Megjegyzés';

  @override
  String get protoOngoing => 'folyamatban';

  @override
  String get protoDate => 'Dátum';

  @override
  String get protoSignature => 'Aláírás';

  @override
  String get protoSurveyedBy => 'Felmérést végezte';

  @override
  String get protoColon => ': ';

  @override
  String get protoDecimalSep => ',';

  @override
  String get protoDateTimeFormat => 'yyyy.MM.dd HH:mm';

  @override
  String get protoDateFormat => 'yyyy.MM.dd';

  @override
  String get protoPointsHeading => 'Mérési pontok';

  @override
  String get protoSourceHeading => 'Sugárforrás-elemzés';

  @override
  String get protoNoSourcePoints =>
      'Nincs forrással vagy aktivitás-becsléssel rendelkező mérési pont.';

  @override
  String get protoSourceNote =>
      'Csak a forrással vagy aktivitás-becsléssel rendelkező mérési pontok szerepelnek. A számított értékek tájékoztató jellegűek.';

  @override
  String get protoDosimeterHeading => 'Doziméterek';

  @override
  String get protoVictimsHeading => 'Érintettek (áldozatok)';

  @override
  String get protoAreasHeading => 'Jelölt területek';

  @override
  String get protoMeteoHeading => 'Meteorológia';

  @override
  String get protoGasHeading => 'Gázmérés';

  @override
  String get protoPhotosHeading => 'Fényképek';

  @override
  String get protoScreenshotsHeading => 'Képernyőképek';

  @override
  String get protoPhotoUnreadable => '(a fénykép nem olvasható)';

  @override
  String get protoNoDosimeter => 'Nincs felvett doziméter';

  @override
  String get protoYes => 'igen';

  @override
  String get protoNo => 'nem';

  @override
  String get protoColType => 'Típus';

  @override
  String get protoColValue => 'Érték';

  @override
  String get protoColUnit => 'Egység';

  @override
  String protoColDistance(String unit) {
    return 'Táv. forrástól ($unit)';
  }

  @override
  String get protoColInstrument => 'Műszer';

  @override
  String get protoColGps => 'GPS koordináta';

  @override
  String protoColGpsAccuracy(String unit) {
    return 'GPS pontosság ($unit)';
  }

  @override
  String get protoColTime => 'Időpont';

  @override
  String get protoColPhoto => 'Fénykép fájl';

  @override
  String get protoColEstActivity => 'Becsült aktivitás (mérésből)';

  @override
  String get protoColAttached => 'Hozzárendelt forrás(ok)';

  @override
  String get protoColCalcTotal => 'Számított dózisteljesítmény';

  @override
  String get protoColMeasured => 'Mért dózisteljesítmény';

  @override
  String get protoColDiff => 'Eltérés';

  @override
  String get protoColIdentifier => 'Azonosító';

  @override
  String get protoColWearer => 'Viselő';

  @override
  String get protoColReading => 'Állás (kezdő → záró)';

  @override
  String get protoColDose => 'Dózis';

  @override
  String get protoColCounted => 'Beszámít';

  @override
  String get protoColFormula => 'Képlet';

  @override
  String get protoColName => 'Név';

  @override
  String get protoColTriage => 'Triázs';

  @override
  String get protoColInjuries => 'Sérülések';

  @override
  String get protoColIllnesses => 'Betegségek';

  @override
  String get protoColAreaName => 'Terület megnevezése';

  @override
  String get protoColShape => 'Alakzat';

  @override
  String get protoColGeometry => 'Geometria';

  @override
  String get protoColAreaSize => 'Felület (m²)';

  @override
  String protoColTemp(String unit) {
    return 'Hőm. ($unit)';
  }

  @override
  String get protoColHumidity => 'Pára (%)';

  @override
  String protoColPressure(String unit) {
    return 'Nyomás ($unit)';
  }

  @override
  String protoColWind(String unit) {
    return 'Szél ($unit)';
  }

  @override
  String get protoColWindDir => 'Szélirány (°)';

  @override
  String protoColGust(String unit) {
    return 'Széllökés ($unit)';
  }

  @override
  String get protoColPrecip => 'Csapadék';

  @override
  String get protoColPrecipIntensity => 'Csapadék int. (mm/h)';

  @override
  String get protoColSolar => 'Napsugárzás (W/m²)';

  @override
  String get protoColCloud => 'Felhőzet (okta)';

  @override
  String get protoColVisibility => 'Látástáv. (m)';

  @override
  String get protoColSoil => 'Talajnedv. (%)';

  @override
  String get protoColAerosol => 'Aeroszol (µg/m³)';

  @override
  String get protoColOther => 'Egyéb';

  @override
  String get protoShapePolygon => 'Poligon';

  @override
  String get protoShapeCircle => 'Kör';

  @override
  String protoCornerPoints(String count) {
    return '$count sarokpont';
  }

  @override
  String protoCenterRadius(String lat, String lon, String radius) {
    return 'középpont: $lat, $lon; sugár: $radius m';
  }

  @override
  String protoPersonDose(String name, String total) {
    return '$name (dózis: $total)';
  }

  @override
  String protoPersonDoseBreakdown(String name, String total, String breakdown) {
    return '$name (dózis: $total – $breakdown)';
  }

  @override
  String protoDoseSession(String dose) {
    return 'felmérési $dose';
  }

  @override
  String protoDoseDosimeter(String dose) {
    return 'doziméter $dose';
  }

  @override
  String protoInstrumentWithSerial(String name, String serial) {
    return '$name (s/n: $serial)';
  }

  @override
  String protoCalibValidUntil(String date) {
    return 'érvényes: $date-ig';
  }

  @override
  String protoCalibCertificate(String number) {
    return 'bizonylat: $number';
  }

  @override
  String get protoCalibExpiredAtMeasure => ' – LEJÁRT a mérés időpontjában';

  @override
  String protoCalibFallback(String date) {
    return 'Kalibráció érvényes: $date-ig';
  }

  @override
  String get protoUnshielded => 'árnyékolás nélkül';

  @override
  String protoShieldedActivity(String activity) {
    return 'árnyékolt: $activity';
  }

  @override
  String protoInputData(String measured, String distance) {
    return 'Bemenő adatok: mért $measured, távolság $distance';
  }

  @override
  String get protoShieldingInline => 'árnyékolás';

  @override
  String protoTransmission(String value) {
    return 'áteresztés T = $value';
  }

  @override
  String protoNuclideIdPrefix(String text) {
    return 'Nuklid-azonosítás: $text';
  }

  @override
  String get protoShotMap => 'Térkép';

  @override
  String get protoShotList => 'Pontok listája';

  @override
  String protoPhotoCaption(
    String index,
    String type,
    String location,
    String time,
  ) {
    return '$index. pont · $type · $location · $time';
  }

  @override
  String get mapMeasureTooltip => 'Távolságmérés';

  @override
  String get mapMeasureHint =>
      'Koppints két pontra a vonalhoz. A vonal címkéjére koppintva kijelölheted, színezheted vagy törölheted.';

  @override
  String get mapMeasureClear => 'Összes törlése';

  @override
  String get mapMeasureDeleteSelected => 'Kijelölt törlése';

  @override
  String get measurementTypeActivity => 'Aktivitás';

  @override
  String get measurementTypeActivityConcentration => 'Aktivitáskoncentráció';

  @override
  String get measurementTypeSpectrum => 'Spektrum';

  @override
  String get spectrumKindLabel => 'Spektrum típusa';

  @override
  String get spectrumKindAlpha => 'Alfa';

  @override
  String get spectrumKindBeta => 'Béta';

  @override
  String get spectrumKindGamma => 'Gamma';

  @override
  String get spectrumFileButton => 'Spektrumfájl (N42) kiválasztása';

  @override
  String get spectrumFileChangeButton => 'Spektrumfájl cseréje';

  @override
  String get spectrumFileRequiredError =>
      'Válassz spektrumfájlt (N42), vagy fotózd le a spektrumot.';

  @override
  String get spectrumParseError =>
      'A fájl nem olvasható N42 spektrumként (tömörített vagy hibás formátum).';

  @override
  String get spectrumLogScaleLabel => 'Logaritmikus skála';

  @override
  String get spectrumChannelAxis => 'Csatorna';

  @override
  String get spectrumEnergyAxis => 'Energia';

  @override
  String spectrumSummaryText(
    String kind,
    String channels,
    String liveTime,
    String counts,
  ) {
    return '$kind · $channels csatorna · élő idő $liveTime · $counts beütés';
  }

  @override
  String get spectrumNoFileLabel => 'Nincs spektrumfájl';

  @override
  String get basisKindLabel => 'Minta alapja';

  @override
  String get basisMass => 'Tömeg';

  @override
  String get basisVolume => 'Térfogat';

  @override
  String get basisArea => 'Felület';

  @override
  String get basisAmountLabel => 'Minta mennyisége';

  @override
  String get concentrationCalcTitle =>
      'Koncentráció számítása összes aktivitásból';

  @override
  String get concentrationTotalActivityLabel => 'Összes aktivitás';

  @override
  String get concentrationCalcButton => 'Számítás a mezőbe';

  @override
  String get concentrationCalcError =>
      'Adj meg érvényes összes aktivitást és pozitív minta mennyiséget.';

  @override
  String protoSpectrumCaption(String idx, String kind, String location) {
    return 'Spektrum #$idx ($kind): $location';
  }

  @override
  String protoSpectrumFile(String name) {
    return 'Spektrumfájl: $name';
  }

  @override
  String get spectrumKindNeutron => 'Neutron';

  @override
  String get basisMassSettingLabel =>
      'Alapértelmezett tömegegység (koncentráció)';

  @override
  String get basisVolumeSettingLabel =>
      'Alapértelmezett térfogategység (koncentráció)';

  @override
  String get basisAreaSettingLabel =>
      'Alapértelmezett felületegység (koncentráció)';

  @override
  String get spectrumChooseTitle =>
      'Több spektrum van a fájlban – válassz egyet';

  @override
  String get csvHeaderBasis => 'Minta (mennyiség és egység)';

  @override
  String get csvHeaderSpectrum =>
      'Spektrum (típus; csatornák; élő idő; beütés)';

  @override
  String get measurementTypeCountRate => 'Beütésszám';

  @override
  String get radiationAlpha => 'Alfa';

  @override
  String get radiationBeta => 'Béta';

  @override
  String get radiationGamma => 'Gamma';

  @override
  String get radiationNeutron => 'Neutron';

  @override
  String get radiationKindLabel => 'Sugárzás típusa';

  @override
  String get doseQuantityLabel => 'Mennyiség';

  @override
  String get doseQuantityH10 =>
      'Környezeti dózisegyenérték-teljesítmény (H*(10))';

  @override
  String get doseQuantityHp => 'Személyi dózisegyenérték-teljesítmény (Hp(d))';

  @override
  String get doseQuantityHprime =>
      'Irányított dózisegyenérték-teljesítmény (H\'(d,Ω))';

  @override
  String get doseQuantityKerma => 'Levegőben közölt dózisteljesítmény (K)';

  @override
  String get doseDepthLabel => 'Mélység (d, mm)';

  @override
  String get csvHeaderRadiation => 'Sugárzás';

  @override
  String get csvHeaderQuantity => 'Mennyiség (dózis)';

  @override
  String get surveyPurposeLabel => 'Felmérés célja';

  @override
  String get surveyPurposeGeneral => 'Általános (nincs cél)';

  @override
  String get purposeWaste => 'Hulladék felmérés';

  @override
  String get purposeEnvironmental => 'Környezeti mérés';

  @override
  String get purposeAccident => 'Baleseti helyszínelés';

  @override
  String get purposeSampling => 'Minta begyűjtés';

  @override
  String get protocolFieldsTooltip => 'Jegyzőkönyv mezői';

  @override
  String get protocolFieldsTitle => 'Jegyzőkönyv mezői';

  @override
  String get protocolFieldsWasteSection => 'Hulladékcsomag adatai';

  @override
  String get protocolFieldsCustomSection => 'Egyedi mezők';

  @override
  String get addCustomFieldButton => 'Mező hozzáadása';

  @override
  String get customFieldNameLabel => 'Mező neve';

  @override
  String get customFieldValueLabel => 'Érték';

  @override
  String get registryClassificationTitle => 'Nyilvántartás összesítése';

  @override
  String get sourceNotifyLabel => 'Lejárati értesítés ehhez a forráshoz';

  @override
  String get activityUnknownCalcWarning =>
      'Az aktivitás vagy a vonatkozási dátum nem ismert, ezért nincs számolt dózisteljesítmény.';

  @override
  String get surveyClassEmpty =>
      'Ebben a felmérésben nincs forrás. Rendelj forrást egy mérési ponthoz, vagy vedd fel talált forrásként.';

  @override
  String get surveyClassNoRSum =>
      'Nincs számolható R: nincs bevont forrás, vagy egyiknek sincs ismert aktivitása és nuklidja.';

  @override
  String get surveyClassLowerBound =>
      'Hiányos adat: a kategória csak alsó becslés. A hiányzó források szigorúbb szintet indokolhatnak.';

  @override
  String get surveyClassIncompleteSource =>
      'Hiányos adat: nincs aktivitás vagy nuklid, ezért nem számít bele az összegbe.';

  @override
  String get surveyClassCalcDate => 'Számítás dátuma';

  @override
  String get surveyClassCalcDateDefault =>
      'Alapértelmezett: a felmérés kezdete';

  @override
  String get surveyClassIncluded => 'Bekerül a felmérés besorolásába';

  @override
  String get foundSourceButton => 'Talált forrás felvétele';

  @override
  String get foundSourceTitle => 'Talált forrás';

  @override
  String get foundSourceNuclideLabel => 'Nuklid';

  @override
  String get foundSourceActivityLabel => 'Aktivitás';

  @override
  String get foundSourceOriginLabel => 'Eredet';

  @override
  String get foundSourceAddNuclide => 'Nuklid hozzáadása';

  @override
  String get foundSourceUnknownHint =>
      'Ha az aktivitás vagy az összetétel nem ismert, hagyd üresen. Az ilyen forrás nem számít bele a besorolás összegébe, csak jelzett.';

  @override
  String get foundSourceOriginMeasurement => 'Dózisból becsült';

  @override
  String get foundSourceOriginShielded => 'Dózisból, árnyékolással';

  @override
  String get foundSourceOriginSpectrum => 'Spektrumból';

  @override
  String get foundSourceOriginManual => 'Kézzel';

  @override
  String get foundSourceNuclideRequiredError =>
      'Add meg a nuklid nevét, vagy töröld a sort.';

  @override
  String get foundSourceNoDistanceError => 'Add meg a távolságot a forrástól.';

  @override
  String get removeFieldTooltip => 'Mező törlése';

  @override
  String get protocolFieldPackageId => 'Csomagazonosító';

  @override
  String get protocolFieldMassKg => 'Tömeg (kg)';

  @override
  String get protocolFieldOrigin => 'Eredet (épület, helyiség)';

  @override
  String get protocolFieldHalfLife => 'Felezési idő kategória';

  @override
  String get protocolFieldContainer => 'Csomagolóeszköz';

  @override
  String get protocolFieldStorage => 'Tárolási hely';

  @override
  String get protocolFieldBetaWork => 'Béta-izotópos munka';

  @override
  String get protocolFieldWipeResult => 'Dörzsminta eredménye';

  @override
  String get protocolFieldWasteCategory => 'Besorolás (VLLW / LLW / ILW)';

  @override
  String get protocolFieldMeasuredBy => 'Mérést végezte';

  @override
  String get halfLifeVeryShort => 'Nagyon rövid (< 65 nap)';

  @override
  String get halfLifeShortMedium => 'Rövid–közepes (≤ 30 év)';

  @override
  String get halfLifeLong => 'Hosszú (> 30 év)';

  @override
  String get answerYes => 'Igen';

  @override
  String get answerNo => 'Nem';

  @override
  String get protoFieldsHeading => 'Kiegészítő adatok';

  @override
  String get protoFieldsColField => 'Mező';

  @override
  String get protoFieldsColValue => 'Érték';

  @override
  String get wasteLimitLabel => 'Légkerma-határérték (10 cm, 10 mGy/h)';

  @override
  String get wasteLimitNoKerma =>
      'Nincs légkerma (K) mérés, a határérték nem ellenőrizhető';

  @override
  String get wasteLimitNoValidPoint =>
      'Nincs 10 cm-nél közelebb mért légkerma-pont';

  @override
  String get wasteLimitMaxPrefix => 'legnagyobb';

  @override
  String get wasteLimitOk => 'megfelel';

  @override
  String get wasteLimitExceeded => 'nem felel meg';

  @override
  String get wasteLimitOtherNote => 'H*(10)/Hp pontok nem hasonlíthatók össze';

  @override
  String get wasteIsotopesLabel => 'Nuklidok';

  @override
  String get wasteNoIsotopes => 'Nincs nuklid megadva';

  @override
  String get wasteIsotopeRowLabel => 'Nuklid';

  @override
  String get wasteHalfLifeLe30 => 'T½ ≤ 30 év';

  @override
  String get wasteHalfLifeGt30 => 'T½ > 30 év';

  @override
  String get wasteSLabel => 'S-érték (Σ AK_i / SMEAK_i)';

  @override
  String get wasteSNotComputable =>
      'nem számítható (hiányzó tömeg, aktivitás vagy SMEAK-érték)';

  @override
  String get wasteCategoryLabel => 'Besorolás (tájékoztató)';

  @override
  String get isotopesSectionTitle => 'Nuklidok és aktivitás';

  @override
  String get isotopeNameLabel => 'Nuklid (pl. Co-60)';

  @override
  String get isotopeActivityLabel => 'Aktivitás (Bq)';

  @override
  String get isotopeHalfLifeLabel => 'Felezési idő';

  @override
  String get addIsotopeButton => 'Nuklid hozzáadása';

  @override
  String get removeIsotopeTooltip => 'Nuklid törlése';

  @override
  String get purposeDecommissioning =>
      'Inaktívvá nyilvánítás (felügyelet megszüntetése)';

  @override
  String get protocolFieldsDecomSection => 'Inaktívvá nyilvánítás adatai';

  @override
  String get decomLimitLabel =>
      'Környezeti dózisegyenérték-határ (10 cm, 1 µSv/h)';

  @override
  String get decomLimitNoH10 =>
      'Nincs H*(10) mérés, a határérték nem ellenőrizhető';

  @override
  String get decomLimitNoValidPoint =>
      'Nincs 10 cm-nél közelebb mért H*(10) pont';

  @override
  String get decomLimitOtherNote =>
      'más mennyiségű pontok nem hasonlíthatók össze';

  @override
  String get decomSurfaceLabel => 'Felületi szennyezettség (3.1–3.3)';

  @override
  String get decomSurfaceMaxPrefix => 'legnagyobb mért érték';

  @override
  String get decomSurfaceReview =>
      'elbírálás szükséges (a határ fixált/nem fixált szennyezettségre és a sugárzás típusára vonatkozik)';

  @override
  String get decomSurfaceNone => 'nincs mért felületi szennyezettség (Bq/cm²)';

  @override
  String get decomWorkplaceName => 'Sugárveszélyes munkahely megnevezése';

  @override
  String get decomWorkplaceAddress => 'Munkahely természetbeli címe';

  @override
  String get decomUsePermit =>
      'Radioaktív anyag alkalmazási engedélyének száma';

  @override
  String get decomDeconPermit =>
      'Dekontaminálási, leszerelési engedély száma és birtokosa';

  @override
  String get decomUseEndDate =>
      'Radioaktív anyag alkalmazásának megszüntetési dátuma';

  @override
  String get decomWorkplaceDescription =>
      'Munkahely leírása (kialakítás, felületek minősége, légelszívók, szennyvízgyűjtők)';

  @override
  String get decomDeconMethod =>
      'Dekontamináció módja és a felületi szennyezettség kezdeti értékei';

  @override
  String get decomDismantledEquipment =>
      'Elbontott, leszerelt berendezések megnevezése és mennyisége';

  @override
  String get decomWasteRemoved =>
      'Radioaktív hulladék: jelleg, aktivitás, mennyiség, átvételi jegyzőkönyv másolata';

  @override
  String get decomReleasedMaterials =>
      'Felszabadított anyagok: jelleg, aktivitás, mennyiség, felszabadítási engedély vagy bejelentés száma, átvételi jegyzőkönyv másolata';

  @override
  String get decomTransferredMaterials =>
      'Más engedélyesnek átadott radioaktív anyagok: jelleg, aktivitás, mennyiség, átadás-átvételi jegyzőkönyv másolata';

  @override
  String get decomSurfaceMethod => 'Felületi szennyezettség mérési módszere';

  @override
  String get decomSurfaceInstruments =>
      'Felületi szennyezettség mérőműszerei: típus, érzékenység, hitelesítés száma és érvényessége';

  @override
  String get decomDoseInstruments =>
      'Dózisegyenérték-teljesítmény mérőműszerei: típus, hitelesítés száma és érvényessége';

  @override
  String get decomSoilMethod =>
      'Szerkezeti anyagok, falazat, padló, talaj: mérési módszer és mintavételi helyek';

  @override
  String get decomMeasuringOrg => 'A méréseket végző szervezet neve';

  @override
  String get decomMeasurers =>
      'A méréseket végzők és kiértékelők munkaköre, szakmai és sugárvédelmi képzettsége';

  @override
  String get decomSummary =>
      'A munkahely sugárzási viszonyainak összefoglaló értékelése';

  @override
  String get decomAssessor =>
      'Értékelő szakmai és sugárvédelmi képzettsége, szakértő esetén nyilvántartási engedély száma';

  @override
  String get decomNoSources =>
      'Munkahelyen nincs radioaktív sugárforrás vagy hulladék (3.7)';

  @override
  String get decomResidualMaterials =>
      'Munkahelyen maradó anyagok aktivitáskoncentrációja (3.8)';

  @override
  String get wasteShortLived => 'rövid élettartamú';

  @override
  String get wasteLongLived => 'hosszú élettartamú';

  @override
  String get planGpsFailed => 'Nem sikerült GPS-pozíciót lekérni.';

  @override
  String get planCoordDialogTitle => 'Horgonypont koordinátái';

  @override
  String get planLatLabel => 'Szélesség (lat)';

  @override
  String get planLonLabel => 'Hosszúság (lon)';

  @override
  String get planInvalidValue => 'Érvénytelen érték.';

  @override
  String get planDistanceLabel => 'Valós távolság A–B (m)';

  @override
  String get planCalibrationTitle => 'Alaprajz kalibrálása';

  @override
  String get planCalibrationHint =>
      '1. Jelöld meg az A pontot (ahol a GPS-t rögzíted), 2. jelöld meg a B pontot, 3. add meg a két pont valós távolságát méterben.';

  @override
  String get planPointA => 'A pont';

  @override
  String get planPointB => 'B pont';

  @override
  String get planGpsAtAButton => 'GPS az A pontban';

  @override
  String get planManualCoordButton => 'Koordináta kézzel';

  @override
  String get planDistanceButton => 'A–B távolság';

  @override
  String get planSaveButton => 'Kalibrálás mentése';

  @override
  String get surveyMapModeOnline => 'Online térkép';

  @override
  String get surveyMapModePlan => 'Offline alaprajz';

  @override
  String get planImageUnreadable => 'Az alaprajz nem olvasható.';

  @override
  String get planSourceImage => 'Feltöltött kép';

  @override
  String get planSourceGenerated => 'Generált háttér';

  @override
  String get planBgWidthLabel => 'Szélesség (m)';

  @override
  String get planBgHeightLabel => 'Magasság (m)';

  @override
  String get planBgColorLabel => 'Háttér színe';

  @override
  String get planColorWhite => 'Fehér';

  @override
  String get planColorLightGrey => 'Világosszürke';

  @override
  String get planColorCream => 'Krém';

  @override
  String get planColorLightBlue => 'Világoskék';

  @override
  String get planColorLightGreen => 'Világoszöld';

  @override
  String get planCalibrationHintGenerated =>
      'Jelöld meg az A pontot az alaprajzon (ahol a GPS-t rögzíted), majd rögzítsd a GPS-koordinátáját.';

  @override
  String get planLocalModeSwitch => 'GPS nélkül (helyi koordináta)';

  @override
  String get planLocalModeHint =>
      'GPS nélkül: a pontok helyzete az alaprajzon belüli méterben (X/Y) lesz tárolva. A méretarány a távolságból vagy a generált lapból adódik.';

  @override
  String get planAccuracyLabel => 'Pontosság';

  @override
  String get planLocalCoordLabel => 'Helyi koordináta';

  @override
  String get mapPlaceSourceTooltip => 'Forrás elhelyezése';

  @override
  String get mapPlaceSourceCancelTooltip => 'Elhelyezés megszakítása';

  @override
  String get mapPlaceSourceTitle => 'Válassz forrást';

  @override
  String get mapPlaceSourceHint => 'Koppints a térképen a forrás helyére.';

  @override
  String get mapNoSources => 'Nincs forrás a központi listában.';

  @override
  String get mapSourceRelocate => 'Áthelyezés';

  @override
  String get mapSourceClearPosition => 'Pozíció törlése';

  @override
  String get mapSourceDialogClose => 'Bezárás';

  @override
  String get surveyFilterActive => 'Aktív';

  @override
  String get surveyFilterOpen => 'Nyitott';

  @override
  String get surveyFilterClosed => 'Lezárt';

  @override
  String get surveyFilterArchived => 'Archivált';

  @override
  String get surveyTimeAll => 'Bármikor';

  @override
  String get surveyTimeLast7 => 'Utolsó 7 nap';

  @override
  String get surveyTimeLast30 => 'Utolsó 30 nap';

  @override
  String get surveyTimeThisYear => 'Idén';

  @override
  String get surveyTimeCustom => 'Egyéni időszak…';

  @override
  String get surveySortTimeNewest => 'Idő: újabb elöl';

  @override
  String get surveySortTimeOldest => 'Idő: régebbi elöl';

  @override
  String get surveySortNameAsc => 'Név: A–Z';

  @override
  String get surveySortNameDesc => 'Név: Z–A';

  @override
  String get surveyArchiveAction => 'Archiválás';

  @override
  String get surveyArchiveConfirmTitle => 'Archiválod a felmérést?';

  @override
  String get surveyArchiveConfirmMessage =>
      'Az archivált felmérés kikerül az alapértelmezett listából. Az adatai nem változnak, az archiválás bármikor visszavonható.';

  @override
  String get surveyUnarchiveAction => 'Archiválás visszavonása';

  @override
  String get measurementFilterAllKinds => 'Minden típus';

  @override
  String get measurementFilterSourceOnly => 'Csak forrás-pozíció';

  @override
  String get measurementSortValueHighest => 'Érték: nagyobb elöl';

  @override
  String get measurementSortValueLowest => 'Érték: kisebb elöl';

  @override
  String get measurementCountShown => 'Találat';

  @override
  String get sourceOnMapListLabel => 'Forrás a térképen';

  @override
  String get protoPlanHeading => 'Alaprajz';

  @override
  String get protoPlanCaption =>
      'Alaprajz a mérési pontok (sorszám) és a térképen elhelyezett források (azonosító) jelölésével';

  @override
  String get protoSourcesOnMapHeading => 'Térképen elhelyezett források';

  @override
  String get protoColPosition => 'Pozíció';

  @override
  String get measurementTypeChemical => 'Vegyi anyag';

  @override
  String get rrAddChemical => 'Vegyi anyag hozzáadása';

  @override
  String get rrChemicalSpecies => 'Vegyi anyag';

  @override
  String get physicalStateLabel => 'Halmazállapot';

  @override
  String get physStateGas => 'Gáz';

  @override
  String get physStateLiquid => 'Folyadék';

  @override
  String get physStateSolid => 'Szilárd';

  @override
  String get physStateAerosol => 'Aeroszol';

  @override
  String get sampleAnalysisTitle => 'Mintavizsgálatok';

  @override
  String get sampleAnalysisAddButton => 'Vizsgálat hozzáadása';

  @override
  String get sampleAnalysisEmpty => 'Még nincs vizsgálat ezen a mintán.';

  @override
  String get sampleAnalysisTooltip => 'Vizsgálatok';

  @override
  String get analysisMethodLabel => 'Módszer';

  @override
  String get analysisMethodOther => 'Egyéb';

  @override
  String get analysisInstrumentLabel => 'Műszer';

  @override
  String get analysisPerformedAtLabel => 'Vizsgálat ideje';

  @override
  String get analysisOperatorLabel => 'Kezelő';

  @override
  String get analysisResultLabel => 'Eredmény / azonosítás';

  @override
  String get analysisNotesLabel => 'Megjegyzés';

  @override
  String get analysisAttachFile => 'Fájl csatolása';

  @override
  String get analysisFileLabel => 'Csatolt fájl';

  @override
  String get analysisDeleteConfirm =>
      'Törlöd ezt a vizsgálatot? A csatolt fájl is törlődik.';

  @override
  String get rrUnitMode => 'Típus';

  @override
  String get rrUnitRatio => 'Arány';

  @override
  String get rrUnitMassPerBasis => 'Tömeg / alap';

  @override
  String get rrUnitMass => 'Tömeg';

  @override
  String get rrUnitBasis => 'Alap';

  @override
  String get measurementTypeBiological => 'Biológiai anyag';

  @override
  String get rrAddBioAgent => 'Biológiai anyag hozzáadása';

  @override
  String get rrBioAgentName => 'Megnevezés';

  @override
  String get rrBioKindLabel => 'Típus';

  @override
  String get rrBioQuantityLabel => 'Mennyiség (szabad szöveg)';

  @override
  String get bioKindBacterium => 'Baktérium';

  @override
  String get bioKindVirus => 'Vírus';

  @override
  String get bioKindToxin => 'Toxin';

  @override
  String get bioKindFungus => 'Gomba';

  @override
  String get bioKindOther => 'Egyéb';

  @override
  String get pcrTargetLabel => 'Célpont (gén, kórokozó)';

  @override
  String get pcrOutcomeLabel => 'PCR eredmény';

  @override
  String get pcrCtLabel => 'Ct érték';

  @override
  String get pcrOutcomePositive => 'Pozitív';

  @override
  String get pcrOutcomeNegative => 'Negatív';

  @override
  String get pcrOutcomeInvalid => 'Érvénytelen';

  @override
  String get protoBioHeading => 'Biológiai anyagok';

  @override
  String get protoSampleAnalysesHeading => 'Mintavizsgálatok';

  @override
  String get victimDetailsTooltip => 'Sérült adatai és fantomrajz';

  @override
  String get victimDetailsTitle => 'Sérült adatai';

  @override
  String get victimSexLabel => 'Nem';

  @override
  String get victimSexFemale => 'Nő';

  @override
  String get victimSexMale => 'Férfi';

  @override
  String get victimSexUnknown => 'Ismeretlen';

  @override
  String get victimAgeLabel => 'Kor (év)';

  @override
  String get victimWeightLabel => 'Súly (kg, közelítő)';

  @override
  String get victimPhantomFront => 'Elölnézet';

  @override
  String get victimPhantomBack => 'Hátulnézet';

  @override
  String get victimPhantomHint =>
      'Koppints a rajzra új jelöléshez, a meglévő jelölésre a szerkesztéséhez.';

  @override
  String get victimMarkerTitleNew => 'Új jelölés';

  @override
  String get victimMarkerTitleEdit => 'Jelölés szerkesztése';

  @override
  String get victimMarkerKindLabel => 'Jelölés típusa';

  @override
  String get victimMarkerKindInjury => 'Sérülés';

  @override
  String get victimMarkerKindContamination => 'Szennyezés';

  @override
  String get victimMarkerIsotopeLabel => 'Izotóp';

  @override
  String get victimMarkerNoteLabel => 'Megjegyzés (pl. égés, törés)';

  @override
  String get victimMarkerDelete => 'Jelölés törlése';

  @override
  String get victimMarkersHeading => 'Jelölések';

  @override
  String get victimNoMarkers => 'Még nincs jelölés.';

  @override
  String get protoHandoverHeading => 'Kórházi átadó adatok';

  @override
  String get protoColContamination => 'Szennyezés (izotóp)';

  @override
  String get protoColInjuryLocations => 'Sérülés helye';

  @override
  String get victimMarkerChemicalLabel => 'Vegyi szennyező';

  @override
  String get victimMarkerBioLabel => 'Biológiai szennyező';

  @override
  String get victimContaminantHeading => 'Szennyezés (opcionális)';

  @override
  String get victimHeightLabel => 'Magasság (cm)';

  @override
  String get personPhysicalHeading => 'Testi adatok (sérült esetén)';

  @override
  String get victimPersonDataHeading => 'Személyes adatok';

  @override
  String get victimPersonDataHint =>
      'Nem, kor, súly és magasság a személy adatlapján szerkeszthetők.';

  @override
  String get personIdentifierLabel => 'Azonosító';

  @override
  String get personAddressLabel => 'Cím';

  @override
  String get lastUsedRoleLabel => 'Utoljára';

  @override
  String get personPatientSheetsHeading => 'Beteglapok';

  @override
  String get personPatientSheetsEmpty => 'Még nincs beteglap.';

  @override
  String get protoIdentityHeading => 'Személyek azonosítója';

  @override
  String get protoPhantomHeading => 'Fantomrajz';

  @override
  String get btnSectionTitle => 'Bluetooth-gombok';

  @override
  String get btnEnabledLabel => 'Bluetooth gombvezérlés';

  @override
  String get btnEnabledHelp =>
      'A Bluetooth-os médiagombos távirányító (lejátszás, következő, előző) és a billentyűzetes vagy lapozó távirányító parancsokat küld az appnak. Csak akkor működik, ha az app előtérben van. iPhone-on a hangerő gombok nem használhatók.';

  @override
  String get btnKeyboardSectionTitle => 'Billentyűzetes / lapozó távirányító';

  @override
  String get btnKeyboardHelp =>
      'Billentyű hozzáadásához nyomd meg a gombot a távirányítón. Minden megtanult billentyű egy parancsot futtat. A médiagombok parancsait a fenti gombok adják meg.';

  @override
  String get btnKeyboardAdd => 'Billentyű hozzáadása';

  @override
  String get btnKeyboardLearnTitle => 'Nyomd meg a távirányító gombját';

  @override
  String get btnKeyboardLearnBody =>
      'Várakozás billentyű lenyomására. A leállításhoz koppints a Mégse gombra.';

  @override
  String get btnKeyboardEmpty => 'Még nincs hozzáadott billentyű.';

  @override
  String get pointSavedMessage => 'Mérés mentve';

  @override
  String get cameraUnavailableError =>
      'A kamera nem érhető el. Ellenőrizd a kamera engedélyét.';

  @override
  String get saveValidationError =>
      'Hiányzó vagy hibás adat van a mezők között.';

  @override
  String get keepScreenOnLabel => 'Képernyő folyamatosan ébren';

  @override
  String get keepScreenOnHelp =>
      'Amíg az app meg van nyitva, a képernyő nem kapcsol ki. Több akkumulátort fogyaszt.';

  @override
  String get btnKeyVolumeUp => 'Hangerő fel';

  @override
  String get btnKeyVolumeDown => 'Hangerő le';

  @override
  String get btnKeyPlay => 'Lejátszás / szünet';

  @override
  String get btnKeyNext => 'Következő gomb';

  @override
  String get btnKeyPrevious => 'Előző gomb';

  @override
  String get btnCommandNothing => 'Nincs';

  @override
  String get btnCommandNewPoint => 'Új mérési pont';

  @override
  String get btnCommandTakePhoto => 'Fénykép készítése';

  @override
  String get btnCommandModbus => 'Modbus-adat lekérdezése';

  @override
  String get btnCommandSavePoint => 'Mérési pont mentése';

  @override
  String get btnCommandSaveAndNew => 'Mentés és új pont';

  @override
  String get btnCommandDiscard => 'Mégse (mentés nélkül)';

  @override
  String get btnCommandNextType => 'Következő mérési típus';

  @override
  String get btnCommandPrevType => 'Előző mérési típus';

  @override
  String get btnCommandAveraging => 'Modbus-átlagolás indítása / kész';

  @override
  String get btnCommandSourcePosition => 'Forrás pozíció be/ki';

  @override
  String get btnCommandToggleAutoLog =>
      'Automatikus rögzítés indítása / leállítása';

  @override
  String get discardConfirmHint =>
      'Még egyszer nyomd meg 3 másodpercen belül a mégsemhez';

  @override
  String get modbusChannelQuantityLabel => 'Mennyiség';

  @override
  String get modbusAverageRadiationOnly =>
      'Az átlagolás csak sugárzási mérési típusnál érhető el (dózisteljesítmény, felületi szennyezés, beütésszám).';

  @override
  String get autoLogSourcesTitle => 'Rögzítendő csatornák';

  @override
  String get autoLogSourcesHelper =>
      'Jelölje ki, mely műszerek mely értékeit mentse. Egyszerre több műszer is rögzíthető, például az egyiké CPS, a másiké gázkoncentráció.';

  @override
  String get autoLogSelectChannel => 'Jelöljön ki legalább egy csatornát.';

  @override
  String get mapColorScaleTitle => 'Színezett mennyiség';

  @override
  String get mapScaleRangeSettings => 'Színskála tartománya';

  @override
  String get mapScaleAutomatic => 'Automatikus';

  @override
  String get mapScaleManual => 'Kézi';

  @override
  String get mapScaleMinimum => 'Alsó határ';

  @override
  String get mapScaleMaximum => 'Felső határ';

  @override
  String get mapScaleInvalidNumber => 'Adj meg egy érvényes számot.';

  @override
  String get mapScaleInvalidRange => 'A felső határ legyen nagyobb az alsónál.';

  @override
  String get mapScaleHideOutside => 'Tartományon kívüli pontok elrejtése';

  @override
  String get mapScaleOutsideHint =>
      'Kikapcsolva a tartományon kívüli pontok szürkék. Az interpolációból mindenképpen kimaradnak.';

  @override
  String get mapScaleOutsideLegend => 'Tartományon kívül';

  @override
  String get mapInterpolationTitle => 'Interpolációs réteg';

  @override
  String get mapInterpolationSubtitle =>
      'Becsült felület a pontok között (IDW). Nem mérés, csak becslés.';

  @override
  String get mapInterpolationLegend => 'Becsült (IDW)';

  @override
  String get mapNoScalableValues =>
      'Nincs színezhető numerikus mérés ebben a felmérésben.';

  @override
  String get mapToolsTooltip => 'Rajzolás és mérés';

  @override
  String get mapLayersTooltip => 'Rétegek';

  @override
  String get mapMeasureStopTooltip => 'Távolságmérés befejezése';

  @override
  String get mapVisibilityTitle => 'Megjelenítés';

  @override
  String get mapPointsLayerTitle => 'Mérési pontok';

  @override
  String get mapAreasLayerTitle => 'Területek';

  @override
  String get mapSourcesLayerTitle => 'Forrás pozíciók';

  @override
  String get mapDistancesLayerTitle => 'Távolságok';

  @override
  String get mapToggleAllLabel => 'Összes be/ki';

  @override
  String get mapScaleGroupTypes => 'Mérési típusok';

  @override
  String get mapLineDeleteConfirm => 'Törli ezt a mérővonalat?';

  @override
  String get mapLineDeleteTooltip => 'Mérővonal törlése';

  @override
  String get mapNoDistanceLines => 'Nincs mentett mérővonal.';

  @override
  String get personListFieldsTitle => 'Megjelenített adatok';

  @override
  String get personListFieldExpiry => 'Lejárati dátumok';

  @override
  String get personListFieldContact => 'Telefon és e-mail';

  @override
  String get personListFieldAnnualDose => 'Éves dózis';

  @override
  String get personListFieldDoseBreakdown => 'Dózis forrásonként';

  @override
  String get personListFieldLimit => 'Dózis-keret kihasználtsága';

  @override
  String get personListFieldLastStatus => 'Utolsó állapot';

  @override
  String get personFilterAll => 'Mind';

  @override
  String get personFilterExpired => 'Csak lejárt';

  @override
  String get modbusToolTitle => 'Modbus segéd';

  @override
  String get modbusToolEmpty =>
      'Még nincs regiszter felvéve. Az „Új regiszter” gombbal adhatsz hozzá.';

  @override
  String get modbusToolAddRegister => 'Új regiszter';

  @override
  String get modbusToolEditRegister => 'Regiszter szerkesztése';

  @override
  String get modbusToolReadAll => 'Összes kiolvasása';

  @override
  String get modbusToolRead => 'Olvasás';

  @override
  String get modbusToolWrite => 'Írás';

  @override
  String get modbusToolSend => 'Küldés';

  @override
  String get modbusToolNameLabel => 'Megnevezés';

  @override
  String get modbusToolKindLabel => 'Típus';

  @override
  String get modbusToolAddressLabel => 'Cím';

  @override
  String get modbusToolAddressHint =>
      '0-tól számozott protokollcím, hexában is megadható (0x10)';

  @override
  String get modbusToolDataTypeLabel => 'Adattípus';

  @override
  String get modbusToolByteOrderLabel => 'Bájtsorrend';

  @override
  String get modbusToolScaleLabel => 'Szorzó';

  @override
  String get modbusToolScaleHint => 'Kijelzett érték = nyers érték × szorzó';

  @override
  String get modbusToolNoteHint => 'pl. 0 = 2400, 1 = 4800, 2 = 9600';

  @override
  String get modbusToolInvalidAddress => '0 és 65535 közötti egész szám';

  @override
  String get modbusToolInvalidValue =>
      'Érvénytelen vagy tartományon kívüli érték';

  @override
  String get modbusToolValueLabel => 'Új érték';

  @override
  String get modbusToolWriteWarning =>
      'A parancs azonnal kimegy a műszernek. A kommunikációs paraméterek (baud rate, paritás, Modbus ID) átírása után a kapcsolat megszakadhat.';

  @override
  String modbusToolWriteOk(String name) {
    return 'Kiírva: $name';
  }

  @override
  String modbusToolWriteError(String code) {
    return 'Modbus hiba az írás során: $code';
  }

  @override
  String get modbusToolNotRead => 'Még nincs kiolvasva';

  @override
  String get modbusToolOn => 'BE';

  @override
  String get modbusToolOff => 'KI';

  @override
  String get modbusToolExport => 'Mentés fájlba';

  @override
  String get modbusToolImport => 'Beolvasás fájlból';

  @override
  String get modbusToolCopyFrom => 'Másolás másik műszerről';

  @override
  String get modbusToolImportModeTitle => 'Mi legyen a meglévő regiszterekkel?';

  @override
  String get modbusToolImportAppend => 'Hozzáadás a meglévőkhöz';

  @override
  String get modbusToolImportReplace => 'Meglévők cseréje';

  @override
  String modbusToolImported(int count) {
    return '$count regiszter átvéve';
  }

  @override
  String get modbusToolImportInvalid =>
      'A fájl nem tartalmaz Modbus regisztereket.';

  @override
  String get modbusToolNoOtherSource =>
      'Nincs másik műszer elmentett regiszterekkel.';

  @override
  String get modbusToolPollTitle => 'Időzített lekérdezés';

  @override
  String get modbusToolPollInterval => 'Időköz (s)';

  @override
  String get modbusToolPollStart => 'Indítás';

  @override
  String get modbusToolPollStop => 'Leállítás';

  @override
  String modbusToolPollSamples(int count) {
    return '$count lekérdezés';
  }

  @override
  String get modbusToolPollSave => 'Lekérdezések mentése';

  @override
  String get modbusToolPollSelectHint => 'Jelöld be a lekérdezendő sorokat.';

  @override
  String get modbusToolTimeColumn => 'Idő';

  @override
  String get pingButton => 'Ping';

  @override
  String pingOkResult(int ms) {
    return 'Elérhető ($ms ms)';
  }

  @override
  String pingFailedResult(String error) {
    return 'Nem elérhető: $error';
  }

  @override
  String get pingTimeoutResult => 'Nem válaszol (időtúllépés)';

  @override
  String get scanUnitIdsButton => 'Keresés';

  @override
  String get scanDialogTitle => 'Unit ID keresés';

  @override
  String get scanFromLabel => 'Első ID';

  @override
  String get scanToLabel => 'Utolsó ID';

  @override
  String get scanRangeHint => 'Érvényes tartomány: 1–247';

  @override
  String get scanRangeInvalid =>
      '1 és 247 közötti számot adj meg, az első ne legyen nagyobb az utolsónál.';

  @override
  String get scanStartButton => 'Indítás';

  @override
  String get scanStopButton => 'Leállítás';

  @override
  String get scanRestartButton => 'Új keresés';

  @override
  String scanProgress(int done, int total) {
    return '$done / $total ellenőrizve';
  }

  @override
  String scanFoundItem(int id) {
    return 'Unit ID $id – válaszolt';
  }

  @override
  String get scanNoneFound =>
      'Egyik ID sem válaszolt. Ellenőrizd az IP-címet, a portot és a mérési csatorna címét.';

  @override
  String get scanMultipleHint =>
      'Több ID is válaszolt. Közvetlen TCP-kapcsolatnál a műszer gyakran minden ID-ra válaszol, ezért a helyes értéket a műszer dokumentációjából ellenőrizd.';

  @override
  String get scanCancelled => 'Megszakítva.';

  @override
  String scanProbeChannel(int address) {
    return 'A keresés a mérési csatorna címét kérdezi le (holding regiszter $address).';
  }

  @override
  String get scanProbeDefault =>
      'Nincs mérési csatorna megadva, ezért a 0-s holding regisztert és a 0-s coilt kérdezem le. Ha a műszer ezeken nem válaszol, adj meg egy mérési csatornát, és úgy keress újra.';

  @override
  String get autoLogPositionTitle => 'Pozíció műszerenként';

  @override
  String get autoLogPositionHelper =>
      'Az adott műszer pontjai ezt a pozíciót kapják.';

  @override
  String get autoLogPositionSourceLabel => 'Pozíció forrása';

  @override
  String get autoLogPositionPhone => 'Telefon GPS';

  @override
  String get autoLogPositionFixed => 'Fix koordináta';

  @override
  String get autoLogPositionModbus => 'Műszer GPS (Modbus)';

  @override
  String get autoLogPositionFixedNotSet => 'Nincs koordináta megadva';

  @override
  String get autoLogPositionPickMap => 'Térképen';

  @override
  String get autoLogPositionType => 'Beírás';

  @override
  String get autoLogCoordinatesTitle => 'Koordináta megadása';

  @override
  String get autoLogLatLabel => 'Szélesség (°)';

  @override
  String get autoLogLonLabel => 'Hosszúság (°)';

  @override
  String get autoLogCoordinatesInvalid =>
      'Szélesség −90…90, hosszúság −180…180 között legyen.';

  @override
  String autoLogPositionModbusError(String name) {
    return '$name: nincs Modbus GPS beállítva.';
  }

  @override
  String autoLogPositionFixedError(String name) {
    return '$name: nincs fix koordináta megadva.';
  }

  @override
  String get autoLogDistanceNeedsMoving =>
      'Távolság módhoz legalább egy telefon- vagy Modbus-GPS-es műszer kell.';

  @override
  String autoLogNoPosition(String name) {
    return 'Nincs pozíció ehhez a műszerhez: $name. A pont kimarad.';
  }

  @override
  String get autoLogDoseSourceLabel => 'Személyekhez mentett dózis forrása';

  @override
  String get autoLogDoseSourceHelper =>
      'Csak ennek a műszernek a dózisa kerül a személyekhez. A többi dózisa csak a mérés alatt látszik.';

  @override
  String autoLogDoseSourceLine(String channel, String dose) {
    return 'Összegyűlt dózis ($channel): $dose';
  }

  @override
  String get autoLogDoseSavedMark => ' · leálláskor a személyekhez mentődik';

  @override
  String get mapTimeFilterTooltip => 'Időszűrő';

  @override
  String get mapTimeFilterStart => 'Kezdet';

  @override
  String get mapTimeFilterEnd => 'Vége';

  @override
  String get mapTimeFilterPlay => 'Lejátszás';

  @override
  String get mapTimeFilterPause => 'Szünet';

  @override
  String get mapTimeFilterReset => 'Teljes időtartam';

  @override
  String mapTimeFilterCount(int count) {
    return '$count pont a kiválasztott időszakban';
  }

  @override
  String get mapTimeFilterNoSpan =>
      'Minden pont ugyanabban az időpontban készült.';

  @override
  String get mapTimeFilterStepBack => 'Egy időponttal vissza';

  @override
  String get mapTimeFilterStepForward => 'Egy időponttal előre';

  @override
  String get mapTimeFilterSingleMoment => 'Csak az aktuális időpont';

  @override
  String get timelapseMenuTooltip => 'Időszak exportálása (GIF / PNG)';

  @override
  String get timelapseDialogTitle => 'Időszak exportja';

  @override
  String get timelapseFormatLabel => 'Formátum';

  @override
  String get timelapseResolutionLabel => 'Felbontás (szélesség)';

  @override
  String get timelapseFormatGif => 'GIF';

  @override
  String get timelapseFormatZip => 'PNG (ZIP)';

  @override
  String get timelapseModeLabel => 'Képkockák';

  @override
  String get timelapseModeMoment => 'Mérési időpontonként';

  @override
  String get timelapseModeStep => 'Fix időlépés';

  @override
  String get timelapseStepLabel => 'Időlépés (felmérési másodperc)';

  @override
  String get timelapseDelayLabel => 'Képkocka-késleltetés (ms)';

  @override
  String timelapseFrameCount(int count) {
    return '$count képkocka';
  }

  @override
  String timelapseTooMany(int max) {
    return 'Legfeljebb $max képkocka exportálható. Növeld az időlépést vagy szűkítsd az időszakot.';
  }

  @override
  String get timelapseStart => 'Exportálás';

  @override
  String get timelapseNoPoints => 'Nincs mérési pont az exportáláshoz.';

  @override
  String get timelapseNoFrames => 'Nem készült képkocka.';

  @override
  String timelapseProgress(int done, int total) {
    return 'Képkocka $done / $total';
  }

  @override
  String get timelapseEncoding => 'Kódolás…';

  @override
  String get timelapseExporting => 'Exportálás folyamatban';

  @override
  String timelapseFailed(String error) {
    return 'Az export nem sikerült: $error';
  }

  @override
  String get timelapseCancelled => 'Az export megszakítva.';

  @override
  String get warningLevelLabel => 'Figyelmeztetési szint';

  @override
  String get alarmLevelLabel => 'Riasztási szint';

  @override
  String warningAboveAlarmError(String type) {
    return '$type: a figyelmeztetési szintnek kisebbnek kell lennie a riasztási szintnél.';
  }

  @override
  String get autoLogAlarmExceeded => 'Riasztási szint túllépve';

  @override
  String get autoLogWarningExceeded => 'Figyelmeztetési szint túllépve';

  @override
  String get autoLogStatusMeasuring => 'Mérés folyamatban';

  @override
  String get autoLogStatusStopped => 'Mérés leállítva';

  @override
  String get autoLogChartNow => 'most';

  @override
  String get extDisplayTitle => 'Külső kijelzők';

  @override
  String get extDisplayEnable => 'Mért érték a kijelzőkre';

  @override
  String get extDisplayEnableHint =>
      'Az automatikus mérés megjelenített csatornájának aktuális értéke megy ki a listában lévő kijelzőkre.';

  @override
  String get extDisplayLayoutTitle => 'Kép a kijelzőn';

  @override
  String get extDisplayLayoutValueBars => 'Érték és oszlopok';

  @override
  String get extDisplayLayoutValueBarsHint =>
      'Felül az érték, alatta az utolsó 16 mérés oszlopokban.';

  @override
  String get extDisplayLayoutBigValue => 'Nagy érték';

  @override
  String get extDisplayLayoutBigValueHint =>
      'Csak az érték, dupla magas számokkal.';

  @override
  String get extDisplayLayoutScroll => 'Görgető szöveg';

  @override
  String get extDisplayLayoutScrollHint =>
      'Az érték a mértékegységgel végigfut a kijelzőn.';

  @override
  String get extDisplayColorLabel => 'Normál szín';

  @override
  String get extDisplayColorHint =>
      'Figyelmeztetési szinten sárga, riasztási szinten piros.';

  @override
  String get extDisplayAlarmTitle => 'Riasztási szint felett';

  @override
  String get extDisplayAlarmBlink => 'Villogjon az érték';

  @override
  String get extDisplayAlarmBeep => 'Szóljon a hangjelző';

  @override
  String get extDisplayAlarmBeepHint =>
      'A LED-kijelző hangjelzője röviden sípol, a telefonos kijelző rezeg. Akkor szól, amikor az érték átlépi a riasztási szintet.';

  @override
  String get extDisplayListTitle => 'Kijelzők';

  @override
  String get extDisplayPortBusy =>
      'A 6328-as port foglalt, a kijelzők visszajelzése nem érkezik meg. Valószínűleg ezen a telefonon fut a TimerSidekick vagy a MatchSidekick: zárd be, vagy a TimerSidekickben állítsd a Beállítások > Háttérben pontot Automatikusra vagy Mindig leállra, majd nyisd meg újra ezt az oldalt.';

  @override
  String get extDisplaySearch => 'Keresés';

  @override
  String get extDisplayAddIp => 'IP-cím megadása';

  @override
  String get extDisplayIpLabel => 'IP-cím';

  @override
  String get extDisplayIpInvalid => 'Érvénytelen IP-cím.';

  @override
  String get extDisplayEmpty =>
      'Még nincs kijelző. Kapcsold be a kijelzőt ugyanazon a wifin, és nyomd meg a Keresés gombot.';

  @override
  String get extDisplayKindPhone => 'telefon';

  @override
  String get extDisplayKindLed => 'LED-kijelző';

  @override
  String get extDisplayStatusOnline => 'elérhető';

  @override
  String get extDisplayStatusOffline => 'nem elérhető';

  @override
  String get extDisplayStatusLocked => 'jelszóval védett';

  @override
  String get extDisplayHasPassword => 'feloldva';

  @override
  String get extDisplayTest => 'Próbakép';

  @override
  String get extDisplayUnlock => 'Feloldás jelszóval';

  @override
  String get extDisplayUnlockButton => 'Feloldás';

  @override
  String get extDisplayUnlockHint =>
      'A kijelző jelszava, amit a TimerSidekickben vagy a MatchSidekickben állítottál be.';

  @override
  String get extDisplayPasswordLabel => 'Jelszó';

  @override
  String get extDisplayUnlocking => 'Feloldás folyamatban…';

  @override
  String get extDisplayUnlocked => 'A kijelző feloldva.';

  @override
  String get extDisplayWrongPassword => 'Rossz jelszó.';

  @override
  String get extDisplayNoId =>
      'A kijelző azonosítója nem olvasható. Ehhez 1.1.18-as vagy újabb firmware kell, és a kijelzőnek elérhetőnek kell lennie.';

  @override
  String extDisplayPasswordTooShort(int min) {
    return 'A jelszó legalább $min karakter.';
  }

  @override
  String get extDisplayNoAnswer =>
      'A kijelző nem válaszolt. A jelszót megjegyeztem; ha a kijelző elérhető lesz, működni fog.';

  @override
  String get extDisplayForgetKey => 'Jelszó elfelejtése';

  @override
  String get extDisplayRemove => 'Törlés';

  @override
  String get extDisplayFirmwareHint =>
      'A LED-kijelzőn a mért érték és a figyelmeztető tábla az 1.1.20-as vagy újabb firmware-rel jelenik meg (a kijelző ⋮ menüjében: Firmware-frissítés). Ha a kijelző jelszó nélkül a TSK/MSK közös kulcsával van beállítva, a RadRecon nem tudja vezérelni: állíts be neki jelszót a TSK-ban vagy az MSK-ban, és itt oldd fel ugyanazzal.';

  @override
  String get phoneDisplayTitle => 'Telefon mint kijelző';

  @override
  String get phoneDisplayPassword => 'Kijelző jelszava';

  @override
  String get phoneDisplayPasswordHint =>
      'Jelszóval csak az a RadRecon küldhet ide, amelyik ismeri. Ugyanazt a jelszót kell megadni a vezérlő telefonon a feloldáskor.';

  @override
  String get phoneDisplayPasswordRemove => 'Jelszó törlése';

  @override
  String get phoneDisplayPasswordSet => 'Jelszó beállítva.';

  @override
  String get phoneDisplayPasswordRemoved => 'Jelszó törölve.';

  @override
  String get phoneDisplayPortBusy =>
      'A 6327-es port foglalt: egy másik app (TimerSidekick vagy MatchSidekick) kijelző módban van ezen a telefonon. Lépj ki ott a kijelző módból, vagy zárd be az appot.';

  @override
  String phoneDisplayConnected(String ip) {
    return 'Vezérli: $ip';
  }

  @override
  String get phoneDisplayWaiting =>
      'Vezérlőre vár… A másik telefonon: Külső kijelzők → Keresés.';

  @override
  String get phoneDisplayOwnIp => 'Saját cím';

  @override
  String get phoneDisplayHint =>
      'Érintésre eltűnik a leírás. A képernyő nem alszik el, amíg ez az oldal nyitva van.';

  @override
  String get signTitle => 'Figyelmeztető kijelző';

  @override
  String get signIconLabel => 'Jel';

  @override
  String get signIconNone => 'Nincs';

  @override
  String get signIconRadiation => 'Sugárveszély';

  @override
  String get signIconBiohazard => 'Biológiai veszély';

  @override
  String get signIconChemical => 'Vegyi anyag';

  @override
  String get signIconToxic => 'Mérgező anyag';

  @override
  String get signIconWarning => 'Általános figyelmeztetés';

  @override
  String get signIconNoEntry => 'Behajtani / belépni tilos';

  @override
  String get signIconInfo => 'Tájékoztatás';

  @override
  String get signTextLabel => 'Szöveg';

  @override
  String get signTextHint => 'A helyszínen lévőknek szóló üzenet';

  @override
  String get signPreset1 => 'Sugárveszély – belépni tilos';

  @override
  String get signPreset2 => 'Lezárt terület';

  @override
  String get signPreset3 => 'Csak védőfelszerelésben';

  @override
  String get signPreset4 => 'Gyülekezőhely';

  @override
  String get signPreset5 => 'Mérés folyamatban, kérjük, várjon';

  @override
  String get signModeLabel => 'Mit mutasson';

  @override
  String get signModeIcon => 'Csak a jel';

  @override
  String get signModeText => 'Csak a szöveg';

  @override
  String get signModeAlternate => 'Felváltva';

  @override
  String get signColorLabel => 'A szöveg színe';

  @override
  String get signBlink => 'Villogjon a jel';

  @override
  String get signDisplaysLabel => 'Kijelzők';

  @override
  String get signNoDisplays =>
      'Még nincs kijelző. A Külső kijelzők oldalon kereshetsz.';

  @override
  String get signManageDisplays => 'Kijelzők kezelése';

  @override
  String get signShow => 'Kiírás';

  @override
  String get signStop => 'Levétel';

  @override
  String signShown(int count) {
    return 'A tábla kint van $count kijelzőn.';
  }

  @override
  String get signStopped => 'A tábla levéve.';

  @override
  String get signNoTarget => 'Jelölj ki legalább egy kijelzőt.';

  @override
  String signActiveHint(int count) {
    return 'Most $count kijelzőn látszik. Ezeken a mért érték szünetel, amíg le nem veszed.';
  }

  @override
  String get signFirmwareHint =>
      'A LED-kijelzőhöz 1.1.20-as vagy újabb firmware kell. A LED-kijelző a magyar ékezeteket is kiírja; az ő és ű helyett ö és ü látszik.';

  @override
  String get firmwareMenu => 'Firmware-frissítés';

  @override
  String get firmwareTitle => 'Kijelző firmware';

  @override
  String get firmwareRecheck => 'Újraellenőrzés';

  @override
  String firmwareInstalled(String version) {
    return 'Telepített verzió: $version';
  }

  @override
  String get firmwareUnknown => 'A kijelző verziója nem olvasható.';

  @override
  String firmwareAvailable(String version) {
    return 'Elérhető verzió: $version';
  }

  @override
  String get firmwareLatestUnknown => 'Az elérhető verzió nem tölthető le.';

  @override
  String get firmwareUpToDate => 'A kijelző naprakész.';

  @override
  String get firmwareBusyNow =>
      'Időmérő vagy teszt fut a kijelzőn. Állítsd le a frissítés előtt.';

  @override
  String get firmwareStart => 'Frissítés indítása';

  @override
  String get firmwareDownloading => 'Letöltés…';

  @override
  String get firmwareUploading => 'Feltöltés a kijelzőre…';

  @override
  String get firmwareRestarting => 'A kijelző újraindul…';

  @override
  String firmwareDone(String version) {
    return 'Frissítve: $version.';
  }

  @override
  String firmwareFailed(String message) {
    return 'A frissítés nem sikerült: $message';
  }

  @override
  String get firmwareHint =>
      'A kijelző csak az aláírt Sidekick firmware-t fogadja el. Frissítés közben ne kapcsold ki a kijelzőt, és maradj ezen az oldalon.';

  @override
  String get displayNameLabel => 'Név (például Bejárat)';

  @override
  String displayFirmwareVersion(String version) {
    return 'firmware $version';
  }

  @override
  String displayBattery(int percent, String volts) {
    return 'Akku: ~$percent% ($volts V)';
  }

  @override
  String get displayBatteryLow =>
      'Az akku a beállított határ alatt van, töltsd fel.';

  @override
  String get displayLockedHint =>
      'A kijelző jelszóval védett, és a RadRecon még nem ismeri. Oldd fel a jelszavával.';

  @override
  String get displaySectionPicture => 'Kép';

  @override
  String get displayPowerLabel => 'Kép bekapcsolva';

  @override
  String get displayPowerHint =>
      'Kikapcsolva a kijelző sötét, de a hálózaton marad, és bármikor visszakapcsolható.';

  @override
  String displayBrightness(int percent) {
    return 'Fényerő: $percent%';
  }

  @override
  String get displayOrientationLabel => 'Forgatás';

  @override
  String get displayOrientationUp => 'Fel';

  @override
  String get displayOrientationRight => 'Jobbra';

  @override
  String get displayOrientationDown => 'Fejjel lefelé';

  @override
  String get displayOrientationLeft => 'Balra';

  @override
  String get displaySettingsSavedHint =>
      'A kijelző a fényerőt és a forgatást megjegyzi, újraindítás után is így indul.';

  @override
  String get displayBuzzerTest => 'Hangjelző próba';

  @override
  String get displaySectionAccess => 'Hozzáférés';

  @override
  String get displayKeyForgotten => 'A jelszót elfelejtettem.';

  @override
  String get displayOffShort => 'kikapcsolva';

  @override
  String get signSpeed => 'Görgetés sebessége';

  @override
  String get signTextSize => 'Betűméret';

  @override
  String get signTextSizeSmall => 'kicsi';

  @override
  String get signTextSizeTall => 'magas';

  @override
  String get signTextSizeLarge => 'nagy';

  @override
  String get autoLogEventsTitle => 'Események';

  @override
  String get autoLogEventsClear => 'Események törlése';

  @override
  String autoLogEventsShowAll(int count) {
    return 'Mind a $count esemény';
  }

  @override
  String get autoLogEventsShowLess => 'Kevesebb';

  @override
  String autoLogEventStart(int count) {
    return 'Mérés indítva, $count csatorna';
  }

  @override
  String autoLogEventStop(int count) {
    return 'Mérés leállítva, $count rögzített pont';
  }

  @override
  String autoLogEventAlarm(String channel, String value) {
    return 'Riasztási szint túllépve: $channel, $value';
  }

  @override
  String autoLogEventWarning(String channel, String value) {
    return 'Figyelmeztetési szint túllépve: $channel, $value';
  }

  @override
  String autoLogEventNormal(String channel, String value) {
    return 'Normál szinten: $channel, $value';
  }

  @override
  String autoLogEventReadError(String instrument, String message) {
    return 'Olvasási hiba: $instrument: $message';
  }

  @override
  String autoLogEventRecovered(String instrument, int count) {
    return 'Kapcsolat helyreállt: $instrument ($count sikertelen olvasás után)';
  }

  @override
  String get autoLogEventWifiBound =>
      'A wifin nincs internet: a műszer forgalma a wifin marad, nem a mobilneten.';

  @override
  String get autoLogFullScreen => 'Teljes képernyős műszer';

  @override
  String get autoLogFullScreenExit => 'Kilépés a teljes képernyőből';

  @override
  String get navDocuments => 'Dokuk';

  @override
  String get navWarningSign => 'Kijelzés';

  @override
  String get navExtDisplays => 'Kijelzők';

  @override
  String get navPhoneDisplay => 'Telefon kijelző';

  @override
  String get phoneDisplayNormalStyle => 'Telefonos kép';

  @override
  String get phoneDisplayLedStyle => 'LED-es kép';

  @override
  String get signPresetAdd => 'Hozzáadás';

  @override
  String get signPresetEditTitle => 'Gyakori szöveg';

  @override
  String get signPresetEditHint =>
      'Koppintásra beíródik, az × törli, hosszan nyomva szerkeszthető.';

  @override
  String signPresetDeleted(String text) {
    return 'Törölve: $text';
  }

  @override
  String get signPresetUndo => 'Visszavonás';

  @override
  String get autoLogEventsCopy => 'Másolás a vágólapra';

  @override
  String get autoLogEventsCopied => 'Az események a vágólapra kerültek.';

  @override
  String get autoLogEventsShare => 'Küldés (e-mail, üzenet, fájl)';

  @override
  String get autoLogEventsFileTitle => 'RadRecon – automatikus mérés eseményei';

  @override
  String get navFullScreen => 'Műszer';

  @override
  String get navSaveAndNew => 'Mentés + új';

  @override
  String get navAutoLog => 'Auto mérés';

  @override
  String get navProtocol => 'Jegyzőkönyv';

  @override
  String get navSearching => 'Keresés…';

  @override
  String get navAddIp => 'IP-cím';

  @override
  String get navNewCompany => 'Új cég';

  @override
  String get navCompanyFromFile => 'Fájlból';

  @override
  String get extDisplayLayoutValueUnit => 'Érték és mértékegység';

  @override
  String get extDisplayLayoutValueUnitHint =>
      'Felül nagy betűkkel az érték, alatta a mértékegység (pl. nSv/h).';

  @override
  String autoLogEventFirstValue(String value) {
    return 'Első érték megérkezett: $value';
  }

  @override
  String get autoLogAvgSwitch => 'Átlagolt mentés';

  @override
  String get autoLogAvgSwitchHint =>
      'Nem minden leolvasást ment, hanem az átlagot a bizonytalansággal. Az átlagolás alatt maradj egy helyben.';

  @override
  String get autoLogAvgFixed => 'Fix idő';

  @override
  String get autoLogAvgPrecision => 'Cél pontosság';

  @override
  String get autoLogAvgSecondsLabel => 'Átlagolási idő (másodperc)';

  @override
  String get autoLogAvgTargetLabel => 'Cél bizonytalanság (k=2), %';

  @override
  String get autoLogAvgMaxLabel => 'Legfeljebb (másodperc)';

  @override
  String autoLogAvgInvalid(int seconds) {
    return 'Az átlagolási idő legalább $seconds másodperc legyen (5 s és az időköz kétszerese), a cél bizonytalanság 0,5 és 100 % között.';
  }

  @override
  String get autoLogAvgStayStill => 'Átlagolás folyik – ne mozogj a műszerrel!';

  @override
  String autoLogAvgProgress(int elapsed, int total, int count) {
    return 'Átlagolás: $elapsed / $total s · $count leolvasás';
  }

  @override
  String autoLogAvgUncertainty(String percent) {
    return 'Bizonytalanság most: ±$percent % (k=2)';
  }

  @override
  String get autoLogAvgUncertaintyPending =>
      'Bizonytalanság: még kevés a leolvasás';

  @override
  String autoLogAvgStartFixed(int seconds) {
    return 'Átlagolt mentés: $seconds másodpercenként egy átlag-pont';
  }

  @override
  String autoLogAvgStartTarget(String percent, int seconds) {
    return 'Átlagolt mentés: ±$percent % (k=2) eléréséig, legfeljebb $seconds s-ig';
  }

  @override
  String autoLogAvgSaved(String channel, String value, int count, int seconds) {
    return 'Átlag mentve ($channel): $value (1σ, n=$count, $seconds s)';
  }

  @override
  String autoLogAvgTargetMissed(int seconds) {
    return 'A cél pontosság $seconds s alatt nem jött ki, az átlag így is mentve.';
  }

  @override
  String autoLogAvgMoved(String instrument, int meters) {
    return 'Elmozdulás átlagolás közben: $instrument, kb. $meters m';
  }

  @override
  String autoLogAvgMovedNote(int meters) {
    return 'Átlagolás közben kb. $meters m elmozdulás';
  }

  @override
  String get simShot => 'Támadóidő';

  @override
  String get simGame => 'Játékidő';

  @override
  String get simScore => 'Eredmény';

  @override
  String get simExclusions => 'Kiállítások';

  @override
  String get simTimeout => 'Időkérés';

  @override
  String get simLap => 'Köridő';

  @override
  String get simTotal => 'Összidő';

  @override
  String get simLaps => 'Körök';

  @override
  String get simTimeOfDay => 'Pontos idő';

  @override
  String get bgSectionTitle => 'Háttérben';

  @override
  String get bgAutomatic => 'Automatikus (alapértelmezett)';

  @override
  String get bgAutomaticHint =>
      'A futó automatikus mérés háttérben is gyűjti az adatokat és frissíti a kijelzőket. Mérés nélkül a kijelzők portja felszabadul, így ugyanezen a telefonon a TimerSidekick vagy a MatchSidekick is elérheti a kijelzőket.';

  @override
  String get bgAlwaysStop => 'Mindig leáll';

  @override
  String get bgAlwaysStopHint =>
      'Háttérbe kerüléskor vagy a képernyő lezárásakor az automatikus mérés leáll, és a kijelzők portja felszabadul.';

  @override
  String get bgAlwaysRun => 'Mindig fut tovább';

  @override
  String get bgAlwaysRunHint =>
      'A kijelzők portja háttérben sem szabadul fel. Ilyenkor ugyanezen a telefonon a TimerSidekick és a MatchSidekick nem éri el a kijelzőket.';

  @override
  String get bgPhoneNote =>
      'A telefon rendszere a háttérben lévő appot egy idő után felfüggesztheti, főleg iPhone-on. Hosszú méréshez tartsd előtérben az appot.';

  @override
  String get signPreview => 'Előnézet';

  @override
  String get signPreviewTooltip =>
      'A beállított tábla teljes képernyőn ezen a telefonon, kiküldés előtt';

  @override
  String get signPreviewHint =>
      'Így fog kinézni a kijelzőkön. Koppints a bezáráshoz.';

  @override
  String get displaysPurpose =>
      'Ugyanazon a LAN- vagy WiFi-hálózaton lévő LED-kijelzőkön vagy kijelzőként futó telefonokon figyelmeztető információt tehetsz ki a helyszínen lévőknek, automatikus adatlekérdezésnél pedig a mért érték jelenik meg rajtuk.';

  @override
  String get ocrProfiles => 'Kamerás profilok';

  @override
  String get ocrProfile => 'Profil';

  @override
  String get ocrProfileTitle => 'Kamerás profil';

  @override
  String get ocrProfilesEmpty =>
      'Még nincs kamerás profil. Vegyél fel egyet a műszer kijelzőjéhez, és az app a kameraképről olvassa le az értéket.';

  @override
  String get ocrNewProfile => 'Új profil';

  @override
  String get ocrGeneric => 'Kamera (általános)';

  @override
  String get ocrDuplicate => 'Másolat készítése';

  @override
  String ocrCopyName(String name) {
    return '$name (másolat)';
  }

  @override
  String get ocrDeleteTitle => 'Profil törlése';

  @override
  String ocrDeleteBody(String name) {
    return 'Törlöd ezt a profilt: $name? A vele rögzített mérések megmaradnak.';
  }

  @override
  String get ocrSettingsTitle => 'Kamera beállítás';

  @override
  String get ocrUnitApp => 'Csak a szám, az app mértékegységével';

  @override
  String get ocrNumberOnlyHelper =>
      'A kijelzőn látszó betűket kihagyja. Ha egyértelműen más mértékegységet lát, nem veszi át az értéket.';

  @override
  String get ocrIssueUnitDiffers =>
      'A kijelzőn más mértékegység látszik, mint a beállított.';

  @override
  String get ocrTabCamera => 'Előnézet';

  @override
  String get ocrTabSettings => 'Beállítások';

  @override
  String get ocrProfileName => 'Profil neve';

  @override
  String get ocrManufacturer => 'Gyártó (opcionális)';

  @override
  String get ocrModel => 'Típus (opcionális)';

  @override
  String get ocrInstrumentHelper =>
      'A pontok ezt a műszert és a kalibrációját kapják.';

  @override
  String get ocrRoiValue => 'Érték';

  @override
  String get ocrRoiUnit => 'Mértékegység';

  @override
  String get ocrUnitPlace => 'Hol látszik a mértékegység';

  @override
  String get ocrUnitTogether => 'Az értékkel együtt';

  @override
  String get ocrUnitSeparate => 'Külön területen';

  @override
  String get ocrUnitAlternating => 'Az értékkel váltakozva';

  @override
  String get ocrUnitManual => 'Csak a szám, megadott mértékegységgel';

  @override
  String get ocrConfiguredUnit => 'Beállított mértékegység';

  @override
  String get ocrConfiguredUnitHelper =>
      'A mérés ebben az egységben kapja az értéket. Más felismert egységet csak ismert szorzóval vált át.';

  @override
  String get ocrAliasHelper =>
      'Ha a felismerő egy egységet mindig másképp olvas (például µSv/h helyett pSv/h), itt rendelheted a helyes egységhez.';

  @override
  String get ocrAliasAdd => 'Írásmód hozzáadása';

  @override
  String get ocrAliasText => 'Felismert szöveg';

  @override
  String get ocrSectionRecognition => 'Felismerés';

  @override
  String get ocrDisplayType => 'Kijelző fajtája';

  @override
  String get ocrDisplayDotMatrix => 'Pontmátrix';

  @override
  String get ocrDisplayOther => 'Egyéb';

  @override
  String get ocrMethod => 'Felismerés módja';

  @override
  String get ocrMethodHelper =>
      'Szegmenses LCD- és LED-számokhoz a hétszegmenses, pontmátrixos vagy grafikus kijelzőhöz az általános való.';

  @override
  String get ocrMethodAuto => 'Mindkettő, egyezéssel';

  @override
  String get ocrMethodGeneral => 'Általános szövegfelismerés';

  @override
  String get ocrMethodSevenSegment => 'Hétszegmenses';

  @override
  String get ocrDecimalSeparator => 'Tizedesjel a kijelzőn';

  @override
  String get ocrDecimalAuto => 'Automatikus';

  @override
  String get ocrDecimalDot => 'Pont (1.23)';

  @override
  String get ocrDecimalComma => 'Vessző (1,23)';

  @override
  String get ocrDecimalNone => 'Nincs, egész számok';

  @override
  String get ocrDecimals => 'Tizedesjegyek száma (opcionális)';

  @override
  String get ocrDecimalsHelper =>
      'Csak akkor add meg, ha a műszer mindig ugyanannyi tizedesjegyet mutat. Védelem az elveszett tizedespont ellen.';

  @override
  String get ocrRangeMin => 'Várt minimum';

  @override
  String get ocrRangeMax => 'Várt maximum';

  @override
  String get ocrRangeInvalid => 'A minimum legyen kisebb a maximumnál.';

  @override
  String get ocrMinConfidence => 'Legkisebb megbízhatóság';

  @override
  String get ocrStableFrames => 'Szükséges egyező leolvasások';

  @override
  String get ocrFrequency => 'Felismerés gyakorisága';

  @override
  String get ocrFrequencyHelper =>
      'Ha a kijelző másodpercenként frissül, a gyakoriság legyen nagyobb a szükséges egyező leolvasások számánál, különben az érték sosem lesz stabil.';

  @override
  String get ocrSectionImage => 'Kép';

  @override
  String get ocrRotation => 'Kép forgatása';

  @override
  String get ocrBrightness => 'Fényerő';

  @override
  String get ocrContrast => 'Kontraszt';

  @override
  String get ocrDenoise => 'Zajszűrés';

  @override
  String get ocrAcquisitionMode => 'Rögzítés módja';

  @override
  String get ocrAcquisitionHelper =>
      'Az időköz az automatikus mérésnél állítható. Átlagolt mentésnél és távolság szerinti rögzítésnél mindig az időzítés számít.';

  @override
  String get ocrModeTime => 'Időközönként';

  @override
  String get ocrModeChange => 'Változáskor';

  @override
  String get ocrModeCombined => 'Időközönként és változáskor';

  @override
  String get ocrChangeThreshold => 'Legkisebb jelentős változás';

  @override
  String get ocrChangeHelper => '0: minden stabil értékváltozást rögzít.';

  @override
  String get ocrStatusStarting => 'Kamera indul…';

  @override
  String get ocrStatusSearching => 'Kijelző keresése';

  @override
  String get ocrStatusConfirming => 'Ellenőrzés, tartsd mozdulatlanul';

  @override
  String get ocrStatusStable => 'Stabil leolvasás';

  @override
  String get ocrStatusUncertain => 'Bizonytalan leolvasás';

  @override
  String get ocrStatusUnknownUnit => 'Ismeretlen mértékegység';

  @override
  String get ocrStatusInvalid => 'Érvénytelen leolvasás';

  @override
  String get ocrStatusPaused => 'Szüneteltetve';

  @override
  String get ocrStatusCameraError => 'Kamerahiba';

  @override
  String get ocrStatusEngineError => 'Szövegfelismerési hiba';

  @override
  String get ocrIssueNoNumber =>
      'Nincs felismerhető szám a kijelölt területen.';

  @override
  String get ocrIssueMultiple =>
      'Több szám látszik. Szűkítsd a területet egyetlen értékre.';

  @override
  String get ocrIssueAmbiguous => 'Nem egyértelmű karakter a számban.';

  @override
  String get ocrIssueIncomplete => 'A szám hiányos.';

  @override
  String get ocrIssueSeparator =>
      'A tizedesjel nem egyértelmű. Állítsd be a profilban.';

  @override
  String get ocrIssueSeparatorMissing =>
      'Valószínűleg hiányzik a tizedesjel. Ellenőrizd a kijelzőn.';

  @override
  String get ocrIssueOverRange =>
      'A műszer méréstartományon kívüli értéket vagy hibát jelez.';

  @override
  String get ocrIssueUnitMissing =>
      'Nem látszik mértékegység. Jelöld ki, vagy add meg kézzel.';

  @override
  String get ocrIssueUnitUnknown =>
      'A mértékegység nem azonosítható vagy nem váltható át.';

  @override
  String get ocrIssueOutOfRange =>
      'Az érték a várt tartományon kívül van. Ha helyes, erősítsd meg.';

  @override
  String get ocrIssueLowConfidence =>
      'Alacsony megbízhatóság. Menj közelebb, vagy javíts a fényeken.';

  @override
  String get ocrIssueDisagree => 'A két felismerő mást olvasott.';

  @override
  String get ocrNoValidReading => 'nincs friss, stabil leolvasás a kijelzőről';

  @override
  String ocrConfidenceValue(int percent) {
    return 'Megbízhatóság: $percent%';
  }

  @override
  String get ocrRawText => 'Felismert szöveg';

  @override
  String get ocrVerifyNotice =>
      'A kamerával leolvasott értéket mindig ellenőrizd a műszer kijelzőjén, különösen sugárvédelmi és ABV-helyzetben.';

  @override
  String get ocrCorrect => 'Javítás';

  @override
  String get ocrCorrectTitle => 'Érték javítása vagy megerősítése';

  @override
  String get ocrCorrectInvalid => 'Adj meg számot, és válassz mértékegységet.';

  @override
  String get ocrTorch => 'Lámpa';

  @override
  String get ocrRetry => 'Újra';

  @override
  String get ocrPause => 'Szünet';

  @override
  String get ocrResume => 'Folytatás';

  @override
  String get ocrAim => 'Terület igazítása';

  @override
  String get ocrScanButton => 'Leolvasás a kijelzőről';

  @override
  String get ocrScanTitle => 'Kijelző leolvasása';

  @override
  String get ocrUseValue => 'Érték átvétele';

  @override
  String ocrNoteRead(String text, String confidence) {
    return 'Kamerával leolvasva: „$text”, megbízhatóság $confidence';
  }

  @override
  String ocrNoteCorrected(String text) {
    return 'Kamerával leolvasva, kézzel megerősítve vagy javítva; felismert szöveg: „$text”';
  }

  @override
  String ocrNoteAveraged(int count, String confidence) {
    return '$count kamerás leolvasás átlaga, legkisebb megbízhatóság $confidence';
  }

  @override
  String get navPhoto => 'Fotó';

  @override
  String get ocrStatusHeld => 'Megvan, az érték rögzítve';

  @override
  String get ocrReset => 'Visszaállítás alapbeállításra';

  @override
  String get ocrResetDone =>
      'Alapbeállítások visszaállítva. Mentéskor lesz végleges.';

  @override
  String get ocrSaveAsNew => 'Mentés új profilként';

  @override
  String get ocrProfileSaved => 'Profil elmentve';

  @override
  String get ocrUnsavedTitle => 'Mentsem a módosításokat?';

  @override
  String get ocrDiscard => 'Elvetés';

  @override
  String get ocrHintSwitch => 'Másik felismerés felajánlása';

  @override
  String get ocrHintSwitchHelper =>
      'Ha nem jön össze érték. Minden profilra érvényes.';

  @override
  String get ocrTryOther => 'Próbáld ezzel';

  @override
  String get ocrReadAgain => 'Új leolvasás';
}
