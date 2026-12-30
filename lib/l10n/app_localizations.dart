import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hu.dart';
import 'app_localizations_it.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('hu'),
    Locale('de'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In hu, this message translates to:
  /// **'RadRecon'**
  String get appTitle;

  /// No description provided for @instrumentsTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Műszerek'**
  String get instrumentsTooltip;

  /// No description provided for @searchHint.
  ///
  /// In hu, this message translates to:
  /// **'Keresés'**
  String get searchHint;

  /// No description provided for @searchNoResults.
  ///
  /// In hu, this message translates to:
  /// **'Nincs találat'**
  String get searchNoResults;

  /// No description provided for @alertThresholdsTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Riasztási küszöbök'**
  String get alertThresholdsTooltip;

  /// No description provided for @noSurveysYet.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs felmérés. Indíts egyet a + gombbal.'**
  String get noSurveysYet;

  /// No description provided for @newSurveyButton.
  ///
  /// In hu, this message translates to:
  /// **'Új felmérés'**
  String get newSurveyButton;

  /// No description provided for @newSurveyDialogTitle.
  ///
  /// In hu, this message translates to:
  /// **'Új felmérés'**
  String get newSurveyDialogTitle;

  /// No description provided for @surveyNameLabel.
  ///
  /// In hu, this message translates to:
  /// **'Megnevezés'**
  String get surveyNameLabel;

  /// No description provided for @surveyLocationLabel.
  ///
  /// In hu, this message translates to:
  /// **'Helyszín (opcionális)'**
  String get surveyLocationLabel;

  /// No description provided for @editSurveyDetailsTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Megnevezés és helyszín szerkesztése'**
  String get editSurveyDetailsTooltip;

  /// No description provided for @editSurveyDetailsTitle.
  ///
  /// In hu, this message translates to:
  /// **'Felmérés adatainak szerkesztése'**
  String get editSurveyDetailsTitle;

  /// No description provided for @cancelButton.
  ///
  /// In hu, this message translates to:
  /// **'Mégse'**
  String get cancelButton;

  /// No description provided for @deletePointTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Mérési pont törlése'**
  String get deletePointTooltip;

  /// No description provided for @deletePointTitle.
  ///
  /// In hu, this message translates to:
  /// **'Mérési pont törlése'**
  String get deletePointTitle;

  /// No description provided for @deletePointBody.
  ///
  /// In hu, this message translates to:
  /// **'Biztosan törlöd ezt a mérési pontot? A hozzá tartozó forrás-hozzárendelések és a módosítási napló is törlődik. Ez nem visszavonható.'**
  String get deletePointBody;

  /// No description provided for @startButton.
  ///
  /// In hu, this message translates to:
  /// **'Indítás'**
  String get startButton;

  /// No description provided for @surveyDefaultTitle.
  ///
  /// In hu, this message translates to:
  /// **'Felmérés – {date}'**
  String surveyDefaultTitle(String date);

  /// No description provided for @noLocationPlaceholder.
  ///
  /// In hu, this message translates to:
  /// **'—'**
  String get noLocationPlaceholder;

  /// No description provided for @doseUnitSectionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Dózisteljesítmény alapegysége'**
  String get doseUnitSectionTitle;

  /// No description provided for @doseUnitSectionHint.
  ///
  /// In hu, this message translates to:
  /// **'Új mérésnél ezek az egységek vannak előre kiválasztva. Rögzítéskor legördülő listából lehet másikat választani, beírni nem kell, és egységváltáskor a beírt szám automatikusan átváltódik. A dózisteljesítmény riasztási küszöbe is átváltódik.'**
  String get doseUnitSectionHint;

  /// No description provided for @unitsSectionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Mértékegységek'**
  String get unitsSectionTitle;

  /// No description provided for @activityUnitLabel.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás alapegysége'**
  String get activityUnitLabel;

  /// No description provided for @decimalSeparatorLabel.
  ///
  /// In hu, this message translates to:
  /// **'Tizedesjel a jegyzőkönyvben'**
  String get decimalSeparatorLabel;

  /// No description provided for @decimalSeparatorHint.
  ///
  /// In hu, this message translates to:
  /// **'A jegyzőkönyv (Word és PDF) számai ezt használják. A GPS-koordináták mindig ponttal jelennek meg.'**
  String get decimalSeparatorHint;

  /// No description provided for @decimalSeparatorAuto.
  ///
  /// In hu, this message translates to:
  /// **'Az alkalmazás nyelve szerint'**
  String get decimalSeparatorAuto;

  /// No description provided for @decimalSeparatorComma.
  ///
  /// In hu, this message translates to:
  /// **'Vessző (1,5)'**
  String get decimalSeparatorComma;

  /// No description provided for @decimalSeparatorDot.
  ///
  /// In hu, this message translates to:
  /// **'Pont (1.5)'**
  String get decimalSeparatorDot;

  /// No description provided for @distanceUnitLabel.
  ///
  /// In hu, this message translates to:
  /// **'Távolság alapegysége'**
  String get distanceUnitLabel;

  /// No description provided for @activityPlainLabel.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás'**
  String get activityPlainLabel;

  /// No description provided for @measuredDoseRatePlainLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mért dózisteljesítmény'**
  String get measuredDoseRatePlainLabel;

  /// No description provided for @distanceFromSourcePlainLabel.
  ///
  /// In hu, this message translates to:
  /// **'Távolság a forrástól'**
  String get distanceFromSourcePlainLabel;

  /// No description provided for @sourceDistancePlainLabel.
  ///
  /// In hu, this message translates to:
  /// **'Távolság a mérési ponttól'**
  String get sourceDistancePlainLabel;

  /// No description provided for @activityAtManufacturePlainLabel.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás gyártáskor'**
  String get activityAtManufacturePlainLabel;

  /// No description provided for @invalidDistancePlainError.
  ///
  /// In hu, this message translates to:
  /// **'Adj meg egy érvényes, pozitív távolságot.'**
  String get invalidDistancePlainError;

  /// No description provided for @invalidActivityPlainError.
  ///
  /// In hu, this message translates to:
  /// **'Adj meg egy érvényes aktivitást.'**
  String get invalidActivityPlainError;

  /// No description provided for @invalidDoseRatePlainError.
  ///
  /// In hu, this message translates to:
  /// **'Adj meg egy érvényes dózisteljesítményt.'**
  String get invalidDoseRatePlainError;

  /// No description provided for @distanceFromSourceShortLabel.
  ///
  /// In hu, this message translates to:
  /// **'Táv. forrástól'**
  String get distanceFromSourceShortLabel;

  /// No description provided for @calculatedActivityResultLabel.
  ///
  /// In hu, this message translates to:
  /// **'Számított aktivitás'**
  String get calculatedActivityResultLabel;

  /// No description provided for @distanceIntervalPlainLabel.
  ///
  /// In hu, this message translates to:
  /// **'Távolságköz'**
  String get distanceIntervalPlainLabel;

  /// No description provided for @modbusQuantityLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mit ad vissza a regiszter'**
  String get modbusQuantityLabel;

  /// No description provided for @modbusRegisterUnitLabel.
  ///
  /// In hu, this message translates to:
  /// **'A regiszter mértékegysége'**
  String get modbusRegisterUnitLabel;

  /// No description provided for @modbusQuantityHelper.
  ///
  /// In hu, this message translates to:
  /// **'Rögzítéskor az app a kiolvasott értéket a Beállításokban választott alapegységre váltja.'**
  String get modbusQuantityHelper;

  /// No description provided for @autoLogTypeFromInstrument.
  ///
  /// In hu, this message translates to:
  /// **'Az automata naplózás a műszerhez beállított mennyiséget rögzíti.'**
  String get autoLogTypeFromInstrument;

  /// No description provided for @nuclideIdSectionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Nuklid-azonosítás'**
  String get nuclideIdSectionTitle;

  /// No description provided for @nuclideStatusNone.
  ///
  /// In hu, this message translates to:
  /// **'Nincs megadva'**
  String get nuclideStatusNone;

  /// No description provided for @nuclideStatusIdentified.
  ///
  /// In hu, this message translates to:
  /// **'Azonosított nuklid(ok)'**
  String get nuclideStatusIdentified;

  /// No description provided for @nuclideStatusUnknown.
  ///
  /// In hu, this message translates to:
  /// **'Ismeretlen'**
  String get nuclideStatusUnknown;

  /// No description provided for @nuclideStatusOther.
  ///
  /// In hu, this message translates to:
  /// **'Egyéb (nem szerepel a listában)'**
  String get nuclideStatusOther;

  /// No description provided for @nuclideStatusMixture.
  ///
  /// In hu, this message translates to:
  /// **'Feltételezhetően több forrás (keverék)'**
  String get nuclideStatusMixture;

  /// No description provided for @nuclideKnownListLabel.
  ///
  /// In hu, this message translates to:
  /// **'Nuklidok a listából'**
  String get nuclideKnownListLabel;

  /// No description provided for @nuclideCustomLabel.
  ///
  /// In hu, this message translates to:
  /// **'Egyéb nuklid neve'**
  String get nuclideCustomLabel;

  /// No description provided for @nuclideAddButton.
  ///
  /// In hu, this message translates to:
  /// **'Hozzáadás'**
  String get nuclideAddButton;

  /// No description provided for @nuclideRequiredError.
  ///
  /// In hu, this message translates to:
  /// **'Adj meg legalább egy nuklidot, vagy válaszd az Ismeretlen lehetőséget.'**
  String get nuclideRequiredError;

  /// No description provided for @csvHeaderNuclides.
  ///
  /// In hu, this message translates to:
  /// **'Nuklid-azonosítás'**
  String get csvHeaderNuclides;

  /// No description provided for @nuclideDoneButton.
  ///
  /// In hu, this message translates to:
  /// **'Kész'**
  String get nuclideDoneButton;

  /// No description provided for @unshieldedActivityLabel.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás (árnyékolás nélkül)'**
  String get unshieldedActivityLabel;

  /// No description provided for @shieldingSectionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Árnyékolás (opcionális)'**
  String get shieldingSectionTitle;

  /// No description provided for @shieldingHint.
  ///
  /// In hu, this message translates to:
  /// **'Ha a forrás árnyékolás mögött van, add meg az anyagát és a vastagságát — a program az árnyékolt forrás tényleges aktivitását is megbecsüli.'**
  String get shieldingHint;

  /// No description provided for @shieldingMaterialLabel.
  ///
  /// In hu, this message translates to:
  /// **'Árnyékoló anyag'**
  String get shieldingMaterialLabel;

  /// No description provided for @shieldingNoneOption.
  ///
  /// In hu, this message translates to:
  /// **'Nincs árnyékolás'**
  String get shieldingNoneOption;

  /// No description provided for @shieldingThicknessLabel.
  ///
  /// In hu, this message translates to:
  /// **'Árnyékolás vastagsága'**
  String get shieldingThicknessLabel;

  /// No description provided for @shieldingThicknessError.
  ///
  /// In hu, this message translates to:
  /// **'Adj meg pozitív vastagságot'**
  String get shieldingThicknessError;

  /// No description provided for @shieldedActivityLabel.
  ///
  /// In hu, this message translates to:
  /// **'Árnyékolt forrás becsült aktivitása'**
  String get shieldedActivityLabel;

  /// No description provided for @shieldingDisclaimer.
  ///
  /// In hu, this message translates to:
  /// **'Közelítő becslés: a gyengítést félértékréteg-modell írja le (a vastagság minden HVL-nyi egységén felezi a dózisteljesítményt), tájékoztató HVL-értékekkel. A szórt sugárzás (buildup), a forrás geometriája és a sugárzási spektrum egyszerűsítve szerepel, ezért az eredmény inkább felülbecsli az aktivitást. Hatósági jegyzőkönyvhöz ellenőrizd hiteles forrásból.'**
  String get shieldingDisclaimer;

  /// No description provided for @shieldingMaterialLead.
  ///
  /// In hu, this message translates to:
  /// **'Ólom'**
  String get shieldingMaterialLead;

  /// No description provided for @shieldingMaterialSteel.
  ///
  /// In hu, this message translates to:
  /// **'Acél (vas)'**
  String get shieldingMaterialSteel;

  /// No description provided for @shieldingMaterialConcrete.
  ///
  /// In hu, this message translates to:
  /// **'Beton'**
  String get shieldingMaterialConcrete;

  /// No description provided for @shieldingMaterialTungsten.
  ///
  /// In hu, this message translates to:
  /// **'Wolfram'**
  String get shieldingMaterialTungsten;

  /// No description provided for @shieldingMaterialAluminium.
  ///
  /// In hu, this message translates to:
  /// **'Alumínium'**
  String get shieldingMaterialAluminium;

  /// No description provided for @shieldingMaterialWater.
  ///
  /// In hu, this message translates to:
  /// **'Víz'**
  String get shieldingMaterialWater;

  /// No description provided for @csvUnshieldedNote.
  ///
  /// In hu, this message translates to:
  /// **'árnyékolás nélkül'**
  String get csvUnshieldedNote;

  /// No description provided for @csvShieldedSourceNote.
  ///
  /// In hu, this message translates to:
  /// **'árnyékolt forrás'**
  String get csvShieldedSourceNote;

  /// No description provided for @shieldingAddLayer.
  ///
  /// In hu, this message translates to:
  /// **'Réteg hozzáadása'**
  String get shieldingAddLayer;

  /// No description provided for @shieldingLayerLabel.
  ///
  /// In hu, this message translates to:
  /// **'Réteg'**
  String get shieldingLayerLabel;

  /// No description provided for @shieldingRemoveLayer.
  ///
  /// In hu, this message translates to:
  /// **'Réteg törlése'**
  String get shieldingRemoveLayer;

  /// No description provided for @doseRateUnshieldedLabel.
  ///
  /// In hu, this message translates to:
  /// **'Dózisteljesítmény (árnyékolás nélkül)'**
  String get doseRateUnshieldedLabel;

  /// No description provided for @doseRateShieldedLabel.
  ///
  /// In hu, this message translates to:
  /// **'Dózisteljesítmény az árnyékolás mögött'**
  String get doseRateShieldedLabel;

  /// No description provided for @calibrationSectionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Hitelesítés és kalibrálás'**
  String get calibrationSectionTitle;

  /// No description provided for @calibrationKindVerification.
  ///
  /// In hu, this message translates to:
  /// **'Hitelesítés'**
  String get calibrationKindVerification;

  /// No description provided for @calibrationKindCalibration.
  ///
  /// In hu, this message translates to:
  /// **'Kalibrálás'**
  String get calibrationKindCalibration;

  /// No description provided for @calibrationAddButton.
  ///
  /// In hu, this message translates to:
  /// **'Bejegyzés hozzáadása'**
  String get calibrationAddButton;

  /// No description provided for @calibrationDialogTitle.
  ///
  /// In hu, this message translates to:
  /// **'Hitelesítés / kalibrálás bejegyzés'**
  String get calibrationDialogTitle;

  /// No description provided for @calibrationKindLabel.
  ///
  /// In hu, this message translates to:
  /// **'Típus'**
  String get calibrationKindLabel;

  /// No description provided for @calibrationPerformedOnLabel.
  ///
  /// In hu, this message translates to:
  /// **'Elvégzés dátuma'**
  String get calibrationPerformedOnLabel;

  /// No description provided for @calibrationValidUntilLabel.
  ///
  /// In hu, this message translates to:
  /// **'Érvényes eddig'**
  String get calibrationValidUntilLabel;

  /// No description provided for @calibrationCertificateLabel.
  ///
  /// In hu, this message translates to:
  /// **'Bizonylat száma'**
  String get calibrationCertificateLabel;

  /// No description provided for @calibrationPerformedByLabel.
  ///
  /// In hu, this message translates to:
  /// **'Végezte (labor / hatóság)'**
  String get calibrationPerformedByLabel;

  /// No description provided for @calibrationAttachFile.
  ///
  /// In hu, this message translates to:
  /// **'Bizonylat csatolása'**
  String get calibrationAttachFile;

  /// No description provided for @calibrationRemoveFile.
  ///
  /// In hu, this message translates to:
  /// **'Csatolmány törlése'**
  String get calibrationRemoveFile;

  /// No description provided for @calibrationOpenFile.
  ///
  /// In hu, this message translates to:
  /// **'Bizonylat megnyitása / megosztása'**
  String get calibrationOpenFile;

  /// No description provided for @calibrationEmptyList.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs bejegyzés.'**
  String get calibrationEmptyList;

  /// No description provided for @calibrationStatusValid.
  ///
  /// In hu, this message translates to:
  /// **'Érvényes'**
  String get calibrationStatusValid;

  /// No description provided for @calibrationStatusSoon.
  ///
  /// In hu, this message translates to:
  /// **'Hamarosan lejár'**
  String get calibrationStatusSoon;

  /// No description provided for @calibrationStatusExpired.
  ///
  /// In hu, this message translates to:
  /// **'LEJÁRT'**
  String get calibrationStatusExpired;

  /// No description provided for @calibrationStatusUnknown.
  ///
  /// In hu, this message translates to:
  /// **'Nincs adat'**
  String get calibrationStatusUnknown;

  /// No description provided for @calibrationExpiredWarning.
  ///
  /// In hu, this message translates to:
  /// **'Figyelem: a kiválasztott műszer hitelesítése/kalibrálása lejárt. Érvényes eddig:'**
  String get calibrationExpiredWarning;

  /// No description provided for @calibrationSoonWarning.
  ///
  /// In hu, this message translates to:
  /// **'Figyelem: a kiválasztott műszer hitelesítése/kalibrálása hamarosan lejár. Érvényes eddig:'**
  String get calibrationSoonWarning;

  /// No description provided for @calibrationUnknownWarning.
  ///
  /// In hu, this message translates to:
  /// **'A kiválasztott műszernél nincs hitelesítési/kalibrálási adat.'**
  String get calibrationUnknownWarning;

  /// No description provided for @calibrationSaveAnywayTitle.
  ///
  /// In hu, this message translates to:
  /// **'Lejárt hitelesítés/kalibrálás'**
  String get calibrationSaveAnywayTitle;

  /// No description provided for @calibrationSaveAnywayBody.
  ///
  /// In hu, this message translates to:
  /// **'A mérés lejárt hitelesítésű/kalibrálású műszerrel készült, a jegyzőkönyvben ez jelölve lesz. Mented?'**
  String get calibrationSaveAnywayBody;

  /// No description provided for @calibrationSaveAnywayConfirm.
  ///
  /// In hu, this message translates to:
  /// **'Mentés mégis'**
  String get calibrationSaveAnywayConfirm;

  /// No description provided for @calibrationValidUntilBeforeError.
  ///
  /// In hu, this message translates to:
  /// **'Az érvényesség nem lehet az elvégzés előtt'**
  String get calibrationValidUntilBeforeError;

  /// No description provided for @csvHeaderInstrumentCalibration.
  ///
  /// In hu, this message translates to:
  /// **'Műszer hitelesítése/kalibrálása'**
  String get csvHeaderInstrumentCalibration;

  /// No description provided for @personPhoneLabel.
  ///
  /// In hu, this message translates to:
  /// **'Telefonszám'**
  String get personPhoneLabel;

  /// No description provided for @personEmailLabel.
  ///
  /// In hu, this message translates to:
  /// **'E-mail cím'**
  String get personEmailLabel;

  /// No description provided for @personAddEmail.
  ///
  /// In hu, this message translates to:
  /// **'E-mail cím hozzáadása'**
  String get personAddEmail;

  /// No description provided for @personRemoveEmail.
  ///
  /// In hu, this message translates to:
  /// **'E-mail törlése'**
  String get personRemoveEmail;

  /// No description provided for @personEmailInvalidError.
  ///
  /// In hu, this message translates to:
  /// **'Érvénytelen e-mail cím'**
  String get personEmailInvalidError;

  /// No description provided for @personCertificatesTitle.
  ///
  /// In hu, this message translates to:
  /// **'Bizonyítványok'**
  String get personCertificatesTitle;

  /// No description provided for @personCertificateAdd.
  ///
  /// In hu, this message translates to:
  /// **'Bizonyítvány hozzáadása'**
  String get personCertificateAdd;

  /// No description provided for @personCertificateDialogTitle.
  ///
  /// In hu, this message translates to:
  /// **'Bizonyítvány'**
  String get personCertificateDialogTitle;

  /// No description provided for @personCertificateNameLabel.
  ///
  /// In hu, this message translates to:
  /// **'Megnevezés (pl. sugárvédelmi vizsga)'**
  String get personCertificateNameLabel;

  /// No description provided for @personCertificateNumberLabel.
  ///
  /// In hu, this message translates to:
  /// **'Bizonyítvány száma'**
  String get personCertificateNumberLabel;

  /// No description provided for @personCertificateIssuerLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kiállító'**
  String get personCertificateIssuerLabel;

  /// No description provided for @personCertificateIssuedLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kiállítás dátuma'**
  String get personCertificateIssuedLabel;

  /// No description provided for @personCertificateNameRequired.
  ///
  /// In hu, this message translates to:
  /// **'Add meg a bizonyítvány megnevezését'**
  String get personCertificateNameRequired;

  /// No description provided for @personCertificateValidBeforeError.
  ///
  /// In hu, this message translates to:
  /// **'Az érvényesség nem lehet a kiállítás előtt'**
  String get personCertificateValidBeforeError;

  /// No description provided for @personCertificatesEmpty.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs bizonyítvány.'**
  String get personCertificatesEmpty;

  /// No description provided for @sourceCertificateTitle.
  ///
  /// In hu, this message translates to:
  /// **'Műbizonylat'**
  String get sourceCertificateTitle;

  /// No description provided for @sourceCertificateAttach.
  ///
  /// In hu, this message translates to:
  /// **'Műbizonylat csatolása'**
  String get sourceCertificateAttach;

  /// No description provided for @sourceCertificateEmpty.
  ///
  /// In hu, this message translates to:
  /// **'Nincs csatolt műbizonylat.'**
  String get sourceCertificateEmpty;

  /// No description provided for @companyDocumentsTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Cég dokumentumai és engedélyei'**
  String get companyDocumentsTooltip;

  /// No description provided for @companyDocumentNew.
  ///
  /// In hu, this message translates to:
  /// **'Új dokumentum'**
  String get companyDocumentNew;

  /// No description provided for @companyDocumentEdit.
  ///
  /// In hu, this message translates to:
  /// **'Dokumentum szerkesztése'**
  String get companyDocumentEdit;

  /// No description provided for @companyDocumentTitleLabel.
  ///
  /// In hu, this message translates to:
  /// **'Dokumentum megnevezése'**
  String get companyDocumentTitleLabel;

  /// No description provided for @companyDocumentIdentifierLabel.
  ///
  /// In hu, this message translates to:
  /// **'Azonosító (iktatószám, engedélyszám)'**
  String get companyDocumentIdentifierLabel;

  /// No description provided for @companyDocumentIssuerLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kiadó / hatóság'**
  String get companyDocumentIssuerLabel;

  /// No description provided for @companyDocumentIssuedLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kiadás vagy hatályba lépés dátuma'**
  String get companyDocumentIssuedLabel;

  /// No description provided for @companyDocumentValidUntilLabel.
  ///
  /// In hu, this message translates to:
  /// **'Érvényes / felülvizsgálandó eddig'**
  String get companyDocumentValidUntilLabel;

  /// No description provided for @companyDocumentFilesTitle.
  ///
  /// In hu, this message translates to:
  /// **'Csatolt fájlok'**
  String get companyDocumentFilesTitle;

  /// No description provided for @companyDocumentAttach.
  ///
  /// In hu, this message translates to:
  /// **'Fájl csatolása'**
  String get companyDocumentAttach;

  /// No description provided for @companyDocumentsEmpty.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs dokumentum.'**
  String get companyDocumentsEmpty;

  /// No description provided for @companyDocumentDeleteTitle.
  ///
  /// In hu, this message translates to:
  /// **'Dokumentum törlése'**
  String get companyDocumentDeleteTitle;

  /// No description provided for @companyDocumentDeleteConfirm.
  ///
  /// In hu, this message translates to:
  /// **'Biztosan törlöd ezt a dokumentumot?'**
  String get companyDocumentDeleteConfirm;

  /// No description provided for @companyDocSuggestionsLabel.
  ///
  /// In hu, this message translates to:
  /// **'Gyakori dokumentumok'**
  String get companyDocSuggestionsLabel;

  /// No description provided for @companyDocSuggestRadiationPolicy.
  ///
  /// In hu, this message translates to:
  /// **'Munkahelyi Sugárvédelmi Szabályzat'**
  String get companyDocSuggestRadiationPolicy;

  /// No description provided for @companyDocSuggestRadiationDescription.
  ///
  /// In hu, this message translates to:
  /// **'Sugárvédelmi Leírás'**
  String get companyDocSuggestRadiationDescription;

  /// No description provided for @companyDocSuggestPhysicalProtection.
  ///
  /// In hu, this message translates to:
  /// **'Fizikai Védelmi Terv'**
  String get companyDocSuggestPhysicalProtection;

  /// No description provided for @companyDocSuggestEmergencyPlan.
  ///
  /// In hu, this message translates to:
  /// **'Balesetelhárítási Intézkedési Terv'**
  String get companyDocSuggestEmergencyPlan;

  /// No description provided for @companyDocSuggestOfficialLicense.
  ///
  /// In hu, this message translates to:
  /// **'Hatósági engedély'**
  String get companyDocSuggestOfficialLicense;

  /// No description provided for @nuclideEditButton.
  ///
  /// In hu, this message translates to:
  /// **'Nuklidok módosítása'**
  String get nuclideEditButton;

  /// No description provided for @languageSectionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Nyelv'**
  String get languageSectionTitle;

  /// No description provided for @languageSystemOption.
  ///
  /// In hu, this message translates to:
  /// **'Telefon nyelve'**
  String get languageSystemOption;

  /// No description provided for @settingsTitle.
  ///
  /// In hu, this message translates to:
  /// **'Beállítások'**
  String get settingsTitle;

  /// No description provided for @appearanceSectionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Megjelenés'**
  String get appearanceSectionTitle;

  /// No description provided for @autoLogChartPointsLabel.
  ///
  /// In hu, this message translates to:
  /// **'Automatikus mérés: diagram pontjai'**
  String get autoLogChartPointsLabel;

  /// No description provided for @autoLogChartPointsHint.
  ///
  /// In hu, this message translates to:
  /// **'Az idődiagram legfeljebb ennyi legutóbbi mintát mutat.'**
  String get autoLogChartPointsHint;

  /// No description provided for @autoLogChartPointsAll.
  ///
  /// In hu, this message translates to:
  /// **'Mind'**
  String get autoLogChartPointsAll;

  /// No description provided for @autoLogChartSourceLabel.
  ///
  /// In hu, this message translates to:
  /// **'Diagram csatornája'**
  String get autoLogChartSourceLabel;

  /// No description provided for @autoLogChartResetTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Diagram újraindítása'**
  String get autoLogChartResetTooltip;

  /// No description provided for @themeLight.
  ///
  /// In hu, this message translates to:
  /// **'Világos'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In hu, this message translates to:
  /// **'Sötét'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In hu, this message translates to:
  /// **'Rendszer'**
  String get themeSystem;

  /// No description provided for @alertThresholdExplanation.
  ///
  /// In hu, this message translates to:
  /// **'A figyelmeztetési szint felett az automatikus mérés kijelzője és oszlopai sárgára váltanak. A riasztási szint felett pirosra váltanak, és mérési pont rögzítésekor az app hangjelzéssel és felugró üzenettel figyelmeztet. Üresen hagyva az adott szint nincs használatban.'**
  String get alertThresholdExplanation;

  /// No description provided for @noThresholdSetHint.
  ///
  /// In hu, this message translates to:
  /// **'Nincs küszöb beállítva'**
  String get noThresholdSetHint;

  /// No description provided for @saveButton.
  ///
  /// In hu, this message translates to:
  /// **'Mentés'**
  String get saveButton;

  /// No description provided for @settingsSavedMessage.
  ///
  /// In hu, this message translates to:
  /// **'Beállítások mentve.'**
  String get settingsSavedMessage;

  /// No description provided for @measurementTypeDoseRate.
  ///
  /// In hu, this message translates to:
  /// **'Dózisteljesítmény'**
  String get measurementTypeDoseRate;

  /// No description provided for @measurementTypeSurfaceContamination.
  ///
  /// In hu, this message translates to:
  /// **'Felületi szennyezettség'**
  String get measurementTypeSurfaceContamination;

  /// No description provided for @measurementTypeCps.
  ///
  /// In hu, this message translates to:
  /// **'Beütésszám (cps)'**
  String get measurementTypeCps;

  /// No description provided for @measurementTypeNeutronCps.
  ///
  /// In hu, this message translates to:
  /// **'Neutron beütésszám (cps)'**
  String get measurementTypeNeutronCps;

  /// No description provided for @measurementTypeSample.
  ///
  /// In hu, this message translates to:
  /// **'Mintavétel'**
  String get measurementTypeSample;

  /// No description provided for @instrumentDeleteTitle.
  ///
  /// In hu, this message translates to:
  /// **'Műszer törlése'**
  String get instrumentDeleteTitle;

  /// No description provided for @instrumentDeleteConfirm.
  ///
  /// In hu, this message translates to:
  /// **'\"{name}\" törlése? A hozzá tartozó korábbi mérések megmaradnak, csak a műszer-hivatkozás törlődik róluk.'**
  String instrumentDeleteConfirm(String name);

  /// No description provided for @deleteButton.
  ///
  /// In hu, this message translates to:
  /// **'Törlés'**
  String get deleteButton;

  /// No description provided for @noInstrumentsYet.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs felvéve műszer. Adj hozzá egyet a + gombbal.'**
  String get noInstrumentsYet;

  /// No description provided for @noCalibrationData.
  ///
  /// In hu, this message translates to:
  /// **'Nincs kalibrációs adat'**
  String get noCalibrationData;

  /// No description provided for @nextCalibrationOn.
  ///
  /// In hu, this message translates to:
  /// **'Következő kalibráció: {date}'**
  String nextCalibrationOn(String date);

  /// No description provided for @noSerialNumber.
  ///
  /// In hu, this message translates to:
  /// **'sorozatszám nélkül'**
  String get noSerialNumber;

  /// No description provided for @newInstrumentButton.
  ///
  /// In hu, this message translates to:
  /// **'Új műszer'**
  String get newInstrumentButton;

  /// No description provided for @editInstrumentTitle.
  ///
  /// In hu, this message translates to:
  /// **'Műszer szerkesztése'**
  String get editInstrumentTitle;

  /// No description provided for @instrumentNameLabel.
  ///
  /// In hu, this message translates to:
  /// **'Műszer neve / típusa'**
  String get instrumentNameLabel;

  /// No description provided for @requiredFieldError.
  ///
  /// In hu, this message translates to:
  /// **'Kötelező'**
  String get requiredFieldError;

  /// No description provided for @serialNumberLabel.
  ///
  /// In hu, this message translates to:
  /// **'Sorozatszám'**
  String get serialNumberLabel;

  /// No description provided for @nextCalibrationLabel.
  ///
  /// In hu, this message translates to:
  /// **'Következő kalibráció dátuma'**
  String get nextCalibrationLabel;

  /// No description provided for @notSetLabel.
  ///
  /// In hu, this message translates to:
  /// **'Nincs megadva'**
  String get notSetLabel;

  /// No description provided for @calibrationFactorLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kalibrációs tényező'**
  String get calibrationFactorLabel;

  /// No description provided for @modbusConnectedLabel.
  ///
  /// In hu, this message translates to:
  /// **'WiFi Modbus/TCP-n elérhető'**
  String get modbusConnectedLabel;

  /// No description provided for @modbusHostLabel.
  ///
  /// In hu, this message translates to:
  /// **'IP cím / host'**
  String get modbusHostLabel;

  /// No description provided for @modbusPortLabel.
  ///
  /// In hu, this message translates to:
  /// **'Port (pl. 502)'**
  String get modbusPortLabel;

  /// No description provided for @modbusUnitIdLabel.
  ///
  /// In hu, this message translates to:
  /// **'Modbus Unit ID (slave cím)'**
  String get modbusUnitIdLabel;

  /// No description provided for @modbusRegisterAddressLabel.
  ///
  /// In hu, this message translates to:
  /// **'Regiszter cím (pl. 294)'**
  String get modbusRegisterAddressLabel;

  /// No description provided for @modbusRegisterAddressHelper.
  ///
  /// In hu, this message translates to:
  /// **'A mért érték (float32) kezdő holding regisztere'**
  String get modbusRegisterAddressHelper;

  /// No description provided for @modbusGpsEnabledLabel.
  ///
  /// In hu, this message translates to:
  /// **'GPS pozíció olvasása Modbuson'**
  String get modbusGpsEnabledLabel;

  /// No description provided for @modbusGpsLatAddressLabel.
  ///
  /// In hu, this message translates to:
  /// **'Szélesség regiszter (float32, alap: 426)'**
  String get modbusGpsLatAddressLabel;

  /// No description provided for @modbusGpsLonAddressLabel.
  ///
  /// In hu, this message translates to:
  /// **'Hosszúság regiszter (float32, alap: 428)'**
  String get modbusGpsLonAddressLabel;

  /// No description provided for @pickPositionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Pozíció kiválasztása'**
  String get pickPositionTitle;

  /// No description provided for @confirmPositionButton.
  ///
  /// In hu, this message translates to:
  /// **'Pozíció megerősítése'**
  String get confirmPositionButton;

  /// No description provided for @isotopeCalculatorTitle.
  ///
  /// In hu, this message translates to:
  /// **'Izotóp kalkulátor'**
  String get isotopeCalculatorTitle;

  /// No description provided for @gammaConstantsDisclaimer.
  ///
  /// In hu, this message translates to:
  /// **'A Γ-állandók tájékoztató referenciaértékek. Hatósági jegyzőkönyvhöz ellenőrizd őket hiteles forrásból, mielőtt dokumentálod az eredményt.'**
  String get gammaConstantsDisclaimer;

  /// No description provided for @isotopeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Izotóp'**
  String get isotopeLabel;

  /// No description provided for @modeDoseFromActivity.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitásból\ndózisteljesítmény'**
  String get modeDoseFromActivity;

  /// No description provided for @modeActivityFromDose.
  ///
  /// In hu, this message translates to:
  /// **'Dózisteljesítményből\naktivitás'**
  String get modeActivityFromDose;

  /// No description provided for @distanceFromSourceLabel.
  ///
  /// In hu, this message translates to:
  /// **'Távolság a forrástól (m)'**
  String get distanceFromSourceLabel;

  /// No description provided for @activityLabel.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás (MBq)'**
  String get activityLabel;

  /// No description provided for @measuredDoseRateLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mért dózisteljesítmény (µSv/h)'**
  String get measuredDoseRateLabel;

  /// No description provided for @calculateButton.
  ///
  /// In hu, this message translates to:
  /// **'Számítás'**
  String get calculateButton;

  /// No description provided for @invalidDistanceError.
  ///
  /// In hu, this message translates to:
  /// **'Adj meg egy érvényes, pozitív távolságot (m).'**
  String get invalidDistanceError;

  /// No description provided for @invalidActivityError.
  ///
  /// In hu, this message translates to:
  /// **'Adj meg egy érvényes aktivitást (MBq).'**
  String get invalidActivityError;

  /// No description provided for @invalidDoseRateError.
  ///
  /// In hu, this message translates to:
  /// **'Adj meg egy érvényes dózisteljesítményt (µSv/h).'**
  String get invalidDoseRateError;

  /// No description provided for @calculationErrorMessage.
  ///
  /// In hu, this message translates to:
  /// **'Számítási hiba: {error}'**
  String calculationErrorMessage(String error);

  /// No description provided for @calculatedDoseRateResult.
  ///
  /// In hu, this message translates to:
  /// **'Számított dózisteljesítmény: {uSvH} µSv/h\n({nSvH} nSv/h)'**
  String calculatedDoseRateResult(String uSvH, String nSvH);

  /// No description provided for @calculatedActivityResult.
  ///
  /// In hu, this message translates to:
  /// **'Számított aktivitás: {mbq} MBq\n({gbq} GBq)'**
  String calculatedActivityResult(String mbq, String gbq);

  /// No description provided for @distanceToolTitle.
  ///
  /// In hu, this message translates to:
  /// **'Távolságmérés'**
  String get distanceToolTitle;

  /// No description provided for @locationServiceDisabledError.
  ///
  /// In hu, this message translates to:
  /// **'A helyszolgáltatás ki van kapcsolva.'**
  String get locationServiceDisabledError;

  /// No description provided for @locationPermissionDeniedError.
  ///
  /// In hu, this message translates to:
  /// **'Helymeghatározási jogosultság megtagadva.'**
  String get locationPermissionDeniedError;

  /// No description provided for @gpsErrorMessage.
  ///
  /// In hu, this message translates to:
  /// **'GPS hiba: {error}'**
  String gpsErrorMessage(String error);

  /// No description provided for @selectTargetFirstError.
  ///
  /// In hu, this message translates to:
  /// **'Előbb válaszd ki a célpontot.'**
  String get selectTargetFirstError;

  /// No description provided for @noGpsPositionError.
  ///
  /// In hu, this message translates to:
  /// **'Nincs GPS pozíció. Frissítsd, vagy válassz kiindulópontot.'**
  String get noGpsPositionError;

  /// No description provided for @selectStartPointError.
  ///
  /// In hu, this message translates to:
  /// **'Válassz kiindulópontot.'**
  String get selectStartPointError;

  /// No description provided for @selectTargetPointError.
  ///
  /// In hu, this message translates to:
  /// **'Válaszd ki a célpontot.'**
  String get selectTargetPointError;

  /// No description provided for @startFromCurrentPositionLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kiindulópont: jelenlegi pozícióm'**
  String get startFromCurrentPositionLabel;

  /// No description provided for @noPositionFetchedYet.
  ///
  /// In hu, this message translates to:
  /// **'Nincs lekérve'**
  String get noPositionFetchedYet;

  /// No description provided for @refreshGpsButton.
  ///
  /// In hu, this message translates to:
  /// **'GPS frissítése'**
  String get refreshGpsButton;

  /// No description provided for @startPointLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kiindulópont'**
  String get startPointLabel;

  /// No description provided for @targetPointLabel.
  ///
  /// In hu, this message translates to:
  /// **'Célpont'**
  String get targetPointLabel;

  /// No description provided for @liveTrackingLabel.
  ///
  /// In hu, this message translates to:
  /// **'Élő követés'**
  String get liveTrackingLabel;

  /// No description provided for @liveTrackingSubtitle.
  ///
  /// In hu, this message translates to:
  /// **'Folyamatosan frissíti a távolságot és az irányt séta közben.'**
  String get liveTrackingSubtitle;

  /// No description provided for @calculateDistanceButton.
  ///
  /// In hu, this message translates to:
  /// **'Kiszámítás'**
  String get calculateDistanceButton;

  /// No description provided for @liveTrackingRunningHint.
  ///
  /// In hu, this message translates to:
  /// **'Élő követés fut — sétálj a nyíl irányába.'**
  String get liveTrackingRunningHint;

  /// No description provided for @sourceSearchTitle.
  ///
  /// In hu, this message translates to:
  /// **'Forráskereső'**
  String get sourceSearchTitle;

  /// No description provided for @measurementTypeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mérés típusa'**
  String get measurementTypeLabel;

  /// No description provided for @pointsRecordedForType.
  ///
  /// In hu, this message translates to:
  /// **'{count} rögzített pont ehhez a típushoz ezen a felmérésen belül.'**
  String pointsRecordedForType(int count);

  /// No description provided for @lowConfidenceWarning.
  ///
  /// In hu, this message translates to:
  /// **'Kevés pont (< 4) — a becslés bizonytalan, vegyél fel több mérést a keresési terület más-más pontjain.'**
  String get lowConfidenceWarning;

  /// No description provided for @gradientEstimateLabel.
  ///
  /// In hu, this message translates to:
  /// **'Becsült gradiens: {value} {unit}/m'**
  String gradientEstimateLabel(String value, String unit);

  /// No description provided for @directionEstimateHint.
  ///
  /// In hu, this message translates to:
  /// **'Erre nő a mért érték a becslés szerint.'**
  String get directionEstimateHint;

  /// No description provided for @sourceSearchDisclaimer.
  ///
  /// In hu, this message translates to:
  /// **'A javasolt irány egyszerű lineáris gradiens-becslésen alapul a felmérésen belül eddig rögzített pontokból. Zajos terepi adatoknál, kevés pontnál, vagy ha a valódi forrás a mért terület méretéhez képest messze van, pontatlan lehet. Csak tájékoztató jellegű, nem helyettesíti a szakmai megítélést.'**
  String get sourceSearchDisclaimer;

  /// No description provided for @newMeasurementButton.
  ///
  /// In hu, this message translates to:
  /// **'Új mérés felvétele'**
  String get newMeasurementButton;

  /// No description provided for @mapTitle.
  ///
  /// In hu, this message translates to:
  /// **'Térkép'**
  String get mapTitle;

  /// No description provided for @noPointsRecordedYet.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs rögzített mérési pont.'**
  String get noPointsRecordedYet;

  /// No description provided for @saveScreenshotTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Képernyőkép mentése a jegyzőkönyvhöz'**
  String get saveScreenshotTooltip;

  /// No description provided for @screenshotSavedMessage.
  ///
  /// In hu, this message translates to:
  /// **'Térkép elmentve — a jegyzőkönyv exportálásakor csatolva lesz.'**
  String get screenshotSavedMessage;

  /// No description provided for @screenshotErrorMessage.
  ///
  /// In hu, this message translates to:
  /// **'Képernyőkép hiba: {error}'**
  String screenshotErrorMessage(String error);

  /// No description provided for @valueLabel.
  ///
  /// In hu, this message translates to:
  /// **'Érték: {value} {unit}'**
  String valueLabel(String value, String unit);

  /// No description provided for @distanceFromSourceValue.
  ///
  /// In hu, this message translates to:
  /// **'Táv. forrástól: {value} m'**
  String distanceFromSourceValue(String value);

  /// No description provided for @timestampLabel.
  ///
  /// In hu, this message translates to:
  /// **'Időpont: {value}'**
  String timestampLabel(String value);

  /// No description provided for @sourcePositionLabel.
  ///
  /// In hu, this message translates to:
  /// **'Forrás pozíció'**
  String get sourcePositionLabel;

  /// No description provided for @editButton.
  ///
  /// In hu, this message translates to:
  /// **'Szerkesztés'**
  String get editButton;

  /// No description provided for @closeSurveyTitle.
  ///
  /// In hu, this message translates to:
  /// **'Felmérés lezárása'**
  String get closeSurveyTitle;

  /// No description provided for @closeSurveyConfirm.
  ///
  /// In hu, this message translates to:
  /// **'Lezárás után a jegyzőkönyv a mai dátumot fogja mutatni befejezési időpontként. A pontokat ez nem zárolja, később is szerkesztheted őket.'**
  String get closeSurveyConfirm;

  /// No description provided for @closeSurveyButton.
  ///
  /// In hu, this message translates to:
  /// **'Lezárás'**
  String get closeSurveyButton;

  /// No description provided for @surveyClosedMessage.
  ///
  /// In hu, this message translates to:
  /// **'Felmérés lezárva.'**
  String get surveyClosedMessage;

  /// No description provided for @listScreenshotSavedMessage.
  ///
  /// In hu, this message translates to:
  /// **'Lista képernyőkép elmentve — a jegyzőkönyv exportálásakor csatolva lesz.'**
  String get listScreenshotSavedMessage;

  /// No description provided for @exportErrorMessage.
  ///
  /// In hu, this message translates to:
  /// **'Export hiba: {error}'**
  String exportErrorMessage(String error);

  /// No description provided for @importErrorMessage.
  ///
  /// In hu, this message translates to:
  /// **'Import hiba: {error}'**
  String importErrorMessage(String error);

  /// No description provided for @protocolShareSubject.
  ///
  /// In hu, this message translates to:
  /// **'Jegyzőkönyv – {title}'**
  String protocolShareSubject(String title);

  /// No description provided for @dataExportSubject.
  ///
  /// In hu, this message translates to:
  /// **'Mérési pontok (adat) – {title}'**
  String dataExportSubject(String title);

  /// No description provided for @csvExportSubject.
  ///
  /// In hu, this message translates to:
  /// **'Mérési pontok (CSV) – {title}'**
  String csvExportSubject(String title);

  /// No description provided for @importDoneTitle.
  ///
  /// In hu, this message translates to:
  /// **'Importálás kész'**
  String get importDoneTitle;

  /// No description provided for @importedPointsMessage.
  ///
  /// In hu, this message translates to:
  /// **'{points} pont importálva.\n{instruments} új műszer létrehozva.\n{sources} új sugárforrás létrehozva.'**
  String importedPointsMessage(int points, int instruments, int sources);

  /// No description provided for @okButton.
  ///
  /// In hu, this message translates to:
  /// **'Rendben'**
  String get okButton;

  /// No description provided for @toolsTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Eszközök'**
  String get toolsTooltip;

  /// No description provided for @autoLogMenuItem.
  ///
  /// In hu, this message translates to:
  /// **'Automatikus mérés'**
  String get autoLogMenuItem;

  /// No description provided for @captureListScreenshotMenuItem.
  ///
  /// In hu, this message translates to:
  /// **'Lista képernyőkép mentése'**
  String get captureListScreenshotMenuItem;

  /// No description provided for @protocolFormatTitle.
  ///
  /// In hu, this message translates to:
  /// **'Jegyzőkönyv formátuma'**
  String get protocolFormatTitle;

  /// No description provided for @protocolFormatWord.
  ///
  /// In hu, this message translates to:
  /// **'Word (.docx)'**
  String get protocolFormatWord;

  /// No description provided for @protocolFormatPdf.
  ///
  /// In hu, this message translates to:
  /// **'PDF'**
  String get protocolFormatPdf;

  /// No description provided for @protocolIncludeImages.
  ///
  /// In hu, this message translates to:
  /// **'Képek a jegyzőkönyvben'**
  String get protocolIncludeImages;

  /// No description provided for @protocolShrinkImages.
  ///
  /// In hu, this message translates to:
  /// **'Képek kicsinyítése (max. 1600 px)'**
  String get protocolShrinkImages;

  /// No description provided for @protocolAutoRotate.
  ///
  /// In hu, this message translates to:
  /// **'Automatikus forgatás (EXIF)'**
  String get protocolAutoRotate;

  /// No description provided for @pointCopyTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Másolat: új mérés ugyanezen a helyen'**
  String get pointCopyTooltip;

  /// No description provided for @pointGroupLabel.
  ///
  /// In hu, this message translates to:
  /// **'{index}/{total} mérés'**
  String pointGroupLabel(String index, String total);

  /// No description provided for @sessionDoseLabel.
  ///
  /// In hu, this message translates to:
  /// **'Felmérési dózis'**
  String get sessionDoseLabel;

  /// No description provided for @dosimeterDoseLabel.
  ///
  /// In hu, this message translates to:
  /// **'Doziméter'**
  String get dosimeterDoseLabel;

  /// No description provided for @dosimeterValueLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kiértékelt dózis'**
  String get dosimeterValueLabel;

  /// No description provided for @includeInAnnualLabel.
  ///
  /// In hu, this message translates to:
  /// **'Beszámít az éves dózisba'**
  String get includeInAnnualLabel;

  /// No description provided for @notCountedInAnnualLabel.
  ///
  /// In hu, this message translates to:
  /// **'nem számít az éves dózisba'**
  String get notCountedInAnnualLabel;

  /// No description provided for @calcDoseFromPointsButton.
  ///
  /// In hu, this message translates to:
  /// **'Számítás a pontokból'**
  String get calcDoseFromPointsButton;

  /// No description provided for @calcDoseNeedTwoPoints.
  ///
  /// In hu, this message translates to:
  /// **'Legalább 2 dózisteljesítmény-pont kell a számításhoz.'**
  String get calcDoseNeedTwoPoints;

  /// No description provided for @calcDoseResultInfo.
  ///
  /// In hu, this message translates to:
  /// **'{count} pontból számítva (lineáris interpoláció)'**
  String calcDoseResultInfo(int count);

  /// No description provided for @dosimetersButton.
  ///
  /// In hu, this message translates to:
  /// **'Doziméterek'**
  String get dosimetersButton;

  /// No description provided for @addDosimeterButton.
  ///
  /// In hu, this message translates to:
  /// **'Doziméter hozzáadása'**
  String get addDosimeterButton;

  /// No description provided for @dosimeterKindEpdGamma.
  ///
  /// In hu, this message translates to:
  /// **'EPD gamma (elektronikus)'**
  String get dosimeterKindEpdGamma;

  /// No description provided for @dosimeterKindEpdNeutron.
  ///
  /// In hu, this message translates to:
  /// **'EPD neutron (elektronikus)'**
  String get dosimeterKindEpdNeutron;

  /// No description provided for @dosimeterKindTlOfficial.
  ///
  /// In hu, this message translates to:
  /// **'TL/OSL passzív (hivatalos)'**
  String get dosimeterKindTlOfficial;

  /// No description provided for @dosimeterKindTlWorkplace.
  ///
  /// In hu, this message translates to:
  /// **'TL/OSL passzív (munkahelyi)'**
  String get dosimeterKindTlWorkplace;

  /// No description provided for @dosimeterTypeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Típus'**
  String get dosimeterTypeLabel;

  /// No description provided for @dosimeterIdentifierLabel.
  ///
  /// In hu, this message translates to:
  /// **'Azonosító'**
  String get dosimeterIdentifierLabel;

  /// No description provided for @dosimeterPersonLabel.
  ///
  /// In hu, this message translates to:
  /// **'Viselője'**
  String get dosimeterPersonLabel;

  /// No description provided for @dosimeterNobody.
  ///
  /// In hu, this message translates to:
  /// **'Nincs hozzárendelve'**
  String get dosimeterNobody;

  /// No description provided for @dosimeterStartLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kezdő állás'**
  String get dosimeterStartLabel;

  /// No description provided for @dosimeterEndLabel.
  ///
  /// In hu, this message translates to:
  /// **'Záró állás'**
  String get dosimeterEndLabel;

  /// No description provided for @dosimeterEndBeforeStartError.
  ///
  /// In hu, this message translates to:
  /// **'A záró állás nem lehet kisebb a kezdőnél.'**
  String get dosimeterEndBeforeStartError;

  /// No description provided for @noDosimetersYet.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs doziméter ennél a felmérésnél.'**
  String get noDosimetersYet;

  /// No description provided for @dosimeterEditTitle.
  ///
  /// In hu, this message translates to:
  /// **'Doziméter'**
  String get dosimeterEditTitle;

  /// No description provided for @dosimeterNoReading.
  ///
  /// In hu, this message translates to:
  /// **'nincs adat'**
  String get dosimeterNoReading;

  /// No description provided for @dosimeterDeleteTitle.
  ///
  /// In hu, this message translates to:
  /// **'Doziméter törlése'**
  String get dosimeterDeleteTitle;

  /// No description provided for @dosimeterDeleteMessage.
  ///
  /// In hu, this message translates to:
  /// **'Biztosan törlöd ezt a doziméter-bejegyzést?'**
  String get dosimeterDeleteMessage;

  /// No description provided for @exportProtocolMenuItem.
  ///
  /// In hu, this message translates to:
  /// **'Jegyzőkönyv exportálása'**
  String get exportProtocolMenuItem;

  /// No description provided for @exportJsonMenuItem.
  ///
  /// In hu, this message translates to:
  /// **'Pontok exportálása (adat, ZIP)'**
  String get exportJsonMenuItem;

  /// No description provided for @exportCsvMenuItem.
  ///
  /// In hu, this message translates to:
  /// **'Pontok exportálása (táblázat, CSV)'**
  String get exportCsvMenuItem;

  /// No description provided for @importJsonMenuItem.
  ///
  /// In hu, this message translates to:
  /// **'Pontok importálása (ZIP / JSON)'**
  String get importJsonMenuItem;

  /// No description provided for @newPointButton.
  ///
  /// In hu, this message translates to:
  /// **'Új pont'**
  String get newPointButton;

  /// No description provided for @sampleTakenListLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mintavétel · {date}'**
  String sampleTakenListLabel(String date);

  /// No description provided for @unknownModbusError.
  ///
  /// In hu, this message translates to:
  /// **'Ismeretlen Modbus hiba.'**
  String get unknownModbusError;

  /// No description provided for @noValidPositionError.
  ///
  /// In hu, this message translates to:
  /// **'Nincs érvényes pozíció megadva.'**
  String get noValidPositionError;

  /// No description provided for @thresholdExceededTitle.
  ///
  /// In hu, this message translates to:
  /// **'Riasztási küszöb túllépve'**
  String get thresholdExceededTitle;

  /// No description provided for @thresholdExceededMessage.
  ///
  /// In hu, this message translates to:
  /// **'A mért érték ({value} {unit}) eléri vagy meghaladja a(z) {type} típushoz beállított küszöböt ({threshold} {unit}).'**
  String thresholdExceededMessage(
    String value,
    String unit,
    String type,
    String threshold,
  );

  /// No description provided for @newPointTitle.
  ///
  /// In hu, this message translates to:
  /// **'Új mérési pont'**
  String get newPointTitle;

  /// No description provided for @editPointTitle.
  ///
  /// In hu, this message translates to:
  /// **'Pont szerkesztése'**
  String get editPointTitle;

  /// No description provided for @locationLabelFieldLabel.
  ///
  /// In hu, this message translates to:
  /// **'Helyszín megnevezése'**
  String get locationLabelFieldLabel;

  /// No description provided for @measuredValueLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mért érték'**
  String get measuredValueLabel;

  /// No description provided for @numberRequiredError.
  ///
  /// In hu, this message translates to:
  /// **'Számot adj meg'**
  String get numberRequiredError;

  /// No description provided for @unitLabel.
  ///
  /// In hu, this message translates to:
  /// **'Egység'**
  String get unitLabel;

  /// No description provided for @instrumentLabel.
  ///
  /// In hu, this message translates to:
  /// **'Műszer'**
  String get instrumentLabel;

  /// No description provided for @addInstrumentTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Új műszer felvétele'**
  String get addInstrumentTooltip;

  /// No description provided for @queryingLabel.
  ///
  /// In hu, this message translates to:
  /// **'Lekérdezés...'**
  String get queryingLabel;

  /// No description provided for @modbusQueryButton.
  ///
  /// In hu, this message translates to:
  /// **'Modbus lekérdezés ({name})'**
  String modbusQueryButton(String name);

  /// No description provided for @sourcePositionSwitchLabel.
  ///
  /// In hu, this message translates to:
  /// **'Ez a forrás pozíció (max. érték)'**
  String get sourcePositionSwitchLabel;

  /// No description provided for @sampleTakenSwitchLabel.
  ///
  /// In hu, this message translates to:
  /// **'Fizikai mintavétel történt itt'**
  String get sampleTakenSwitchLabel;

  /// No description provided for @sampleContainerLabel.
  ///
  /// In hu, this message translates to:
  /// **'Edény azonosító'**
  String get sampleContainerLabel;

  /// No description provided for @sampleAmountLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mennyiség'**
  String get sampleAmountLabel;

  /// No description provided for @sampleUnitLabel.
  ///
  /// In hu, this message translates to:
  /// **'Egység'**
  String get sampleUnitLabel;

  /// No description provided for @sampleUnitOther.
  ///
  /// In hu, this message translates to:
  /// **'Egyéb'**
  String get sampleUnitOther;

  /// No description provided for @sampleUnitCustomLabel.
  ///
  /// In hu, this message translates to:
  /// **'Egység megnevezése'**
  String get sampleUnitCustomLabel;

  /// No description provided for @sampleAmountInvalid.
  ///
  /// In hu, this message translates to:
  /// **'Számot adj meg (pl. 2,5 vagy 2.5)'**
  String get sampleAmountInvalid;

  /// No description provided for @sampleMethodLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mintavétel módja'**
  String get sampleMethodLabel;

  /// No description provided for @notesLabel.
  ///
  /// In hu, this message translates to:
  /// **'Megjegyzés'**
  String get notesLabel;

  /// No description provided for @takePhotoLabel.
  ///
  /// In hu, this message translates to:
  /// **'Fotó készítése'**
  String get takePhotoLabel;

  /// No description provided for @retakePhotoLabel.
  ///
  /// In hu, this message translates to:
  /// **'Fotó cseréje'**
  String get retakePhotoLabel;

  /// No description provided for @chooseFromGalleryLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kiválasztás a galériából'**
  String get chooseFromGalleryLabel;

  /// No description provided for @positionLabel.
  ///
  /// In hu, this message translates to:
  /// **'Pozíció'**
  String get positionLabel;

  /// No description provided for @latitudeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Szélesség (lat)'**
  String get latitudeLabel;

  /// No description provided for @longitudeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Hosszúság (lon)'**
  String get longitudeLabel;

  /// No description provided for @invalidValueError.
  ///
  /// In hu, this message translates to:
  /// **'Érvénytelen'**
  String get invalidValueError;

  /// No description provided for @liveGpsButton.
  ///
  /// In hu, this message translates to:
  /// **'Élő GPS'**
  String get liveGpsButton;

  /// No description provided for @onMapButton.
  ///
  /// In hu, this message translates to:
  /// **'Térképen'**
  String get onMapButton;

  /// No description provided for @autoLogDisclaimer.
  ///
  /// In hu, this message translates to:
  /// **'A rögzítés csak addig fut, amíg ez a képernyő nyitva van. Ha a telefon kikapcsol vagy másik appra váltasz, a mérés szünetel — visszatéréskor újra kell indítani.'**
  String get autoLogDisclaimer;

  /// No description provided for @noModbusInstrumentMessage.
  ///
  /// In hu, this message translates to:
  /// **'Nincs Modbus/TCP-n elérhető műszer beállítva. Vegyél fel egyet a Műszerek listában (WiFi Modbus/TCP kapcsoló be, IP, Unit ID és regiszter cím kitöltve).'**
  String get noModbusInstrumentMessage;

  /// No description provided for @triggerModeTime.
  ///
  /// In hu, this message translates to:
  /// **'Idő alapú'**
  String get triggerModeTime;

  /// No description provided for @triggerModeDistance.
  ///
  /// In hu, this message translates to:
  /// **'Táv alapú'**
  String get triggerModeDistance;

  /// No description provided for @intervalSecondsLabel.
  ///
  /// In hu, this message translates to:
  /// **'Időköz (másodperc)'**
  String get intervalSecondsLabel;

  /// No description provided for @distanceIntervalLabel.
  ///
  /// In hu, this message translates to:
  /// **'Távolságköz (méter)'**
  String get distanceIntervalLabel;

  /// No description provided for @connectingLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kapcsolódás...'**
  String get connectingLabel;

  /// No description provided for @stopButton.
  ///
  /// In hu, this message translates to:
  /// **'Leállítás'**
  String get stopButton;

  /// No description provided for @loggingRunningLabel.
  ///
  /// In hu, this message translates to:
  /// **'Rögzítés fut...'**
  String get loggingRunningLabel;

  /// No description provided for @loggingStoppedLabel.
  ///
  /// In hu, this message translates to:
  /// **'Rögzítés leállítva'**
  String get loggingStoppedLabel;

  /// No description provided for @capturedPointsLabel.
  ///
  /// In hu, this message translates to:
  /// **'Rögzített pontok: {count}'**
  String capturedPointsLabel(int count);

  /// No description provided for @lastValueLabel.
  ///
  /// In hu, this message translates to:
  /// **'Utolsó érték: {value} {unit}'**
  String lastValueLabel(String value, String unit);

  /// No description provided for @failedReadingsLabel.
  ///
  /// In hu, this message translates to:
  /// **'Sikertelen olvasások: {count}'**
  String failedReadingsLabel(int count);

  /// No description provided for @lastErrorSuffix.
  ///
  /// In hu, this message translates to:
  /// **' (utolsó hiba: {error})'**
  String lastErrorSuffix(String error);

  /// No description provided for @intervalMinError.
  ///
  /// In hu, this message translates to:
  /// **'Az időköznek legalább 1 másodpercnek kell lennie.'**
  String get intervalMinError;

  /// No description provided for @distanceMinError.
  ///
  /// In hu, this message translates to:
  /// **'A távolságnak legalább 1 méternek kell lennie.'**
  String get distanceMinError;

  /// No description provided for @modbusConnectErrorMessage.
  ///
  /// In hu, this message translates to:
  /// **'Modbus kapcsolódási hiba: {error}'**
  String modbusConnectErrorMessage(String error);

  /// No description provided for @csvHeaderSerialNumber.
  ///
  /// In hu, this message translates to:
  /// **'Sorszám'**
  String get csvHeaderSerialNumber;

  /// No description provided for @csvHeaderLocation.
  ///
  /// In hu, this message translates to:
  /// **'Helyszín'**
  String get csvHeaderLocation;

  /// No description provided for @csvHeaderType.
  ///
  /// In hu, this message translates to:
  /// **'Típus'**
  String get csvHeaderType;

  /// No description provided for @csvHeaderValue.
  ///
  /// In hu, this message translates to:
  /// **'Érték'**
  String get csvHeaderValue;

  /// No description provided for @csvHeaderUnit.
  ///
  /// In hu, this message translates to:
  /// **'Egység'**
  String get csvHeaderUnit;

  /// No description provided for @csvHeaderDistanceFromSource.
  ///
  /// In hu, this message translates to:
  /// **'Táv. forrástól'**
  String get csvHeaderDistanceFromSource;

  /// No description provided for @csvHeaderInstrument.
  ///
  /// In hu, this message translates to:
  /// **'Műszer'**
  String get csvHeaderInstrument;

  /// No description provided for @csvHeaderGpsLatitude.
  ///
  /// In hu, this message translates to:
  /// **'GPS szélesség'**
  String get csvHeaderGpsLatitude;

  /// No description provided for @csvHeaderGpsLongitude.
  ///
  /// In hu, this message translates to:
  /// **'GPS hosszúság'**
  String get csvHeaderGpsLongitude;

  /// No description provided for @csvHeaderGpsAccuracy.
  ///
  /// In hu, this message translates to:
  /// **'GPS pontosság'**
  String get csvHeaderGpsAccuracy;

  /// No description provided for @csvHeaderTimestamp.
  ///
  /// In hu, this message translates to:
  /// **'Időpont'**
  String get csvHeaderTimestamp;

  /// No description provided for @csvHeaderSample.
  ///
  /// In hu, this message translates to:
  /// **'Mintavétel'**
  String get csvHeaderSample;

  /// No description provided for @csvHeaderNotes.
  ///
  /// In hu, this message translates to:
  /// **'Megjegyzés'**
  String get csvHeaderNotes;

  /// No description provided for @csvHeaderEstimatedActivity.
  ///
  /// In hu, this message translates to:
  /// **'Becsült aktivitás (mérésből)'**
  String get csvHeaderEstimatedActivity;

  /// No description provided for @csvHeaderAttachedSources.
  ///
  /// In hu, this message translates to:
  /// **'Hozzárendelt forrás(ok)'**
  String get csvHeaderAttachedSources;

  /// No description provided for @csvHeaderCalculatedDoseRate.
  ///
  /// In hu, this message translates to:
  /// **'Számított dózisteljesítmény'**
  String get csvHeaderCalculatedDoseRate;

  /// No description provided for @csvHeaderDoseRateDifference.
  ///
  /// In hu, this message translates to:
  /// **'Eltérés'**
  String get csvHeaderDoseRateDifference;

  /// No description provided for @csvYes.
  ///
  /// In hu, this message translates to:
  /// **'igen'**
  String get csvYes;

  /// No description provided for @csvNo.
  ///
  /// In hu, this message translates to:
  /// **'nem'**
  String get csvNo;

  /// No description provided for @importUnknownTypeWarning.
  ///
  /// In hu, this message translates to:
  /// **'Ismeretlen mérés-típus kihagyva egy ponton.'**
  String get importUnknownTypeWarning;

  /// No description provided for @importMissingGpsWarning.
  ///
  /// In hu, this message translates to:
  /// **'Hiányzó GPS-koordináta miatt kihagyva egy pont.'**
  String get importMissingGpsWarning;

  /// No description provided for @manageSourcesLabel.
  ///
  /// In hu, this message translates to:
  /// **'Radioaktív forrás(ok) kezelése'**
  String get manageSourcesLabel;

  /// No description provided for @sourcesCountLabel.
  ///
  /// In hu, this message translates to:
  /// **'{count} forrás'**
  String sourcesCountLabel(int count);

  /// No description provided for @radiationSourcesTitle.
  ///
  /// In hu, this message translates to:
  /// **'Források'**
  String get radiationSourcesTitle;

  /// No description provided for @newSourceButton.
  ///
  /// In hu, this message translates to:
  /// **'Forrás hozzáadása'**
  String get newSourceButton;

  /// No description provided for @newSourceTitle.
  ///
  /// In hu, this message translates to:
  /// **'Új forrás'**
  String get newSourceTitle;

  /// No description provided for @editSourceTitle.
  ///
  /// In hu, this message translates to:
  /// **'Forrás szerkesztése'**
  String get editSourceTitle;

  /// No description provided for @noSourcesRecordedYet.
  ///
  /// In hu, this message translates to:
  /// **'Ehhez a ponthoz még nincs forrás hozzárendelve.'**
  String get noSourcesRecordedYet;

  /// No description provided for @sourcesTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Források'**
  String get sourcesTooltip;

  /// No description provided for @pointSourcesTitle.
  ///
  /// In hu, this message translates to:
  /// **'Forrás(ok) a ponton'**
  String get pointSourcesTitle;

  /// No description provided for @attachSourceButton.
  ///
  /// In hu, this message translates to:
  /// **'Forrás hozzárendelése'**
  String get attachSourceButton;

  /// No description provided for @pickSourceTitle.
  ///
  /// In hu, this message translates to:
  /// **'Forrás kiválasztása'**
  String get pickSourceTitle;

  /// No description provided for @noSourcesToAttach.
  ///
  /// In hu, this message translates to:
  /// **'Nincs még felvehető forrás — vedd fel előbb a főoldali Források listában.'**
  String get noSourcesToAttach;

  /// No description provided for @noSourcesYet.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs felvéve forrás. Adj hozzá egyet a + gombbal.'**
  String get noSourcesYet;

  /// No description provided for @enterDistanceDialogTitle.
  ///
  /// In hu, this message translates to:
  /// **'Távolság megadása'**
  String get enterDistanceDialogTitle;

  /// No description provided for @detachSourceConfirmTitle.
  ///
  /// In hu, this message translates to:
  /// **'Forrás leválasztása'**
  String get detachSourceConfirmTitle;

  /// No description provided for @detachSourceConfirmMessage.
  ///
  /// In hu, this message translates to:
  /// **'Leválasztod a \"{identifier}\" forrást erről a pontról? A forrás a nyilvántartásban megmarad, csak ez a hozzárendelés törlődik.'**
  String detachSourceConfirmMessage(String identifier);

  /// No description provided for @detachButton.
  ///
  /// In hu, this message translates to:
  /// **'Leválasztás'**
  String get detachButton;

  /// No description provided for @totalCalculatedDoseRateLabel.
  ///
  /// In hu, this message translates to:
  /// **'Források összesített, számított dózisteljesítménye'**
  String get totalCalculatedDoseRateLabel;

  /// No description provided for @sourcesUnknownNuclideSkippedNote.
  ///
  /// In hu, this message translates to:
  /// **'{count} forrás nuklidja ismeretlen — nem szerepel az összegben.'**
  String sourcesUnknownNuclideSkippedNote(int count);

  /// No description provided for @sourceIdentifierLabel.
  ///
  /// In hu, this message translates to:
  /// **'Egyedi azonosító'**
  String get sourceIdentifierLabel;

  /// No description provided for @nuclideLabel.
  ///
  /// In hu, this message translates to:
  /// **'Nuklid'**
  String get nuclideLabel;

  /// No description provided for @customNuclideOption.
  ///
  /// In hu, this message translates to:
  /// **'Egyéb (kézi megadás)'**
  String get customNuclideOption;

  /// No description provided for @customNuclideNameLabel.
  ///
  /// In hu, this message translates to:
  /// **'Nuklid neve'**
  String get customNuclideNameLabel;

  /// No description provided for @activityAtManufactureLabel.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás gyártáskor (MBq)'**
  String get activityAtManufactureLabel;

  /// No description provided for @activityErrorPercentLabel.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás bizonytalansága (±%)'**
  String get activityErrorPercentLabel;

  /// No description provided for @manufactureDateLabel.
  ///
  /// In hu, this message translates to:
  /// **'Gyártás dátuma'**
  String get manufactureDateLabel;

  /// No description provided for @serviceLifeExpiryDateLabel.
  ///
  /// In hu, this message translates to:
  /// **'Szolgálati idő lejárata'**
  String get serviceLifeExpiryDateLabel;

  /// No description provided for @nextInspectionDateLabel.
  ///
  /// In hu, this message translates to:
  /// **'Következő ellenőrzés dátuma'**
  String get nextInspectionDateLabel;

  /// No description provided for @sourceDistanceLabel.
  ///
  /// In hu, this message translates to:
  /// **'Távolság a mérési ponttól (m)'**
  String get sourceDistanceLabel;

  /// No description provided for @asOfDateLabel.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás dátuma (számításhoz)'**
  String get asOfDateLabel;

  /// No description provided for @currentActivityResultLabel.
  ///
  /// In hu, this message translates to:
  /// **'Aktuális aktivitás'**
  String get currentActivityResultLabel;

  /// No description provided for @calculatedDoseRateResultLabel.
  ///
  /// In hu, this message translates to:
  /// **'Számított dózisteljesítmény'**
  String get calculatedDoseRateResultLabel;

  /// No description provided for @measuredDoseRateResultLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mért dózisteljesítmény (a ponton)'**
  String get measuredDoseRateResultLabel;

  /// No description provided for @doseRateDifferenceResultLabel.
  ///
  /// In hu, this message translates to:
  /// **'Eltérés (mért − számított)'**
  String get doseRateDifferenceResultLabel;

  /// No description provided for @unknownNuclideDecayWarning.
  ///
  /// In hu, this message translates to:
  /// **'Ismeretlen nuklid: nincs tárolt felezési idő és gamma-állandó, ezért az aktuális aktivitás és a számított dózisteljesítmény nem határozható meg. A forrás adatai elmenthetők, de az összehasonlítás kimarad.'**
  String get unknownNuclideDecayWarning;

  /// No description provided for @noMeasuredValueForComparisonNote.
  ///
  /// In hu, this message translates to:
  /// **'A ponthoz nincs rögzített mért érték — az összehasonlítás nem végezhető el.'**
  String get noMeasuredValueForComparisonNote;

  /// No description provided for @unrecognizedUnitForComparisonNote.
  ///
  /// In hu, this message translates to:
  /// **'A mérési egység ({unit}) nem alakítható át automatikusan — az összehasonlítás nem végezhető el.'**
  String unrecognizedUnitForComparisonNote(String unit);

  /// No description provided for @sourceExpiredWarning.
  ///
  /// In hu, this message translates to:
  /// **'A forrás szolgálati ideje lejárt.'**
  String get sourceExpiredWarning;

  /// No description provided for @deleteSourceConfirmTitle.
  ///
  /// In hu, this message translates to:
  /// **'Forrás törlése'**
  String get deleteSourceConfirmTitle;

  /// No description provided for @deleteSourceConfirmMessage.
  ///
  /// In hu, this message translates to:
  /// **'Biztosan törlöd a \"{identifier}\" azonosítójú forrást a nyilvántartásból? Minden ponthoz rendelt hozzárendelése is törlődik vele. A művelet nem vonható vissza.'**
  String deleteSourceConfirmMessage(String identifier);

  /// No description provided for @sourceCalculationDisclaimer.
  ///
  /// In hu, this message translates to:
  /// **'A számított értékek tájékoztató jellegűek, referencia gamma-állandók és felezési idők alapján. Hatósági jegyzőkönyvhöz ellenőrizd hiteles forrásból.'**
  String get sourceCalculationDisclaimer;

  /// No description provided for @estimatedActivityFromMeasurementLabel.
  ///
  /// In hu, this message translates to:
  /// **'Becsült aktivitás (a mért értékből)'**
  String get estimatedActivityFromMeasurementLabel;

  /// No description provided for @personsTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Személyek'**
  String get personsTooltip;

  /// No description provided for @personsTitle.
  ///
  /// In hu, this message translates to:
  /// **'Személyek'**
  String get personsTitle;

  /// No description provided for @newPersonButton.
  ///
  /// In hu, this message translates to:
  /// **'Személy hozzáadása'**
  String get newPersonButton;

  /// No description provided for @newPersonTitle.
  ///
  /// In hu, this message translates to:
  /// **'Új személy'**
  String get newPersonTitle;

  /// No description provided for @editPersonTitle.
  ///
  /// In hu, this message translates to:
  /// **'Személy szerkesztése'**
  String get editPersonTitle;

  /// No description provided for @noPersonsYet.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs felvéve személy. Adj hozzá egyet a + gombbal.'**
  String get noPersonsYet;

  /// No description provided for @personNameLabel.
  ///
  /// In hu, this message translates to:
  /// **'Név'**
  String get personNameLabel;

  /// No description provided for @medicalExamExpiryDateLabel.
  ///
  /// In hu, this message translates to:
  /// **'Orvosi vizsgálat érvényessége'**
  String get medicalExamExpiryDateLabel;

  /// No description provided for @trainingExpiryDateLabel.
  ///
  /// In hu, this message translates to:
  /// **'Oktatás érvényessége'**
  String get trainingExpiryDateLabel;

  /// No description provided for @deletePersonConfirmTitle.
  ///
  /// In hu, this message translates to:
  /// **'Személy törlése'**
  String get deletePersonConfirmTitle;

  /// No description provided for @deletePersonConfirmMessage.
  ///
  /// In hu, this message translates to:
  /// **'Biztosan törlöd \"{name}\" nevű személyt a nyilvántartásból? Minden felméréshez rendelt hozzárendelése is törlődik vele. A művelet nem vonható vissza.'**
  String deletePersonConfirmMessage(String name);

  /// No description provided for @sessionPersonsTitle.
  ///
  /// In hu, this message translates to:
  /// **'Felmérésen résztvevő személyek'**
  String get sessionPersonsTitle;

  /// No description provided for @noPersonsAttachedYet.
  ///
  /// In hu, this message translates to:
  /// **'Ehhez a felméréshez még nincs személy hozzárendelve.'**
  String get noPersonsAttachedYet;

  /// No description provided for @attachPersonButton.
  ///
  /// In hu, this message translates to:
  /// **'Személy hozzárendelése'**
  String get attachPersonButton;

  /// No description provided for @pickPersonTitle.
  ///
  /// In hu, this message translates to:
  /// **'Személy kiválasztása'**
  String get pickPersonTitle;

  /// No description provided for @noPersonsToAttach.
  ///
  /// In hu, this message translates to:
  /// **'Nincs még felvehető személy — vedd fel előbb a főoldali Személyek listában.'**
  String get noPersonsToAttach;

  /// No description provided for @detachPersonConfirmTitle.
  ///
  /// In hu, this message translates to:
  /// **'Személy leválasztása'**
  String get detachPersonConfirmTitle;

  /// No description provided for @detachPersonConfirmMessage.
  ///
  /// In hu, this message translates to:
  /// **'Leválasztod \"{name}\" nevű személyt erről a felmérésről? A személy a nyilvántartásban megmarad, csak ez a hozzárendelés törlődik.'**
  String detachPersonConfirmMessage(String name);

  /// No description provided for @expiryNotificationsSectionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Lejárati értesítések'**
  String get expiryNotificationsSectionTitle;

  /// No description provided for @expiryNotificationsSwitchTitle.
  ///
  /// In hu, this message translates to:
  /// **'Értesítés a lejáratokról'**
  String get expiryNotificationsSwitchTitle;

  /// No description provided for @expiryNotificationsSwitchSubtitle.
  ///
  /// In hu, this message translates to:
  /// **'A források (szolgálati idő, ellenőrzés) és a személyek (orvosi vizsgálat, oktatás) jövőbeli lejárati dátumairól, reggel 8 órakor.'**
  String get expiryNotificationsSwitchSubtitle;

  /// No description provided for @expiryLeadTimeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mennyivel előbb jöjjön az értesítés'**
  String get expiryLeadTimeLabel;

  /// No description provided for @expiryLeadSameDay.
  ///
  /// In hu, this message translates to:
  /// **'Aznap'**
  String get expiryLeadSameDay;

  /// No description provided for @expiryLeadOneDay.
  ///
  /// In hu, this message translates to:
  /// **'1 nappal előtte'**
  String get expiryLeadOneDay;

  /// No description provided for @expiryLeadTwoDays.
  ///
  /// In hu, this message translates to:
  /// **'2 nappal előtte'**
  String get expiryLeadTwoDays;

  /// No description provided for @expiryLeadOneWeek.
  ///
  /// In hu, this message translates to:
  /// **'1 héttel előtte'**
  String get expiryLeadOneWeek;

  /// No description provided for @expiryLeadTwoWeeks.
  ///
  /// In hu, this message translates to:
  /// **'2 héttel előtte'**
  String get expiryLeadTwoWeeks;

  /// No description provided for @expiryLeadMonths.
  ///
  /// In hu, this message translates to:
  /// **'{count} hónappal előtte'**
  String expiryLeadMonths(int count);

  /// No description provided for @expiryNotificationsPermissionDenied.
  ///
  /// In hu, this message translates to:
  /// **'Az értesítések le vannak tiltva a telefon beállításaiban, engedélyezd ott a RadRecon értesítéseit.'**
  String get expiryNotificationsPermissionDenied;

  /// No description provided for @expiryNotificationTitleToday.
  ///
  /// In hu, this message translates to:
  /// **'Ma lejár'**
  String get expiryNotificationTitleToday;

  /// No description provided for @expiryNotificationTitleUpcoming.
  ///
  /// In hu, this message translates to:
  /// **'Hamarosan lejár'**
  String get expiryNotificationTitleUpcoming;

  /// No description provided for @expiryNotificationChannelName.
  ///
  /// In hu, this message translates to:
  /// **'Lejárati értesítések'**
  String get expiryNotificationChannelName;

  /// No description provided for @expiryNotificationChannelDescription.
  ///
  /// In hu, this message translates to:
  /// **'Források és személyek közelgő lejárati dátumai'**
  String get expiryNotificationChannelDescription;

  /// No description provided for @importRegistryCsv.
  ///
  /// In hu, this message translates to:
  /// **'CSV importálása'**
  String get importRegistryCsv;

  /// No description provided for @exportRegistryCsv.
  ///
  /// In hu, this message translates to:
  /// **'CSV exportálása'**
  String get exportRegistryCsv;

  /// No description provided for @registryCsvExportSubject.
  ///
  /// In hu, this message translates to:
  /// **'RadRecon nyilvántartás (CSV)'**
  String get registryCsvExportSubject;

  /// No description provided for @duplicatePolicyTitle.
  ///
  /// In hu, this message translates to:
  /// **'Ha már létezik ilyen rekord'**
  String get duplicatePolicyTitle;

  /// No description provided for @duplicateReplace.
  ///
  /// In hu, this message translates to:
  /// **'Meglévő rekord cseréje'**
  String get duplicateReplace;

  /// No description provided for @duplicateSkip.
  ///
  /// In hu, this message translates to:
  /// **'Az egyező rekord kihagyása'**
  String get duplicateSkip;

  /// No description provided for @duplicateKeep.
  ///
  /// In hu, this message translates to:
  /// **'Importálás duplikátumként'**
  String get duplicateKeep;

  /// No description provided for @registryImportSummary.
  ///
  /// In hu, this message translates to:
  /// **'Importálva: {imported}, cserélve: {replaced}, kihagyva: {skipped}'**
  String registryImportSummary(int imported, int replaced, int skipped);

  /// No description provided for @modbusTestConnectionButton.
  ///
  /// In hu, this message translates to:
  /// **'Kapcsolat tesztelése'**
  String get modbusTestConnectionButton;

  /// No description provided for @modbusTestingLabel.
  ///
  /// In hu, this message translates to:
  /// **'Tesztelés...'**
  String get modbusTestingLabel;

  /// No description provided for @modbusTestSuccessTitle.
  ///
  /// In hu, this message translates to:
  /// **'Kapcsolat sikeres'**
  String get modbusTestSuccessTitle;

  /// No description provided for @modbusTestFailureTitle.
  ///
  /// In hu, this message translates to:
  /// **'Kapcsolat meghiúsult'**
  String get modbusTestFailureTitle;

  /// No description provided for @modbusTestValue.
  ///
  /// In hu, this message translates to:
  /// **'Érték: {value}'**
  String modbusTestValue(String value);

  /// No description provided for @modbusTestPosition.
  ///
  /// In hu, this message translates to:
  /// **'Szél: {lat}, Hossz: {lon}'**
  String modbusTestPosition(String lat, String lon);

  /// No description provided for @missingFieldMessage.
  ///
  /// In hu, this message translates to:
  /// **'Kérjük töltse ki: {field}'**
  String missingFieldMessage(String field);

  /// No description provided for @errorTitle.
  ///
  /// In hu, this message translates to:
  /// **'Hiba'**
  String get errorTitle;

  /// No description provided for @modbusReadErrorWithCode.
  ///
  /// In hu, this message translates to:
  /// **'Modbus hiba a kiolvasás során: {code}'**
  String modbusReadErrorWithCode(String code);

  /// No description provided for @instrumentDidNotSendValidValue.
  ///
  /// In hu, this message translates to:
  /// **'A műszer nem küldött érvényes értéket.'**
  String get instrumentDidNotSendValidValue;

  /// No description provided for @gpsPositionReadFailed.
  ///
  /// In hu, this message translates to:
  /// **'A GPS pozíció kiolvasása a műszerből sikertelen.'**
  String get gpsPositionReadFailed;

  /// No description provided for @instrumentIPAddressNotSet.
  ///
  /// In hu, this message translates to:
  /// **'Nincs megadva a műszer IP-címe.'**
  String get instrumentIPAddressNotSet;

  /// No description provided for @modbusUnitIdNotSet.
  ///
  /// In hu, this message translates to:
  /// **'Nincs megadva a Modbus Unit ID.'**
  String get modbusUnitIdNotSet;

  /// No description provided for @registerAddressNotSet.
  ///
  /// In hu, this message translates to:
  /// **'Nincs megadva a regiszter cím.'**
  String get registerAddressNotSet;

  /// No description provided for @failedToConnectToInstrument.
  ///
  /// In hu, this message translates to:
  /// **'Nem sikerült kapcsolódni a műszerhez.'**
  String get failedToConnectToInstrument;

  /// No description provided for @connectionErrorWithDetails.
  ///
  /// In hu, this message translates to:
  /// **'Kapcsolódási hiba: {error}'**
  String connectionErrorWithDetails(String error);

  /// No description provided for @modbusAccessIncomplete.
  ///
  /// In hu, this message translates to:
  /// **'A műszerhez nincs teljesen kitöltve a Modbus elérhetőség (IP, Unit ID, regiszter cím).'**
  String get modbusAccessIncomplete;

  /// No description provided for @noDisplayableContentForScreenshot.
  ///
  /// In hu, this message translates to:
  /// **'Nincs megjeleníthető tartalom a képernyőképhez.'**
  String get noDisplayableContentForScreenshot;

  /// No description provided for @failedToConvertScreenshotToPng.
  ///
  /// In hu, this message translates to:
  /// **'Nem sikerült PNG-vé alakítani a képernyőképet.'**
  String get failedToConvertScreenshotToPng;

  /// No description provided for @doseSourceOnline.
  ///
  /// In hu, this message translates to:
  /// **'Online (detektorból)'**
  String get doseSourceOnline;

  /// No description provided for @doseSourceManual.
  ///
  /// In hu, this message translates to:
  /// **'Manuális'**
  String get doseSourceManual;

  /// No description provided for @doseSourcePassive.
  ///
  /// In hu, this message translates to:
  /// **'Passzív dozimetria'**
  String get doseSourcePassive;

  /// No description provided for @annualDoseLabel.
  ///
  /// In hu, this message translates to:
  /// **'{year}. évi dózis'**
  String annualDoseLabel(int year);

  /// No description provided for @doseYearLabel.
  ///
  /// In hu, this message translates to:
  /// **'Év'**
  String get doseYearLabel;

  /// No description provided for @doseBreakdownLabel.
  ///
  /// In hu, this message translates to:
  /// **'online {online} · manuális {manual} · passzív {passive}'**
  String doseBreakdownLabel(String online, String manual, String passive);

  /// No description provided for @personDosesTitle.
  ///
  /// In hu, this message translates to:
  /// **'Dózisok – {name}'**
  String personDosesTitle(String name);

  /// No description provided for @personDosesTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Dózisok kezelése'**
  String get personDosesTooltip;

  /// No description provided for @noDosesYet.
  ///
  /// In hu, this message translates to:
  /// **'Ebben az évben még nincs dózis-bejegyzés.'**
  String get noDosesYet;

  /// No description provided for @addPassiveDoseButton.
  ///
  /// In hu, this message translates to:
  /// **'Passzív dozimetria rögzítése'**
  String get addPassiveDoseButton;

  /// No description provided for @newPassiveDoseTitle.
  ///
  /// In hu, this message translates to:
  /// **'Új passzív dozimetria'**
  String get newPassiveDoseTitle;

  /// No description provided for @editDoseTitle.
  ///
  /// In hu, this message translates to:
  /// **'Dózis szerkesztése'**
  String get editDoseTitle;

  /// No description provided for @doseValueLabel.
  ///
  /// In hu, this message translates to:
  /// **'Dózis'**
  String get doseValueLabel;

  /// No description provided for @dosePeriodStartLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kiértékelési időszak kezdete'**
  String get dosePeriodStartLabel;

  /// No description provided for @dosePeriodEndLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kiértékelési időszak vége'**
  String get dosePeriodEndLabel;

  /// No description provided for @dosePeriodEndBeforeStartError.
  ///
  /// In hu, this message translates to:
  /// **'A vég nem lehet a kezdet előtt.'**
  String get dosePeriodEndBeforeStartError;

  /// No description provided for @doseTotalLabel.
  ///
  /// In hu, this message translates to:
  /// **'Összesen'**
  String get doseTotalLabel;

  /// No description provided for @doseDeleteConfirmTitle.
  ///
  /// In hu, this message translates to:
  /// **'Dózis-bejegyzés törlése'**
  String get doseDeleteConfirmTitle;

  /// No description provided for @doseDeleteConfirmMessage.
  ///
  /// In hu, this message translates to:
  /// **'Biztosan törlöd ezt a dózis-bejegyzést? A művelet nem vonható vissza.'**
  String get doseDeleteConfirmMessage;

  /// No description provided for @sessionDoseDialogTitle.
  ///
  /// In hu, this message translates to:
  /// **'{name} dózisa'**
  String sessionDoseDialogTitle(String name);

  /// No description provided for @onlineDoseLabel.
  ///
  /// In hu, this message translates to:
  /// **'Online dózis'**
  String get onlineDoseLabel;

  /// No description provided for @manualDoseLabel.
  ///
  /// In hu, this message translates to:
  /// **'Manuális dózis'**
  String get manualDoseLabel;

  /// No description provided for @closeSurveyDosesTitle.
  ///
  /// In hu, this message translates to:
  /// **'Dózisok ellenőrzése'**
  String get closeSurveyDosesTitle;

  /// No description provided for @closeSurveyDosesHint.
  ///
  /// In hu, this message translates to:
  /// **'Lezárás előtt ellenőrizheted vagy korrigálhatod a résztvevők dózisát.'**
  String get closeSurveyDosesHint;

  /// No description provided for @autoLogDoseSaved.
  ///
  /// In hu, this message translates to:
  /// **'Dózis rögzítve {count} személynek: {dose}'**
  String autoLogDoseSaved(int count, String dose);

  /// No description provided for @autoLogDoseNoPersons.
  ///
  /// In hu, this message translates to:
  /// **'A mért dózis ({dose}) nem lett elmentve, mert a felméréshez nincs személy rendelve.'**
  String autoLogDoseNoPersons(String dose);

  /// No description provided for @autoLogDoseLabel.
  ///
  /// In hu, this message translates to:
  /// **'Integrált dózis: {dose}'**
  String autoLogDoseLabel(String dose);

  /// No description provided for @autoLogDoseGaps.
  ///
  /// In hu, this message translates to:
  /// **'{count} hosszabb adatkiesés a mérésben'**
  String autoLogDoseGaps(int count);

  /// No description provided for @autoLogDoseOnlyDoseRate.
  ///
  /// In hu, this message translates to:
  /// **'A dózis csak dózisteljesítmény típusú mérésből számolható és menthető.'**
  String get autoLogDoseOnlyDoseRate;

  /// No description provided for @importPersonDosesCsv.
  ///
  /// In hu, this message translates to:
  /// **'Dózisok importálása (CSV)'**
  String get importPersonDosesCsv;

  /// No description provided for @exportPersonDosesCsv.
  ///
  /// In hu, this message translates to:
  /// **'Dózisok exportálása (CSV)'**
  String get exportPersonDosesCsv;

  /// No description provided for @dataManagementSectionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Adatkezelés'**
  String get dataManagementSectionTitle;

  /// No description provided for @saveDatabaseButton.
  ///
  /// In hu, this message translates to:
  /// **'Adatbázis mentése fájlba'**
  String get saveDatabaseButton;

  /// No description provided for @loadDatabaseButton.
  ///
  /// In hu, this message translates to:
  /// **'Adatbázis betöltése fájlból'**
  String get loadDatabaseButton;

  /// No description provided for @clearDatabaseButton.
  ///
  /// In hu, this message translates to:
  /// **'Adatbázis törlése'**
  String get clearDatabaseButton;

  /// No description provided for @companySwitchButton.
  ///
  /// In hu, this message translates to:
  /// **'Cégváltás'**
  String get companySwitchButton;

  /// No description provided for @dataManagementHint.
  ///
  /// In hu, this message translates to:
  /// **'A mentésfájl tartalmazza az összes adatot a fotókkal együtt, így új telefonra költözéshez vagy több cég adatainak külön kezeléséhez is használható.'**
  String get dataManagementHint;

  /// No description provided for @saveDatabaseSubject.
  ///
  /// In hu, this message translates to:
  /// **'RadRecon adatbázis mentés'**
  String get saveDatabaseSubject;

  /// No description provided for @databaseSavedMessage.
  ///
  /// In hu, this message translates to:
  /// **'Adatbázis elmentve: {path}'**
  String databaseSavedMessage(String path);

  /// No description provided for @loadDatabaseConfirmTitle.
  ///
  /// In hu, this message translates to:
  /// **'Adatbázis betöltése'**
  String get loadDatabaseConfirmTitle;

  /// No description provided for @loadDatabaseConfirmBody.
  ///
  /// In hu, this message translates to:
  /// **'A betöltés felülírja az eszközön lévő összes jelenlegi adatot. Ha szükség van rájuk, előbb mentsd el őket. Folytatod?'**
  String get loadDatabaseConfirmBody;

  /// No description provided for @loadButton.
  ///
  /// In hu, this message translates to:
  /// **'Betöltés'**
  String get loadButton;

  /// No description provided for @databaseLoadedMessage.
  ///
  /// In hu, this message translates to:
  /// **'Betöltve: {name}'**
  String databaseLoadedMessage(String name);

  /// No description provided for @clearDatabaseConfirmTitle.
  ///
  /// In hu, this message translates to:
  /// **'Adatbázis törlése'**
  String get clearDatabaseConfirmTitle;

  /// No description provided for @clearDatabaseConfirmBody.
  ///
  /// In hu, this message translates to:
  /// **'Az összes felmérés, mérési pont, műszer, forrás, személy és fotó véglegesen törlődik az eszközről. Ez nem vonható vissza — előbb készíts mentést!'**
  String get clearDatabaseConfirmBody;

  /// No description provided for @databaseClearedMessage.
  ///
  /// In hu, this message translates to:
  /// **'Az adatbázis törölve.'**
  String get databaseClearedMessage;

  /// No description provided for @companySwitchTitle.
  ///
  /// In hu, this message translates to:
  /// **'Cégváltás'**
  String get companySwitchTitle;

  /// No description provided for @activeCompanyLabel.
  ///
  /// In hu, this message translates to:
  /// **'Aktív cég'**
  String get activeCompanyLabel;

  /// No description provided for @companiesFolderLabel.
  ///
  /// In hu, this message translates to:
  /// **'Cégek mappája'**
  String get companiesFolderLabel;

  /// No description provided for @chooseFolderButton.
  ///
  /// In hu, this message translates to:
  /// **'Mappa kiválasztása'**
  String get chooseFolderButton;

  /// No description provided for @resetFolderButton.
  ///
  /// In hu, this message translates to:
  /// **'Vissza az alapértelmezett mappához'**
  String get resetFolderButton;

  /// No description provided for @noCompaniesYet.
  ///
  /// In hu, this message translates to:
  /// **'Ebben a mappában még nincs mentett cég. Az aktív cég az első váltáskor automatikusan elmentődik, vagy hozz létre újat / adj hozzá mentésfájlt a felső gombokkal.'**
  String get noCompaniesYet;

  /// No description provided for @companyBackupInfo.
  ///
  /// In hu, this message translates to:
  /// **'Mentve: {date}'**
  String companyBackupInfo(String date);

  /// No description provided for @newCompanyButton.
  ///
  /// In hu, this message translates to:
  /// **'Új cég'**
  String get newCompanyButton;

  /// No description provided for @newCompanyDialogTitle.
  ///
  /// In hu, this message translates to:
  /// **'Új cég létrehozása'**
  String get newCompanyDialogTitle;

  /// No description provided for @companyNameLabel.
  ///
  /// In hu, this message translates to:
  /// **'Cég neve'**
  String get companyNameLabel;

  /// No description provided for @companyNameExistsMessage.
  ///
  /// In hu, this message translates to:
  /// **'Ilyen nevű cég már létezik.'**
  String get companyNameExistsMessage;

  /// No description provided for @createButton.
  ///
  /// In hu, this message translates to:
  /// **'Létrehozás'**
  String get createButton;

  /// No description provided for @addCompanyFromFileButton.
  ///
  /// In hu, this message translates to:
  /// **'Cég hozzáadása mentésfájlból'**
  String get addCompanyFromFileButton;

  /// No description provided for @companySwitchConfirmTitle.
  ///
  /// In hu, this message translates to:
  /// **'Cégváltás'**
  String get companySwitchConfirmTitle;

  /// No description provided for @companySwitchConfirmBody.
  ///
  /// In hu, this message translates to:
  /// **'Átváltasz erre: {company}? A jelenlegi adatok automatikusan elmentődnek a(z) {active} cég alatt.'**
  String companySwitchConfirmBody(String company, String active);

  /// No description provided for @companySwitchAction.
  ///
  /// In hu, this message translates to:
  /// **'Váltás'**
  String get companySwitchAction;

  /// No description provided for @companySwitchedMessage.
  ///
  /// In hu, this message translates to:
  /// **'Aktív cég: {name}'**
  String companySwitchedMessage(String name);

  /// No description provided for @deleteCompanyBackupTitle.
  ///
  /// In hu, this message translates to:
  /// **'Mentés törlése'**
  String get deleteCompanyBackupTitle;

  /// No description provided for @deleteCompanyBackupBody.
  ///
  /// In hu, this message translates to:
  /// **'Törlöd a(z) {name} cég mentését a mappából? Az éppen betöltött adatot ez nem érinti.'**
  String deleteCompanyBackupBody(String name);

  /// No description provided for @importPersonCsv.
  ///
  /// In hu, this message translates to:
  /// **'Személyek importálása (CSV)'**
  String get importPersonCsv;

  /// No description provided for @exportPersonCsv.
  ///
  /// In hu, this message translates to:
  /// **'Személyek exportálása (CSV)'**
  String get exportPersonCsv;

  /// No description provided for @privateFolderHint.
  ///
  /// In hu, this message translates to:
  /// **'Az app jelenleg a saját, más appból nem elérhető mappáját használja. Válassz egy mappát (pl. Letöltések vagy Google Drive), hogy a mentéseket a fájlkezelőből is elérd.'**
  String get privateFolderHint;

  /// No description provided for @contributorsTitle.
  ///
  /// In hu, this message translates to:
  /// **'Közreműködők'**
  String get contributorsTitle;

  /// No description provided for @contributorsThanks.
  ///
  /// In hu, this message translates to:
  /// **'Köszönet mindenkinek, aki segít a RadRecon tesztelésében, fejlesztésében, fordításában és szakmai átnézésében. A RadRecon nonprofit civil kezdeményezés, önkéntesek munkájából épül.'**
  String get contributorsThanks;

  /// No description provided for @contributorsOrganizationsTitle.
  ///
  /// In hu, this message translates to:
  /// **'Szervezetek és cégek'**
  String get contributorsOrganizationsTitle;

  /// No description provided for @contributorsPeopleTitle.
  ///
  /// In hu, this message translates to:
  /// **'Személyek'**
  String get contributorsPeopleTitle;

  /// No description provided for @contributorsEmpty.
  ///
  /// In hu, this message translates to:
  /// **'A lista még üres. Légy te az első!'**
  String get contributorsEmpty;

  /// No description provided for @contributorsLoadError.
  ///
  /// In hu, this message translates to:
  /// **'A lista nem tölthető be.'**
  String get contributorsLoadError;

  /// No description provided for @contributorsJoinHint.
  ///
  /// In hu, this message translates to:
  /// **'Szeretnél felkerülni a listára? Jelentkezz önkéntesnek, és írd meg, hogyan szeretnél megjelenni:'**
  String get contributorsJoinHint;

  /// No description provided for @contributorsCopyLink.
  ///
  /// In hu, this message translates to:
  /// **'Link másolása'**
  String get contributorsCopyLink;

  /// No description provided for @contributorsLinkCopied.
  ///
  /// In hu, this message translates to:
  /// **'Link másolva.'**
  String get contributorsLinkCopied;

  /// No description provided for @contributorRoleTesting.
  ///
  /// In hu, this message translates to:
  /// **'Tesztelés'**
  String get contributorRoleTesting;

  /// No description provided for @contributorRoleDevelopment.
  ///
  /// In hu, this message translates to:
  /// **'Fejlesztés'**
  String get contributorRoleDevelopment;

  /// No description provided for @contributorRoleReview.
  ///
  /// In hu, this message translates to:
  /// **'Szakmai átnézés'**
  String get contributorRoleReview;

  /// No description provided for @contributorRoleTranslation.
  ///
  /// In hu, this message translates to:
  /// **'Fordítás'**
  String get contributorRoleTranslation;

  /// No description provided for @contributorRoleOther.
  ///
  /// In hu, this message translates to:
  /// **'Egyéb'**
  String get contributorRoleOther;

  /// No description provided for @regulatoryProfileLabel.
  ///
  /// In hu, this message translates to:
  /// **'Szabályozási profil'**
  String get regulatoryProfileLabel;

  /// No description provided for @regulatoryProfileInternational.
  ///
  /// In hu, this message translates to:
  /// **'Nemzetközi (IAEA)'**
  String get regulatoryProfileInternational;

  /// No description provided for @regulatoryProfileHungary.
  ///
  /// In hu, this message translates to:
  /// **'Magyarország (OAH)'**
  String get regulatoryProfileHungary;

  /// No description provided for @classificationTitle.
  ///
  /// In hu, this message translates to:
  /// **'Besorolás (D, R, mentesség)'**
  String get classificationTitle;

  /// No description provided for @classificationDisclaimer.
  ///
  /// In hu, this message translates to:
  /// **'Tájékoztató számítás a nuklidtáblák és az aktuális (bomlással korrigált) aktivitás alapján. A hatósági besorolás a hatályos jogszabály és a hatóság döntése szerint érvényes. Az MSZ 62-7 szerinti laborosztály az aktivitásból számolt tájékoztató érték.'**
  String get classificationDisclaimer;

  /// No description provided for @classificationUnsealedWork.
  ///
  /// In hu, this message translates to:
  /// **'Nyitott sugárforrással végzett rendszeres munka'**
  String get classificationUnsealedWork;

  /// No description provided for @classificationOutsideWorkplace.
  ///
  /// In hu, this message translates to:
  /// **'Alkalmazás sugárveszélyes munkahelyen kívül'**
  String get classificationOutsideWorkplace;

  /// No description provided for @classificationTotal.
  ///
  /// In hu, this message translates to:
  /// **'Összesített (kijelölt források)'**
  String get classificationTotal;

  /// No description provided for @classificationPhysCat.
  ///
  /// In hu, this message translates to:
  /// **'Fizikai védelmi kategória'**
  String get classificationPhysCat;

  /// No description provided for @classificationProtCat.
  ///
  /// In hu, this message translates to:
  /// **'Sugárvédelmi kategória'**
  String get classificationProtCat;

  /// No description provided for @classificationUnknownCount.
  ///
  /// In hu, this message translates to:
  /// **'R nélküli források (ismeretlen nuklid)'**
  String get classificationUnknownCount;

  /// No description provided for @classificationActivity.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás'**
  String get classificationActivity;

  /// No description provided for @classificationNotDecayCorrected.
  ///
  /// In hu, this message translates to:
  /// **'bomlás nélkül'**
  String get classificationNotDecayCorrected;

  /// No description provided for @classificationDInfinite.
  ///
  /// In hu, this message translates to:
  /// **'D = ∞ (nem járul hozzá az R-hez)'**
  String get classificationDInfinite;

  /// No description provided for @classificationDUnknown.
  ///
  /// In hu, this message translates to:
  /// **'Ehhez a nuklidhoz nincs D érték, R nem számolható'**
  String get classificationDUnknown;

  /// No description provided for @classificationExemptUnknown.
  ///
  /// In hu, this message translates to:
  /// **'Nincs mentességi érték ehhez a nuklidhoz'**
  String get classificationExemptUnknown;

  /// No description provided for @classificationExemptActivity.
  ///
  /// In hu, this message translates to:
  /// **'Mentességi aktivitás'**
  String get classificationExemptActivity;

  /// No description provided for @classificationSpecificConc.
  ///
  /// In hu, this message translates to:
  /// **'Specifikus mentességi koncentráció'**
  String get classificationSpecificConc;

  /// No description provided for @classificationGeneralConc.
  ///
  /// In hu, this message translates to:
  /// **'általános'**
  String get classificationGeneralConc;

  /// No description provided for @classificationBelowExempt.
  ///
  /// In hu, this message translates to:
  /// **'Az aktivitás a mentességi aktivitás alatt van'**
  String get classificationBelowExempt;

  /// No description provided for @classificationAboveExempt.
  ///
  /// In hu, this message translates to:
  /// **'Az aktivitás a mentességi aktivitás felett van'**
  String get classificationAboveExempt;

  /// No description provided for @classificationProtLevel.
  ///
  /// In hu, this message translates to:
  /// **'Fizikai védelmi szint'**
  String get classificationProtLevel;

  /// No description provided for @classificationAdrConsignmentLimit.
  ///
  /// In hu, this message translates to:
  /// **'mentes küldemény határa'**
  String get classificationAdrConsignmentLimit;

  /// No description provided for @classificationAdrBelow.
  ///
  /// In hu, this message translates to:
  /// **'az aktivitás alatta van (nem 7. osztály)'**
  String get classificationAdrBelow;

  /// No description provided for @classificationAdrAbove.
  ///
  /// In hu, this message translates to:
  /// **'az aktivitás felette van (a koncentráció is számít)'**
  String get classificationAdrAbove;

  /// No description provided for @classificationLabIndustrial.
  ///
  /// In hu, this message translates to:
  /// **'Ipari labor'**
  String get classificationLabIndustrial;

  /// No description provided for @classificationLabMedical.
  ///
  /// In hu, this message translates to:
  /// **'Orvosi labor'**
  String get classificationLabMedical;

  /// No description provided for @classificationLabAboveIII.
  ///
  /// In hu, this message translates to:
  /// **'> III.'**
  String get classificationLabAboveIII;

  /// No description provided for @classificationLabOps.
  ///
  /// In hu, this message translates to:
  /// **'Végezhető művelettípusok'**
  String get classificationLabOps;

  /// No description provided for @classificationLabUnknown.
  ///
  /// In hu, this message translates to:
  /// **'MSZ 62-7: nincs AM érték ehhez a nuklidhoz'**
  String get classificationLabUnknown;

  /// No description provided for @autoLogChartTitle.
  ///
  /// In hu, this message translates to:
  /// **'Mért érték az idő függvényében'**
  String get autoLogChartTitle;

  /// No description provided for @gpsAverageButton.
  ///
  /// In hu, this message translates to:
  /// **'Átlagolt GPS'**
  String get gpsAverageButton;

  /// No description provided for @gpsAverageTitle.
  ///
  /// In hu, this message translates to:
  /// **'Pozíció átlagolása'**
  String get gpsAverageTitle;

  /// No description provided for @gpsAverageHint.
  ///
  /// In hu, this message translates to:
  /// **'Állj meg egy helyen, és ne mozdulj a mérés alatt. Minél hosszabb az átlagolás, annál megbízhatóbb az eredmény; nyílt ég alatt a legjobb. A telefon a pontosság szerint súlyozza a mintákat, és elhagyja a kiugró pozíciókat.'**
  String get gpsAverageHint;

  /// No description provided for @gpsAverageStart.
  ///
  /// In hu, this message translates to:
  /// **'Indítás'**
  String get gpsAverageStart;

  /// No description provided for @gpsAverageUse.
  ///
  /// In hu, this message translates to:
  /// **'Használ'**
  String get gpsAverageUse;

  /// No description provided for @gpsAverageSamples.
  ///
  /// In hu, this message translates to:
  /// **'Minták'**
  String get gpsAverageSamples;

  /// No description provided for @gpsAverageCurrent.
  ///
  /// In hu, this message translates to:
  /// **'Aktuális pontosság'**
  String get gpsAverageCurrent;

  /// No description provided for @gpsAverageResult.
  ///
  /// In hu, this message translates to:
  /// **'Becsült pontosság az átlagból'**
  String get gpsAverageResult;

  /// No description provided for @modbusAverageButton.
  ///
  /// In hu, this message translates to:
  /// **'Átlagoló mérés'**
  String get modbusAverageButton;

  /// No description provided for @modbusAverageRunning.
  ///
  /// In hu, this message translates to:
  /// **'Átlagolás'**
  String get modbusAverageRunning;

  /// No description provided for @modbusAverageDone.
  ///
  /// In hu, this message translates to:
  /// **'Kész'**
  String get modbusAverageDone;

  /// No description provided for @modbusAverageTooFew.
  ///
  /// In hu, this message translates to:
  /// **'A bizonytalanság számításához legalább 2 érvényes minta kell, csak az érték került be.'**
  String get modbusAverageTooFew;

  /// No description provided for @modbusNoChannelForType.
  ///
  /// In hu, this message translates to:
  /// **'Ehhez a mérési típushoz nincs Modbus-regiszter beállítva ezen a műszeren.'**
  String get modbusNoChannelForType;

  /// No description provided for @modbusChannelsTitle.
  ///
  /// In hu, this message translates to:
  /// **'Mért mennyiségek és regiszterek'**
  String get modbusChannelsTitle;

  /// No description provided for @modbusChannelsHelper.
  ///
  /// In hu, this message translates to:
  /// **'Mérési típusonként egy regiszter és egység adható meg. A kézi lekérdezés, az átlagolás és az automatikus naplózás a kiválasztott típus regiszterét olvassa.'**
  String get modbusChannelsHelper;

  /// No description provided for @modbusAddChannelButton.
  ///
  /// In hu, this message translates to:
  /// **'Regiszter hozzáadása'**
  String get modbusAddChannelButton;

  /// No description provided for @modbusDuplicateChannelType.
  ///
  /// In hu, this message translates to:
  /// **'Ehhez a mennyiséghez már van regiszter. Típusonként csak egy adható meg.'**
  String get modbusDuplicateChannelType;

  /// No description provided for @modbusChannelsRequired.
  ///
  /// In hu, this message translates to:
  /// **'Adjon meg legalább egy Modbus-regisztert.'**
  String get modbusChannelsRequired;

  /// No description provided for @measurementErrorLabel.
  ///
  /// In hu, this message translates to:
  /// **'Bizonytalanság (±)'**
  String get measurementErrorLabel;

  /// No description provided for @measurementErrorHelper.
  ///
  /// In hu, this message translates to:
  /// **'Átlagolt mérésnél az átlag standard bizonytalansága (1σ), kézzel feltöltött értéknél kézzel is megadható. A jegyzőkönyvre kerül.'**
  String get measurementErrorHelper;

  /// No description provided for @measurementAveragedLabel.
  ///
  /// In hu, this message translates to:
  /// **'Átlagolt mérés'**
  String get measurementAveragedLabel;

  /// No description provided for @csvHeaderValueError.
  ///
  /// In hu, this message translates to:
  /// **'Bizonytalanság (±)'**
  String get csvHeaderValueError;

  /// No description provided for @csvHeaderAveraging.
  ///
  /// In hu, this message translates to:
  /// **'Átlagolás (minta; mp)'**
  String get csvHeaderAveraging;

  /// No description provided for @helpManualTitle.
  ///
  /// In hu, this message translates to:
  /// **'Súgó (használati útmutató)'**
  String get helpManualTitle;

  /// No description provided for @helpManualOpenError.
  ///
  /// In hu, this message translates to:
  /// **'Az útmutató nem nyitható meg.'**
  String get helpManualOpenError;

  /// No description provided for @appVersionLabel.
  ///
  /// In hu, this message translates to:
  /// **'Verzió'**
  String get appVersionLabel;

  /// No description provided for @appUpdateTitle.
  ///
  /// In hu, this message translates to:
  /// **'Új verzió érhető el'**
  String get appUpdateTitle;

  /// No description provided for @appUpdateAvailableMessage.
  ///
  /// In hu, this message translates to:
  /// **'A {version} verzió elérhető. Frissítsd az alkalmazást a legújabb javításokért és funkciókért.'**
  String appUpdateAvailableMessage(String version);

  /// No description provided for @appUpdateRequiredMessage.
  ///
  /// In hu, this message translates to:
  /// **'Az alkalmazás ezen verziója már nem támogatott. Frissítsd a {version} verzióra a folytatáshoz.'**
  String appUpdateRequiredMessage(String version);

  /// No description provided for @appUpdateLater.
  ///
  /// In hu, this message translates to:
  /// **'Később'**
  String get appUpdateLater;

  /// No description provided for @appUpdateNow.
  ///
  /// In hu, this message translates to:
  /// **'Frissítés'**
  String get appUpdateNow;

  /// No description provided for @rrRoleSurveyor.
  ///
  /// In hu, this message translates to:
  /// **'Felmérő'**
  String get rrRoleSurveyor;

  /// No description provided for @rrRoleVictim.
  ///
  /// In hu, this message translates to:
  /// **'Érintett / áldozat'**
  String get rrRoleVictim;

  /// No description provided for @rrTriageNone.
  ///
  /// In hu, this message translates to:
  /// **'Nincs besorolva'**
  String get rrTriageNone;

  /// No description provided for @rrTriageRed.
  ///
  /// In hu, this message translates to:
  /// **'Piros – azonnali ellátás'**
  String get rrTriageRed;

  /// No description provided for @rrTriageYellow.
  ///
  /// In hu, this message translates to:
  /// **'Sárga – halasztható ellátás'**
  String get rrTriageYellow;

  /// No description provided for @rrTriageGreen.
  ///
  /// In hu, this message translates to:
  /// **'Zöld – könnyű sérülés'**
  String get rrTriageGreen;

  /// No description provided for @rrTriageBlack.
  ///
  /// In hu, this message translates to:
  /// **'Fekete – elhunyt / nincs ellátás'**
  String get rrTriageBlack;

  /// No description provided for @rrConditionInjury.
  ///
  /// In hu, this message translates to:
  /// **'Sérülés'**
  String get rrConditionInjury;

  /// No description provided for @rrConditionIllness.
  ///
  /// In hu, this message translates to:
  /// **'Betegség'**
  String get rrConditionIllness;

  /// No description provided for @rrAffectedPrefix.
  ///
  /// In hu, this message translates to:
  /// **'Érintett'**
  String get rrAffectedPrefix;

  /// No description provided for @rrEditStatusTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Szerep, triázs, sérülések'**
  String get rrEditStatusTooltip;

  /// No description provided for @rrRoleLabel.
  ///
  /// In hu, this message translates to:
  /// **'Szerep'**
  String get rrRoleLabel;

  /// No description provided for @rrTriageCategoryLabel.
  ///
  /// In hu, this message translates to:
  /// **'Triázs-besorolás'**
  String get rrTriageCategoryLabel;

  /// No description provided for @rrInjuriesAndIllnesses.
  ///
  /// In hu, this message translates to:
  /// **'Sérülések és betegségek'**
  String get rrInjuriesAndIllnesses;

  /// No description provided for @rrDescriptionHint.
  ///
  /// In hu, this message translates to:
  /// **'Leírás'**
  String get rrDescriptionHint;

  /// No description provided for @rrAddItem.
  ///
  /// In hu, this message translates to:
  /// **'Tétel hozzáadása'**
  String get rrAddItem;

  /// No description provided for @rrDeleteTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Törlés'**
  String get rrDeleteTooltip;

  /// No description provided for @rrMeteoSection.
  ///
  /// In hu, this message translates to:
  /// **'Meteorológia (opcionális)'**
  String get rrMeteoSection;

  /// No description provided for @rrMetTemp.
  ///
  /// In hu, this message translates to:
  /// **'Levegő-hőmérséklet (°C)'**
  String get rrMetTemp;

  /// No description provided for @rrMetHumidity.
  ///
  /// In hu, this message translates to:
  /// **'Relatív páratartalom (%)'**
  String get rrMetHumidity;

  /// No description provided for @rrMetPressure.
  ///
  /// In hu, this message translates to:
  /// **'Légnyomás (hPa)'**
  String get rrMetPressure;

  /// No description provided for @rrMetWind.
  ///
  /// In hu, this message translates to:
  /// **'Szélsebesség (m/s)'**
  String get rrMetWind;

  /// No description provided for @rrMetWindDir.
  ///
  /// In hu, this message translates to:
  /// **'Szélirány (°)'**
  String get rrMetWindDir;

  /// No description provided for @rrMetGust.
  ///
  /// In hu, this message translates to:
  /// **'Széllökés (m/s)'**
  String get rrMetGust;

  /// No description provided for @rrMetPrecipIntensity.
  ///
  /// In hu, this message translates to:
  /// **'Csapadékintenzitás (mm/h)'**
  String get rrMetPrecipIntensity;

  /// No description provided for @rrMetSolar.
  ///
  /// In hu, this message translates to:
  /// **'Napsugárzás (W/m²)'**
  String get rrMetSolar;

  /// No description provided for @rrMetCloud.
  ///
  /// In hu, this message translates to:
  /// **'Felhőzet (okta, 0–8)'**
  String get rrMetCloud;

  /// No description provided for @rrMetVisibility.
  ///
  /// In hu, this message translates to:
  /// **'Látástávolság (m)'**
  String get rrMetVisibility;

  /// No description provided for @rrMetSoil.
  ///
  /// In hu, this message translates to:
  /// **'Talajnedvesség (%)'**
  String get rrMetSoil;

  /// No description provided for @rrMetAerosol.
  ///
  /// In hu, this message translates to:
  /// **'Aeroszolkoncentráció (µg/m³)'**
  String get rrMetAerosol;

  /// No description provided for @rrPrecipState.
  ///
  /// In hu, this message translates to:
  /// **'Csapadékállapot'**
  String get rrPrecipState;

  /// No description provided for @rrPrecipNone.
  ///
  /// In hu, this message translates to:
  /// **'Nincs csapadék'**
  String get rrPrecipNone;

  /// No description provided for @rrPrecipDrizzle.
  ///
  /// In hu, this message translates to:
  /// **'Szitálás'**
  String get rrPrecipDrizzle;

  /// No description provided for @rrPrecipRain.
  ///
  /// In hu, this message translates to:
  /// **'Eső'**
  String get rrPrecipRain;

  /// No description provided for @rrPrecipSnow.
  ///
  /// In hu, this message translates to:
  /// **'Hó'**
  String get rrPrecipSnow;

  /// No description provided for @rrPrecipSleet.
  ///
  /// In hu, this message translates to:
  /// **'Ónos eső'**
  String get rrPrecipSleet;

  /// No description provided for @rrPrecipHail.
  ///
  /// In hu, this message translates to:
  /// **'Jégeső'**
  String get rrPrecipHail;

  /// No description provided for @rrMetOther.
  ///
  /// In hu, this message translates to:
  /// **'Egyéb megfigyelés'**
  String get rrMetOther;

  /// No description provided for @rrGasSection.
  ///
  /// In hu, this message translates to:
  /// **'Gázmérés'**
  String get rrGasSection;

  /// No description provided for @rrAddGas.
  ///
  /// In hu, this message translates to:
  /// **'Gáz hozzáadása'**
  String get rrAddGas;

  /// No description provided for @rrGasSpecies.
  ///
  /// In hu, this message translates to:
  /// **'Vegyület'**
  String get rrGasSpecies;

  /// No description provided for @rrGasOther.
  ///
  /// In hu, this message translates to:
  /// **'Egyéb'**
  String get rrGasOther;

  /// No description provided for @rrGasOtherName.
  ///
  /// In hu, this message translates to:
  /// **'Vegyület neve'**
  String get rrGasOtherName;

  /// No description provided for @rrFormulaLabel.
  ///
  /// In hu, this message translates to:
  /// **'Képlet'**
  String get rrFormulaLabel;

  /// No description provided for @rrGasConcentration.
  ///
  /// In hu, this message translates to:
  /// **'Koncentráció'**
  String get rrGasConcentration;

  /// No description provided for @rrGasUnit.
  ///
  /// In hu, this message translates to:
  /// **'Egység'**
  String get rrGasUnit;

  /// No description provided for @rrInvalidValue.
  ///
  /// In hu, this message translates to:
  /// **'Hibás érték'**
  String get rrInvalidValue;

  /// No description provided for @rrGasAmmonia.
  ///
  /// In hu, this message translates to:
  /// **'Ammónia'**
  String get rrGasAmmonia;

  /// No description provided for @rrGasBenzene.
  ///
  /// In hu, this message translates to:
  /// **'Benzol'**
  String get rrGasBenzene;

  /// No description provided for @rrGasPhosphine.
  ///
  /// In hu, this message translates to:
  /// **'Foszfin'**
  String get rrGasPhosphine;

  /// No description provided for @rrGasPhosgene.
  ///
  /// In hu, this message translates to:
  /// **'Foszgén'**
  String get rrGasPhosgene;

  /// No description provided for @rrGasHydrogen.
  ///
  /// In hu, this message translates to:
  /// **'Hidrogén'**
  String get rrGasHydrogen;

  /// No description provided for @rrGasHydrogenCyanide.
  ///
  /// In hu, this message translates to:
  /// **'Hidrogén-cianid'**
  String get rrGasHydrogenCyanide;

  /// No description provided for @rrGasVoc.
  ///
  /// In hu, this message translates to:
  /// **'Illékony szerves vegyületek'**
  String get rrGasVoc;

  /// No description provided for @rrGasSulfurDioxide.
  ///
  /// In hu, this message translates to:
  /// **'Kén-dioxid'**
  String get rrGasSulfurDioxide;

  /// No description provided for @rrGasSulfurHexafluoride.
  ///
  /// In hu, this message translates to:
  /// **'Kén-hexafluorid'**
  String get rrGasSulfurHexafluoride;

  /// No description provided for @rrGasHydrogenSulfide.
  ///
  /// In hu, this message translates to:
  /// **'Kén-hidrogén'**
  String get rrGasHydrogenSulfide;

  /// No description provided for @rrGasChlorine.
  ///
  /// In hu, this message translates to:
  /// **'Klór'**
  String get rrGasChlorine;

  /// No description provided for @rrGasMethane.
  ///
  /// In hu, this message translates to:
  /// **'Metán'**
  String get rrGasMethane;

  /// No description provided for @rrGasMethanol.
  ///
  /// In hu, this message translates to:
  /// **'Metanol'**
  String get rrGasMethanol;

  /// No description provided for @rrGasMethylSalicylate.
  ///
  /// In hu, this message translates to:
  /// **'Metil-szalicilát'**
  String get rrGasMethylSalicylate;

  /// No description provided for @rrGasNitricOxide.
  ///
  /// In hu, this message translates to:
  /// **'Nitrogén-monoxid'**
  String get rrGasNitricOxide;

  /// No description provided for @rrGasNitrogenDioxide.
  ///
  /// In hu, this message translates to:
  /// **'Nitrogén-dioxid'**
  String get rrGasNitrogenDioxide;

  /// No description provided for @rrGasNitrogenOxides.
  ///
  /// In hu, this message translates to:
  /// **'Nitrogén-oxidok'**
  String get rrGasNitrogenOxides;

  /// No description provided for @rrGasOxygen.
  ///
  /// In hu, this message translates to:
  /// **'Oxigén'**
  String get rrGasOxygen;

  /// No description provided for @rrGasOzone.
  ///
  /// In hu, this message translates to:
  /// **'Ózon'**
  String get rrGasOzone;

  /// No description provided for @rrGasPropane.
  ///
  /// In hu, this message translates to:
  /// **'Propán'**
  String get rrGasPropane;

  /// No description provided for @rrGasCarbonDioxide.
  ///
  /// In hu, this message translates to:
  /// **'Szén-dioxid'**
  String get rrGasCarbonDioxide;

  /// No description provided for @rrGasCarbonMonoxide.
  ///
  /// In hu, this message translates to:
  /// **'Szén-monoxid'**
  String get rrGasCarbonMonoxide;

  /// No description provided for @rrGasToluene.
  ///
  /// In hu, this message translates to:
  /// **'Toluol'**
  String get rrGasToluene;

  /// No description provided for @rrGasTributylPhosphate.
  ///
  /// In hu, this message translates to:
  /// **'Tributil-foszfát'**
  String get rrGasTributylPhosphate;

  /// No description provided for @measurementTypeMeteorology.
  ///
  /// In hu, this message translates to:
  /// **'Meteorológia'**
  String get measurementTypeMeteorology;

  /// No description provided for @measurementTypeGasMeasurement.
  ///
  /// In hu, this message translates to:
  /// **'Gázmérés'**
  String get measurementTypeGasMeasurement;

  /// No description provided for @mapAreaButtonTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Terület jelölése'**
  String get mapAreaButtonTooltip;

  /// No description provided for @mapAreaListTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Jelölt területek'**
  String get mapAreaListTooltip;

  /// No description provided for @mapAreaNewTitle.
  ///
  /// In hu, this message translates to:
  /// **'Új terület'**
  String get mapAreaNewTitle;

  /// No description provided for @mapAreaNameLabel.
  ///
  /// In hu, this message translates to:
  /// **'Név (pl. Felmért terület)'**
  String get mapAreaNameLabel;

  /// No description provided for @mapAreaNameRequired.
  ///
  /// In hu, this message translates to:
  /// **'Adja meg a terület nevét.'**
  String get mapAreaNameRequired;

  /// No description provided for @mapAreaShapeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Alakzat'**
  String get mapAreaShapeLabel;

  /// No description provided for @mapAreaPolygon.
  ///
  /// In hu, this message translates to:
  /// **'Poligon'**
  String get mapAreaPolygon;

  /// No description provided for @mapAreaCircle.
  ///
  /// In hu, this message translates to:
  /// **'Kör'**
  String get mapAreaCircle;

  /// No description provided for @mapAreaColorLabel.
  ///
  /// In hu, this message translates to:
  /// **'Szín'**
  String get mapAreaColorLabel;

  /// No description provided for @mapAreaStartDrawing.
  ///
  /// In hu, this message translates to:
  /// **'Rajzolás'**
  String get mapAreaStartDrawing;

  /// No description provided for @mapAreaHintPolygon.
  ///
  /// In hu, this message translates to:
  /// **'Koppintással jelölje a sarokpontokat, majd nyomja meg a Kész gombot.'**
  String get mapAreaHintPolygon;

  /// No description provided for @mapAreaHintCircle.
  ///
  /// In hu, this message translates to:
  /// **'Koppintással jelölje a középpontot, majd egy pontot a sugár megadásához.'**
  String get mapAreaHintCircle;

  /// No description provided for @mapAreaMinPointsError.
  ///
  /// In hu, this message translates to:
  /// **'Legalább 3 sarokpont kell.'**
  String get mapAreaMinPointsError;

  /// No description provided for @mapAreaCircleIncomplete.
  ///
  /// In hu, this message translates to:
  /// **'Jelölje meg a középpontot és a sugarat is.'**
  String get mapAreaCircleIncomplete;

  /// No description provided for @mapAreaUndo.
  ///
  /// In hu, this message translates to:
  /// **'Visszavonás'**
  String get mapAreaUndo;

  /// No description provided for @mapAreaDone.
  ///
  /// In hu, this message translates to:
  /// **'Kész'**
  String get mapAreaDone;

  /// No description provided for @mapAreaNoAreas.
  ///
  /// In hu, this message translates to:
  /// **'Nincs jelölt terület.'**
  String get mapAreaNoAreas;

  /// No description provided for @mapAreaDeleteConfirm.
  ///
  /// In hu, this message translates to:
  /// **'Törli a kijelölt területet?'**
  String get mapAreaDeleteConfirm;

  /// No description provided for @mapAreaDeleteTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Terület törlése'**
  String get mapAreaDeleteTooltip;

  /// No description provided for @unitConverterTitle.
  ///
  /// In hu, this message translates to:
  /// **'Mértékegység-váltó'**
  String get unitConverterTitle;

  /// No description provided for @unitConverterCategoryLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mennyiség'**
  String get unitConverterCategoryLabel;

  /// No description provided for @unitConverterValueLabel.
  ///
  /// In hu, this message translates to:
  /// **'Érték'**
  String get unitConverterValueLabel;

  /// No description provided for @unitConverterFromLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kiindulási egység'**
  String get unitConverterFromLabel;

  /// No description provided for @unitConverterMolarMassLabel.
  ///
  /// In hu, this message translates to:
  /// **'Moláris tömeg (g/mol)'**
  String get unitConverterMolarMassLabel;

  /// No description provided for @unitConverterMolarMassHint.
  ///
  /// In hu, this message translates to:
  /// **'Tömeg- és térfogat-koncentráció között a gáz moláris tömege kell, pl. CO: 28,01. Számítás 25 °C-on, 1 atm nyomáson.'**
  String get unitConverterMolarMassHint;

  /// No description provided for @unitConverterNeedsMolarMass.
  ///
  /// In hu, this message translates to:
  /// **'Adja meg a moláris tömeget a tömeg- és térfogat-egységek közötti számításhoz.'**
  String get unitConverterNeedsMolarMass;

  /// No description provided for @unitConverterEnterValue.
  ///
  /// In hu, this message translates to:
  /// **'Adjon meg egy értéket.'**
  String get unitConverterEnterValue;

  /// No description provided for @unitConverterTapHint.
  ///
  /// In hu, this message translates to:
  /// **'Koppintson egy sorra: az érték átíródik arra az egységre, és az lesz a kiindulási egység.'**
  String get unitConverterTapHint;

  /// No description provided for @unitConverterGasNote.
  ///
  /// In hu, this message translates to:
  /// **'A gázkoncentráció %LEL egysége nem váltható át, mert a gáz határértékétől függ.'**
  String get unitConverterGasNote;

  /// No description provided for @unitCatDose.
  ///
  /// In hu, this message translates to:
  /// **'Dózis'**
  String get unitCatDose;

  /// No description provided for @unitCatDoseRate.
  ///
  /// In hu, this message translates to:
  /// **'Dózisteljesítmény'**
  String get unitCatDoseRate;

  /// No description provided for @unitCatActivity.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás'**
  String get unitCatActivity;

  /// No description provided for @unitCatActivityConcentration.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitáskoncentráció'**
  String get unitCatActivityConcentration;

  /// No description provided for @unitCatSurfaceContamination.
  ///
  /// In hu, this message translates to:
  /// **'Felületi szennyezettség'**
  String get unitCatSurfaceContamination;

  /// No description provided for @unitCatCountRate.
  ///
  /// In hu, this message translates to:
  /// **'Beütésszám'**
  String get unitCatCountRate;

  /// No description provided for @unitCatLength.
  ///
  /// In hu, this message translates to:
  /// **'Hosszúság'**
  String get unitCatLength;

  /// No description provided for @unitCatArea.
  ///
  /// In hu, this message translates to:
  /// **'Terület'**
  String get unitCatArea;

  /// No description provided for @unitCatVolume.
  ///
  /// In hu, this message translates to:
  /// **'Térfogat'**
  String get unitCatVolume;

  /// No description provided for @unitCatMass.
  ///
  /// In hu, this message translates to:
  /// **'Tömeg'**
  String get unitCatMass;

  /// No description provided for @unitCatTemperature.
  ///
  /// In hu, this message translates to:
  /// **'Hőmérséklet'**
  String get unitCatTemperature;

  /// No description provided for @unitCatPressure.
  ///
  /// In hu, this message translates to:
  /// **'Nyomás'**
  String get unitCatPressure;

  /// No description provided for @unitCatSpeed.
  ///
  /// In hu, this message translates to:
  /// **'Sebesség'**
  String get unitCatSpeed;

  /// No description provided for @unitCatTime.
  ///
  /// In hu, this message translates to:
  /// **'Idő'**
  String get unitCatTime;

  /// No description provided for @unitCatIrradiance.
  ///
  /// In hu, this message translates to:
  /// **'Sugárzási teljesítmény'**
  String get unitCatIrradiance;

  /// No description provided for @unitCatRainRate.
  ///
  /// In hu, this message translates to:
  /// **'Csapadék-intenzitás'**
  String get unitCatRainRate;

  /// No description provided for @unitCatMassConcentration.
  ///
  /// In hu, this message translates to:
  /// **'Tömegkoncentráció (aeroszol)'**
  String get unitCatMassConcentration;

  /// No description provided for @unitCatGasConcentration.
  ///
  /// In hu, this message translates to:
  /// **'Gázkoncentráció'**
  String get unitCatGasConcentration;

  /// No description provided for @unitConverterGasPick.
  ///
  /// In hu, this message translates to:
  /// **'Gáz kiválasztása (kitölti a moláris tömeget)'**
  String get unitConverterGasPick;

  /// No description provided for @decayCalcTitle.
  ///
  /// In hu, this message translates to:
  /// **'Bomlás-számító'**
  String get decayCalcTitle;

  /// No description provided for @decayCalcIsotope.
  ///
  /// In hu, this message translates to:
  /// **'Izotóp'**
  String get decayCalcIsotope;

  /// No description provided for @decayCalcCustom.
  ///
  /// In hu, this message translates to:
  /// **'Egyéb (kézi felezési idő)'**
  String get decayCalcCustom;

  /// No description provided for @decayCalcHalfLife.
  ///
  /// In hu, this message translates to:
  /// **'Felezési idő'**
  String get decayCalcHalfLife;

  /// No description provided for @decayCalcInitialActivity.
  ///
  /// In hu, this message translates to:
  /// **'Kezdeti aktivitás'**
  String get decayCalcInitialActivity;

  /// No description provided for @decayCalcElapsed.
  ///
  /// In hu, this message translates to:
  /// **'Eltelt idő'**
  String get decayCalcElapsed;

  /// No description provided for @decayCalcTargetActivity.
  ///
  /// In hu, this message translates to:
  /// **'Célaktivitás'**
  String get decayCalcTargetActivity;

  /// No description provided for @decayCalcModeForward.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás t idő után'**
  String get decayCalcModeForward;

  /// No description provided for @decayCalcModeBackward.
  ///
  /// In hu, this message translates to:
  /// **'Idő a célaktivitásig'**
  String get decayCalcModeBackward;

  /// No description provided for @decayCalcDistance.
  ///
  /// In hu, this message translates to:
  /// **'Távolság (m, opcionális)'**
  String get decayCalcDistance;

  /// No description provided for @decayCalcResultActivity.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás'**
  String get decayCalcResultActivity;

  /// No description provided for @decayCalcResultRemaining.
  ///
  /// In hu, this message translates to:
  /// **'Megmaradt hányad'**
  String get decayCalcResultRemaining;

  /// No description provided for @decayCalcResultHalfLives.
  ///
  /// In hu, this message translates to:
  /// **'Felezési idők száma'**
  String get decayCalcResultHalfLives;

  /// No description provided for @decayCalcResultDoseRate.
  ///
  /// In hu, this message translates to:
  /// **'Dózisteljesítmény a távolságban'**
  String get decayCalcResultDoseRate;

  /// No description provided for @decayCalcResultTime.
  ///
  /// In hu, this message translates to:
  /// **'Szükséges idő'**
  String get decayCalcResultTime;

  /// No description provided for @decayCalcErrorTarget.
  ///
  /// In hu, this message translates to:
  /// **'A célaktivitásnak pozitívnak és kisebbnek kell lennie a kezdeti aktivitásnál.'**
  String get decayCalcErrorTarget;

  /// No description provided for @decayCalcNeedsInput.
  ///
  /// In hu, this message translates to:
  /// **'Adja meg a számokat.'**
  String get decayCalcNeedsInput;

  /// No description provided for @decayCalcNoHalfLife.
  ///
  /// In hu, this message translates to:
  /// **'Adja meg a felezési időt.'**
  String get decayCalcNoHalfLife;

  /// No description provided for @decayCalcNote.
  ///
  /// In hu, this message translates to:
  /// **'Tiszta exponenciális bomlás; a leánynuklidokat és a többi sugárzást nem veszi figyelembe.'**
  String get decayCalcNote;

  /// No description provided for @doseLimitTitle.
  ///
  /// In hu, this message translates to:
  /// **'Éves dózis-keret'**
  String get doseLimitTitle;

  /// No description provided for @doseLimitCategoryOccupational.
  ///
  /// In hu, this message translates to:
  /// **'Foglalkozásszerű'**
  String get doseLimitCategoryOccupational;

  /// No description provided for @doseLimitCategoryPublic.
  ///
  /// In hu, this message translates to:
  /// **'Lakosság'**
  String get doseLimitCategoryPublic;

  /// No description provided for @doseLimitSourceOah.
  ///
  /// In hu, this message translates to:
  /// **'OAH 2/2022 (IV. 29.) rendelet'**
  String get doseLimitSourceOah;

  /// No description provided for @doseLimitSourceIaea.
  ///
  /// In hu, this message translates to:
  /// **'IAEA GSR Part 3'**
  String get doseLimitSourceIaea;

  /// No description provided for @doseLimitUsedLabel.
  ///
  /// In hu, this message translates to:
  /// **'kihasználtság'**
  String get doseLimitUsedLabel;

  /// No description provided for @doseLimitStatusOk.
  ///
  /// In hu, this message translates to:
  /// **'keret rendben'**
  String get doseLimitStatusOk;

  /// No description provided for @doseLimitStatusWarning.
  ///
  /// In hu, this message translates to:
  /// **'figyelmeztetési szint elérve'**
  String get doseLimitStatusWarning;

  /// No description provided for @doseLimitStatusExceeded.
  ///
  /// In hu, this message translates to:
  /// **'keret túllépve'**
  String get doseLimitStatusExceeded;

  /// No description provided for @doseLimitNote.
  ///
  /// In hu, this message translates to:
  /// **'Egyéves összeg vizsgálata; az IAEA 5 éves átlagolása nincs figyelembe véve.'**
  String get doseLimitNote;

  /// No description provided for @displayUnitsHint.
  ///
  /// In hu, this message translates to:
  /// **'A megjelenítés és a jegyzőkönyv ezt használja. Az adatexport (CSV, ZIP) és a mentés mindig az eredeti, tárolt egységben marad.'**
  String get displayUnitsHint;

  /// No description provided for @displayDoseUnitLabel.
  ///
  /// In hu, this message translates to:
  /// **'Személyes dózis egysége'**
  String get displayDoseUnitLabel;

  /// No description provided for @displayDoseAutoOption.
  ///
  /// In hu, this message translates to:
  /// **'Automatikus (µSv, 1 mSv felett mSv)'**
  String get displayDoseAutoOption;

  /// No description provided for @displaySurfaceUnitLabel.
  ///
  /// In hu, this message translates to:
  /// **'Felületi szennyezettség egysége'**
  String get displaySurfaceUnitLabel;

  /// No description provided for @displayTemperatureUnitLabel.
  ///
  /// In hu, this message translates to:
  /// **'Hőmérséklet egysége'**
  String get displayTemperatureUnitLabel;

  /// No description provided for @displayPressureUnitLabel.
  ///
  /// In hu, this message translates to:
  /// **'Nyomás egysége'**
  String get displayPressureUnitLabel;

  /// No description provided for @displayWindUnitLabel.
  ///
  /// In hu, this message translates to:
  /// **'Szélsebesség egysége'**
  String get displayWindUnitLabel;

  /// No description provided for @protoTitle.
  ///
  /// In hu, this message translates to:
  /// **'Terepi sugárzásmérési jegyzőkönyv'**
  String get protoTitle;

  /// No description provided for @protoCompany.
  ///
  /// In hu, this message translates to:
  /// **'Cég'**
  String get protoCompany;

  /// No description provided for @protoSurveyName.
  ///
  /// In hu, this message translates to:
  /// **'Felmérés megnevezése'**
  String get protoSurveyName;

  /// No description provided for @protoLocation.
  ///
  /// In hu, this message translates to:
  /// **'Helyszín'**
  String get protoLocation;

  /// No description provided for @protoStarted.
  ///
  /// In hu, this message translates to:
  /// **'Felmérés kezdete'**
  String get protoStarted;

  /// No description provided for @protoClosed.
  ///
  /// In hu, this message translates to:
  /// **'Felmérés lezárása'**
  String get protoClosed;

  /// No description provided for @protoNotes.
  ///
  /// In hu, this message translates to:
  /// **'Megjegyzés'**
  String get protoNotes;

  /// No description provided for @protoOngoing.
  ///
  /// In hu, this message translates to:
  /// **'folyamatban'**
  String get protoOngoing;

  /// No description provided for @protoDate.
  ///
  /// In hu, this message translates to:
  /// **'Dátum'**
  String get protoDate;

  /// No description provided for @protoSignature.
  ///
  /// In hu, this message translates to:
  /// **'Aláírás'**
  String get protoSignature;

  /// No description provided for @protoSurveyedBy.
  ///
  /// In hu, this message translates to:
  /// **'Felmérést végezte'**
  String get protoSurveyedBy;

  /// No description provided for @protoColon.
  ///
  /// In hu, this message translates to:
  /// **': '**
  String get protoColon;

  /// No description provided for @protoDecimalSep.
  ///
  /// In hu, this message translates to:
  /// **','**
  String get protoDecimalSep;

  /// No description provided for @protoDateTimeFormat.
  ///
  /// In hu, this message translates to:
  /// **'yyyy.MM.dd HH:mm'**
  String get protoDateTimeFormat;

  /// No description provided for @protoDateFormat.
  ///
  /// In hu, this message translates to:
  /// **'yyyy.MM.dd'**
  String get protoDateFormat;

  /// No description provided for @protoPointsHeading.
  ///
  /// In hu, this message translates to:
  /// **'Mérési pontok'**
  String get protoPointsHeading;

  /// No description provided for @protoSourceHeading.
  ///
  /// In hu, this message translates to:
  /// **'Sugárforrás-elemzés'**
  String get protoSourceHeading;

  /// No description provided for @protoNoSourcePoints.
  ///
  /// In hu, this message translates to:
  /// **'Nincs forrással vagy aktivitás-becsléssel rendelkező mérési pont.'**
  String get protoNoSourcePoints;

  /// No description provided for @protoSourceNote.
  ///
  /// In hu, this message translates to:
  /// **'Csak a forrással vagy aktivitás-becsléssel rendelkező mérési pontok szerepelnek. A számított értékek tájékoztató jellegűek.'**
  String get protoSourceNote;

  /// No description provided for @protoDosimeterHeading.
  ///
  /// In hu, this message translates to:
  /// **'Doziméterek'**
  String get protoDosimeterHeading;

  /// No description provided for @protoVictimsHeading.
  ///
  /// In hu, this message translates to:
  /// **'Érintettek (áldozatok)'**
  String get protoVictimsHeading;

  /// No description provided for @protoAreasHeading.
  ///
  /// In hu, this message translates to:
  /// **'Jelölt területek'**
  String get protoAreasHeading;

  /// No description provided for @protoMeteoHeading.
  ///
  /// In hu, this message translates to:
  /// **'Meteorológia'**
  String get protoMeteoHeading;

  /// No description provided for @protoGasHeading.
  ///
  /// In hu, this message translates to:
  /// **'Gázmérés'**
  String get protoGasHeading;

  /// No description provided for @protoPhotosHeading.
  ///
  /// In hu, this message translates to:
  /// **'Fényképek'**
  String get protoPhotosHeading;

  /// No description provided for @protoScreenshotsHeading.
  ///
  /// In hu, this message translates to:
  /// **'Képernyőképek'**
  String get protoScreenshotsHeading;

  /// No description provided for @protoPhotoUnreadable.
  ///
  /// In hu, this message translates to:
  /// **'(a fénykép nem olvasható)'**
  String get protoPhotoUnreadable;

  /// No description provided for @protoNoDosimeter.
  ///
  /// In hu, this message translates to:
  /// **'Nincs felvett doziméter'**
  String get protoNoDosimeter;

  /// No description provided for @protoYes.
  ///
  /// In hu, this message translates to:
  /// **'igen'**
  String get protoYes;

  /// No description provided for @protoNo.
  ///
  /// In hu, this message translates to:
  /// **'nem'**
  String get protoNo;

  /// No description provided for @protoColType.
  ///
  /// In hu, this message translates to:
  /// **'Típus'**
  String get protoColType;

  /// No description provided for @protoColValue.
  ///
  /// In hu, this message translates to:
  /// **'Érték'**
  String get protoColValue;

  /// No description provided for @protoColUnit.
  ///
  /// In hu, this message translates to:
  /// **'Egység'**
  String get protoColUnit;

  /// No description provided for @protoColDistance.
  ///
  /// In hu, this message translates to:
  /// **'Táv. forrástól ({unit})'**
  String protoColDistance(String unit);

  /// No description provided for @protoColInstrument.
  ///
  /// In hu, this message translates to:
  /// **'Műszer'**
  String get protoColInstrument;

  /// No description provided for @protoColGps.
  ///
  /// In hu, this message translates to:
  /// **'GPS koordináta'**
  String get protoColGps;

  /// No description provided for @protoColGpsAccuracy.
  ///
  /// In hu, this message translates to:
  /// **'GPS pontosság ({unit})'**
  String protoColGpsAccuracy(String unit);

  /// No description provided for @protoColTime.
  ///
  /// In hu, this message translates to:
  /// **'Időpont'**
  String get protoColTime;

  /// No description provided for @protoColPhoto.
  ///
  /// In hu, this message translates to:
  /// **'Fénykép fájl'**
  String get protoColPhoto;

  /// No description provided for @protoColEstActivity.
  ///
  /// In hu, this message translates to:
  /// **'Becsült aktivitás (mérésből)'**
  String get protoColEstActivity;

  /// No description provided for @protoColAttached.
  ///
  /// In hu, this message translates to:
  /// **'Hozzárendelt forrás(ok)'**
  String get protoColAttached;

  /// No description provided for @protoColCalcTotal.
  ///
  /// In hu, this message translates to:
  /// **'Számított dózisteljesítmény'**
  String get protoColCalcTotal;

  /// No description provided for @protoColMeasured.
  ///
  /// In hu, this message translates to:
  /// **'Mért dózisteljesítmény'**
  String get protoColMeasured;

  /// No description provided for @protoColDiff.
  ///
  /// In hu, this message translates to:
  /// **'Eltérés'**
  String get protoColDiff;

  /// No description provided for @protoColIdentifier.
  ///
  /// In hu, this message translates to:
  /// **'Azonosító'**
  String get protoColIdentifier;

  /// No description provided for @protoColWearer.
  ///
  /// In hu, this message translates to:
  /// **'Viselő'**
  String get protoColWearer;

  /// No description provided for @protoColReading.
  ///
  /// In hu, this message translates to:
  /// **'Állás (kezdő → záró)'**
  String get protoColReading;

  /// No description provided for @protoColDose.
  ///
  /// In hu, this message translates to:
  /// **'Dózis'**
  String get protoColDose;

  /// No description provided for @protoColCounted.
  ///
  /// In hu, this message translates to:
  /// **'Beszámít'**
  String get protoColCounted;

  /// No description provided for @protoColFormula.
  ///
  /// In hu, this message translates to:
  /// **'Képlet'**
  String get protoColFormula;

  /// No description provided for @protoColName.
  ///
  /// In hu, this message translates to:
  /// **'Név'**
  String get protoColName;

  /// No description provided for @protoColTriage.
  ///
  /// In hu, this message translates to:
  /// **'Triázs'**
  String get protoColTriage;

  /// No description provided for @protoColInjuries.
  ///
  /// In hu, this message translates to:
  /// **'Sérülések'**
  String get protoColInjuries;

  /// No description provided for @protoColIllnesses.
  ///
  /// In hu, this message translates to:
  /// **'Betegségek'**
  String get protoColIllnesses;

  /// No description provided for @protoColAreaName.
  ///
  /// In hu, this message translates to:
  /// **'Terület megnevezése'**
  String get protoColAreaName;

  /// No description provided for @protoColShape.
  ///
  /// In hu, this message translates to:
  /// **'Alakzat'**
  String get protoColShape;

  /// No description provided for @protoColGeometry.
  ///
  /// In hu, this message translates to:
  /// **'Geometria'**
  String get protoColGeometry;

  /// No description provided for @protoColAreaSize.
  ///
  /// In hu, this message translates to:
  /// **'Felület (m²)'**
  String get protoColAreaSize;

  /// No description provided for @protoColTemp.
  ///
  /// In hu, this message translates to:
  /// **'Hőm. ({unit})'**
  String protoColTemp(String unit);

  /// No description provided for @protoColHumidity.
  ///
  /// In hu, this message translates to:
  /// **'Pára (%)'**
  String get protoColHumidity;

  /// No description provided for @protoColPressure.
  ///
  /// In hu, this message translates to:
  /// **'Nyomás ({unit})'**
  String protoColPressure(String unit);

  /// No description provided for @protoColWind.
  ///
  /// In hu, this message translates to:
  /// **'Szél ({unit})'**
  String protoColWind(String unit);

  /// No description provided for @protoColWindDir.
  ///
  /// In hu, this message translates to:
  /// **'Szélirány (°)'**
  String get protoColWindDir;

  /// No description provided for @protoColGust.
  ///
  /// In hu, this message translates to:
  /// **'Széllökés ({unit})'**
  String protoColGust(String unit);

  /// No description provided for @protoColPrecip.
  ///
  /// In hu, this message translates to:
  /// **'Csapadék'**
  String get protoColPrecip;

  /// No description provided for @protoColPrecipIntensity.
  ///
  /// In hu, this message translates to:
  /// **'Csapadék int. (mm/h)'**
  String get protoColPrecipIntensity;

  /// No description provided for @protoColSolar.
  ///
  /// In hu, this message translates to:
  /// **'Napsugárzás (W/m²)'**
  String get protoColSolar;

  /// No description provided for @protoColCloud.
  ///
  /// In hu, this message translates to:
  /// **'Felhőzet (okta)'**
  String get protoColCloud;

  /// No description provided for @protoColVisibility.
  ///
  /// In hu, this message translates to:
  /// **'Látástáv. (m)'**
  String get protoColVisibility;

  /// No description provided for @protoColSoil.
  ///
  /// In hu, this message translates to:
  /// **'Talajnedv. (%)'**
  String get protoColSoil;

  /// No description provided for @protoColAerosol.
  ///
  /// In hu, this message translates to:
  /// **'Aeroszol (µg/m³)'**
  String get protoColAerosol;

  /// No description provided for @protoColOther.
  ///
  /// In hu, this message translates to:
  /// **'Egyéb'**
  String get protoColOther;

  /// No description provided for @protoShapePolygon.
  ///
  /// In hu, this message translates to:
  /// **'Poligon'**
  String get protoShapePolygon;

  /// No description provided for @protoShapeCircle.
  ///
  /// In hu, this message translates to:
  /// **'Kör'**
  String get protoShapeCircle;

  /// No description provided for @protoCornerPoints.
  ///
  /// In hu, this message translates to:
  /// **'{count} sarokpont'**
  String protoCornerPoints(String count);

  /// No description provided for @protoCenterRadius.
  ///
  /// In hu, this message translates to:
  /// **'középpont: {lat}, {lon}; sugár: {radius} m'**
  String protoCenterRadius(String lat, String lon, String radius);

  /// No description provided for @protoPersonDose.
  ///
  /// In hu, this message translates to:
  /// **'{name} (dózis: {total})'**
  String protoPersonDose(String name, String total);

  /// No description provided for @protoPersonDoseBreakdown.
  ///
  /// In hu, this message translates to:
  /// **'{name} (dózis: {total} – {breakdown})'**
  String protoPersonDoseBreakdown(String name, String total, String breakdown);

  /// No description provided for @protoDoseSession.
  ///
  /// In hu, this message translates to:
  /// **'felmérési {dose}'**
  String protoDoseSession(String dose);

  /// No description provided for @protoDoseDosimeter.
  ///
  /// In hu, this message translates to:
  /// **'doziméter {dose}'**
  String protoDoseDosimeter(String dose);

  /// No description provided for @protoInstrumentWithSerial.
  ///
  /// In hu, this message translates to:
  /// **'{name} (s/n: {serial})'**
  String protoInstrumentWithSerial(String name, String serial);

  /// No description provided for @protoCalibValidUntil.
  ///
  /// In hu, this message translates to:
  /// **'érvényes: {date}-ig'**
  String protoCalibValidUntil(String date);

  /// No description provided for @protoCalibCertificate.
  ///
  /// In hu, this message translates to:
  /// **'bizonylat: {number}'**
  String protoCalibCertificate(String number);

  /// No description provided for @protoCalibExpiredAtMeasure.
  ///
  /// In hu, this message translates to:
  /// **' – LEJÁRT a mérés időpontjában'**
  String get protoCalibExpiredAtMeasure;

  /// No description provided for @protoCalibFallback.
  ///
  /// In hu, this message translates to:
  /// **'Kalibráció érvényes: {date}-ig'**
  String protoCalibFallback(String date);

  /// No description provided for @protoUnshielded.
  ///
  /// In hu, this message translates to:
  /// **'árnyékolás nélkül'**
  String get protoUnshielded;

  /// No description provided for @protoShieldedActivity.
  ///
  /// In hu, this message translates to:
  /// **'árnyékolt: {activity}'**
  String protoShieldedActivity(String activity);

  /// No description provided for @protoInputData.
  ///
  /// In hu, this message translates to:
  /// **'Bemenő adatok: mért {measured}, távolság {distance}'**
  String protoInputData(String measured, String distance);

  /// No description provided for @protoShieldingInline.
  ///
  /// In hu, this message translates to:
  /// **'árnyékolás'**
  String get protoShieldingInline;

  /// No description provided for @protoTransmission.
  ///
  /// In hu, this message translates to:
  /// **'áteresztés T = {value}'**
  String protoTransmission(String value);

  /// No description provided for @protoNuclideIdPrefix.
  ///
  /// In hu, this message translates to:
  /// **'Nuklid-azonosítás: {text}'**
  String protoNuclideIdPrefix(String text);

  /// No description provided for @protoShotMap.
  ///
  /// In hu, this message translates to:
  /// **'Térkép'**
  String get protoShotMap;

  /// No description provided for @protoShotList.
  ///
  /// In hu, this message translates to:
  /// **'Pontok listája'**
  String get protoShotList;

  /// No description provided for @protoPhotoCaption.
  ///
  /// In hu, this message translates to:
  /// **'{index}. pont · {type} · {location} · {time}'**
  String protoPhotoCaption(
    String index,
    String type,
    String location,
    String time,
  );

  /// No description provided for @mapMeasureTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Távolságmérés'**
  String get mapMeasureTooltip;

  /// No description provided for @mapMeasureHint.
  ///
  /// In hu, this message translates to:
  /// **'Koppints két pontra a vonalhoz. A vonal címkéjére koppintva kijelölheted, színezheted vagy törölheted.'**
  String get mapMeasureHint;

  /// No description provided for @mapMeasureClear.
  ///
  /// In hu, this message translates to:
  /// **'Összes törlése'**
  String get mapMeasureClear;

  /// No description provided for @mapMeasureDeleteSelected.
  ///
  /// In hu, this message translates to:
  /// **'Kijelölt törlése'**
  String get mapMeasureDeleteSelected;

  /// No description provided for @measurementTypeActivity.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás'**
  String get measurementTypeActivity;

  /// No description provided for @measurementTypeActivityConcentration.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitáskoncentráció'**
  String get measurementTypeActivityConcentration;

  /// No description provided for @measurementTypeSpectrum.
  ///
  /// In hu, this message translates to:
  /// **'Spektrum'**
  String get measurementTypeSpectrum;

  /// No description provided for @spectrumKindLabel.
  ///
  /// In hu, this message translates to:
  /// **'Spektrum típusa'**
  String get spectrumKindLabel;

  /// No description provided for @spectrumKindAlpha.
  ///
  /// In hu, this message translates to:
  /// **'Alfa'**
  String get spectrumKindAlpha;

  /// No description provided for @spectrumKindBeta.
  ///
  /// In hu, this message translates to:
  /// **'Béta'**
  String get spectrumKindBeta;

  /// No description provided for @spectrumKindGamma.
  ///
  /// In hu, this message translates to:
  /// **'Gamma'**
  String get spectrumKindGamma;

  /// No description provided for @spectrumFileButton.
  ///
  /// In hu, this message translates to:
  /// **'Spektrumfájl (N42) kiválasztása'**
  String get spectrumFileButton;

  /// No description provided for @spectrumFileChangeButton.
  ///
  /// In hu, this message translates to:
  /// **'Spektrumfájl cseréje'**
  String get spectrumFileChangeButton;

  /// No description provided for @spectrumFileRequiredError.
  ///
  /// In hu, this message translates to:
  /// **'Válassz spektrumfájlt (N42), vagy fotózd le a spektrumot.'**
  String get spectrumFileRequiredError;

  /// No description provided for @spectrumParseError.
  ///
  /// In hu, this message translates to:
  /// **'A fájl nem olvasható N42 spektrumként (tömörített vagy hibás formátum).'**
  String get spectrumParseError;

  /// No description provided for @spectrumLogScaleLabel.
  ///
  /// In hu, this message translates to:
  /// **'Logaritmikus skála'**
  String get spectrumLogScaleLabel;

  /// No description provided for @spectrumChannelAxis.
  ///
  /// In hu, this message translates to:
  /// **'Csatorna'**
  String get spectrumChannelAxis;

  /// No description provided for @spectrumEnergyAxis.
  ///
  /// In hu, this message translates to:
  /// **'Energia'**
  String get spectrumEnergyAxis;

  /// No description provided for @spectrumSummaryText.
  ///
  /// In hu, this message translates to:
  /// **'{kind} · {channels} csatorna · élő idő {liveTime} · {counts} beütés'**
  String spectrumSummaryText(
    String kind,
    String channels,
    String liveTime,
    String counts,
  );

  /// No description provided for @spectrumNoFileLabel.
  ///
  /// In hu, this message translates to:
  /// **'Nincs spektrumfájl'**
  String get spectrumNoFileLabel;

  /// No description provided for @basisKindLabel.
  ///
  /// In hu, this message translates to:
  /// **'Minta alapja'**
  String get basisKindLabel;

  /// No description provided for @basisMass.
  ///
  /// In hu, this message translates to:
  /// **'Tömeg'**
  String get basisMass;

  /// No description provided for @basisVolume.
  ///
  /// In hu, this message translates to:
  /// **'Térfogat'**
  String get basisVolume;

  /// No description provided for @basisArea.
  ///
  /// In hu, this message translates to:
  /// **'Felület'**
  String get basisArea;

  /// No description provided for @basisAmountLabel.
  ///
  /// In hu, this message translates to:
  /// **'Minta mennyisége'**
  String get basisAmountLabel;

  /// No description provided for @concentrationCalcTitle.
  ///
  /// In hu, this message translates to:
  /// **'Koncentráció számítása összes aktivitásból'**
  String get concentrationCalcTitle;

  /// No description provided for @concentrationTotalActivityLabel.
  ///
  /// In hu, this message translates to:
  /// **'Összes aktivitás'**
  String get concentrationTotalActivityLabel;

  /// No description provided for @concentrationCalcButton.
  ///
  /// In hu, this message translates to:
  /// **'Számítás a mezőbe'**
  String get concentrationCalcButton;

  /// No description provided for @concentrationCalcError.
  ///
  /// In hu, this message translates to:
  /// **'Adj meg érvényes összes aktivitást és pozitív minta mennyiséget.'**
  String get concentrationCalcError;

  /// No description provided for @protoSpectrumCaption.
  ///
  /// In hu, this message translates to:
  /// **'Spektrum #{idx} ({kind}): {location}'**
  String protoSpectrumCaption(String idx, String kind, String location);

  /// No description provided for @protoSpectrumFile.
  ///
  /// In hu, this message translates to:
  /// **'Spektrumfájl: {name}'**
  String protoSpectrumFile(String name);

  /// No description provided for @spectrumKindNeutron.
  ///
  /// In hu, this message translates to:
  /// **'Neutron'**
  String get spectrumKindNeutron;

  /// No description provided for @basisMassSettingLabel.
  ///
  /// In hu, this message translates to:
  /// **'Alapértelmezett tömegegység (koncentráció)'**
  String get basisMassSettingLabel;

  /// No description provided for @basisVolumeSettingLabel.
  ///
  /// In hu, this message translates to:
  /// **'Alapértelmezett térfogategység (koncentráció)'**
  String get basisVolumeSettingLabel;

  /// No description provided for @basisAreaSettingLabel.
  ///
  /// In hu, this message translates to:
  /// **'Alapértelmezett felületegység (koncentráció)'**
  String get basisAreaSettingLabel;

  /// No description provided for @spectrumChooseTitle.
  ///
  /// In hu, this message translates to:
  /// **'Több spektrum van a fájlban – válassz egyet'**
  String get spectrumChooseTitle;

  /// No description provided for @csvHeaderBasis.
  ///
  /// In hu, this message translates to:
  /// **'Minta (mennyiség és egység)'**
  String get csvHeaderBasis;

  /// No description provided for @csvHeaderSpectrum.
  ///
  /// In hu, this message translates to:
  /// **'Spektrum (típus; csatornák; élő idő; beütés)'**
  String get csvHeaderSpectrum;

  /// No description provided for @measurementTypeCountRate.
  ///
  /// In hu, this message translates to:
  /// **'Beütésszám'**
  String get measurementTypeCountRate;

  /// No description provided for @radiationAlpha.
  ///
  /// In hu, this message translates to:
  /// **'Alfa'**
  String get radiationAlpha;

  /// No description provided for @radiationBeta.
  ///
  /// In hu, this message translates to:
  /// **'Béta'**
  String get radiationBeta;

  /// No description provided for @radiationGamma.
  ///
  /// In hu, this message translates to:
  /// **'Gamma'**
  String get radiationGamma;

  /// No description provided for @radiationNeutron.
  ///
  /// In hu, this message translates to:
  /// **'Neutron'**
  String get radiationNeutron;

  /// No description provided for @radiationKindLabel.
  ///
  /// In hu, this message translates to:
  /// **'Sugárzás típusa'**
  String get radiationKindLabel;

  /// No description provided for @doseQuantityLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mennyiség'**
  String get doseQuantityLabel;

  /// No description provided for @doseQuantityH10.
  ///
  /// In hu, this message translates to:
  /// **'Környezeti dózisegyenérték-teljesítmény (H*(10))'**
  String get doseQuantityH10;

  /// No description provided for @doseQuantityHp.
  ///
  /// In hu, this message translates to:
  /// **'Személyi dózisegyenérték-teljesítmény (Hp(d))'**
  String get doseQuantityHp;

  /// No description provided for @doseQuantityHprime.
  ///
  /// In hu, this message translates to:
  /// **'Irányított dózisegyenérték-teljesítmény (H\'(d,Ω))'**
  String get doseQuantityHprime;

  /// No description provided for @doseQuantityKerma.
  ///
  /// In hu, this message translates to:
  /// **'Levegőben közölt dózisteljesítmény (K)'**
  String get doseQuantityKerma;

  /// No description provided for @doseDepthLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mélység (d, mm)'**
  String get doseDepthLabel;

  /// No description provided for @csvHeaderRadiation.
  ///
  /// In hu, this message translates to:
  /// **'Sugárzás'**
  String get csvHeaderRadiation;

  /// No description provided for @csvHeaderQuantity.
  ///
  /// In hu, this message translates to:
  /// **'Mennyiség (dózis)'**
  String get csvHeaderQuantity;

  /// No description provided for @surveyPurposeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Felmérés célja'**
  String get surveyPurposeLabel;

  /// No description provided for @surveyPurposeGeneral.
  ///
  /// In hu, this message translates to:
  /// **'Általános (nincs cél)'**
  String get surveyPurposeGeneral;

  /// No description provided for @purposeWaste.
  ///
  /// In hu, this message translates to:
  /// **'Hulladék felmérés'**
  String get purposeWaste;

  /// No description provided for @purposeEnvironmental.
  ///
  /// In hu, this message translates to:
  /// **'Környezeti mérés'**
  String get purposeEnvironmental;

  /// No description provided for @purposeAccident.
  ///
  /// In hu, this message translates to:
  /// **'Baleseti helyszínelés'**
  String get purposeAccident;

  /// No description provided for @purposeSampling.
  ///
  /// In hu, this message translates to:
  /// **'Minta begyűjtés'**
  String get purposeSampling;

  /// No description provided for @protocolFieldsTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Jegyzőkönyv mezői'**
  String get protocolFieldsTooltip;

  /// No description provided for @protocolFieldsTitle.
  ///
  /// In hu, this message translates to:
  /// **'Jegyzőkönyv mezői'**
  String get protocolFieldsTitle;

  /// No description provided for @protocolFieldsWasteSection.
  ///
  /// In hu, this message translates to:
  /// **'Hulladékcsomag adatai'**
  String get protocolFieldsWasteSection;

  /// No description provided for @protocolFieldsCustomSection.
  ///
  /// In hu, this message translates to:
  /// **'Egyedi mezők'**
  String get protocolFieldsCustomSection;

  /// No description provided for @addCustomFieldButton.
  ///
  /// In hu, this message translates to:
  /// **'Mező hozzáadása'**
  String get addCustomFieldButton;

  /// No description provided for @customFieldNameLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mező neve'**
  String get customFieldNameLabel;

  /// No description provided for @customFieldValueLabel.
  ///
  /// In hu, this message translates to:
  /// **'Érték'**
  String get customFieldValueLabel;

  /// No description provided for @registryClassificationTitle.
  ///
  /// In hu, this message translates to:
  /// **'Nyilvántartás összesítése'**
  String get registryClassificationTitle;

  /// No description provided for @sourceNotifyLabel.
  ///
  /// In hu, this message translates to:
  /// **'Lejárati értesítés ehhez a forráshoz'**
  String get sourceNotifyLabel;

  /// No description provided for @activityUnknownCalcWarning.
  ///
  /// In hu, this message translates to:
  /// **'Az aktivitás vagy a vonatkozási dátum nem ismert, ezért nincs számolt dózisteljesítmény.'**
  String get activityUnknownCalcWarning;

  /// No description provided for @surveyClassEmpty.
  ///
  /// In hu, this message translates to:
  /// **'Ebben a felmérésben nincs forrás. Rendelj forrást egy mérési ponthoz, vagy vedd fel talált forrásként.'**
  String get surveyClassEmpty;

  /// No description provided for @surveyClassNoRSum.
  ///
  /// In hu, this message translates to:
  /// **'Nincs számolható R: nincs bevont forrás, vagy egyiknek sincs ismert aktivitása és nuklidja.'**
  String get surveyClassNoRSum;

  /// No description provided for @surveyClassLowerBound.
  ///
  /// In hu, this message translates to:
  /// **'Hiányos adat: a kategória csak alsó becslés. A hiányzó források szigorúbb szintet indokolhatnak.'**
  String get surveyClassLowerBound;

  /// No description provided for @surveyClassIncompleteSource.
  ///
  /// In hu, this message translates to:
  /// **'Hiányos adat: nincs aktivitás vagy nuklid, ezért nem számít bele az összegbe.'**
  String get surveyClassIncompleteSource;

  /// No description provided for @surveyClassCalcDate.
  ///
  /// In hu, this message translates to:
  /// **'Számítás dátuma'**
  String get surveyClassCalcDate;

  /// No description provided for @surveyClassCalcDateDefault.
  ///
  /// In hu, this message translates to:
  /// **'Alapértelmezett: a felmérés kezdete'**
  String get surveyClassCalcDateDefault;

  /// No description provided for @surveyClassIncluded.
  ///
  /// In hu, this message translates to:
  /// **'Bekerül a felmérés besorolásába'**
  String get surveyClassIncluded;

  /// No description provided for @foundSourceButton.
  ///
  /// In hu, this message translates to:
  /// **'Talált forrás felvétele'**
  String get foundSourceButton;

  /// No description provided for @foundSourceTitle.
  ///
  /// In hu, this message translates to:
  /// **'Talált forrás'**
  String get foundSourceTitle;

  /// No description provided for @foundSourceNuclideLabel.
  ///
  /// In hu, this message translates to:
  /// **'Nuklid'**
  String get foundSourceNuclideLabel;

  /// No description provided for @foundSourceActivityLabel.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás'**
  String get foundSourceActivityLabel;

  /// No description provided for @foundSourceOriginLabel.
  ///
  /// In hu, this message translates to:
  /// **'Eredet'**
  String get foundSourceOriginLabel;

  /// No description provided for @foundSourceAddNuclide.
  ///
  /// In hu, this message translates to:
  /// **'Nuklid hozzáadása'**
  String get foundSourceAddNuclide;

  /// No description provided for @foundSourceUnknownHint.
  ///
  /// In hu, this message translates to:
  /// **'Ha az aktivitás vagy az összetétel nem ismert, hagyd üresen. Az ilyen forrás nem számít bele a besorolás összegébe, csak jelzett.'**
  String get foundSourceUnknownHint;

  /// No description provided for @foundSourceOriginMeasurement.
  ///
  /// In hu, this message translates to:
  /// **'Dózisból becsült'**
  String get foundSourceOriginMeasurement;

  /// No description provided for @foundSourceOriginShielded.
  ///
  /// In hu, this message translates to:
  /// **'Dózisból, árnyékolással'**
  String get foundSourceOriginShielded;

  /// No description provided for @foundSourceOriginSpectrum.
  ///
  /// In hu, this message translates to:
  /// **'Spektrumból'**
  String get foundSourceOriginSpectrum;

  /// No description provided for @foundSourceOriginManual.
  ///
  /// In hu, this message translates to:
  /// **'Kézzel'**
  String get foundSourceOriginManual;

  /// No description provided for @foundSourceNuclideRequiredError.
  ///
  /// In hu, this message translates to:
  /// **'Add meg a nuklid nevét, vagy töröld a sort.'**
  String get foundSourceNuclideRequiredError;

  /// No description provided for @foundSourceNoDistanceError.
  ///
  /// In hu, this message translates to:
  /// **'Add meg a távolságot a forrástól.'**
  String get foundSourceNoDistanceError;

  /// No description provided for @removeFieldTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Mező törlése'**
  String get removeFieldTooltip;

  /// No description provided for @protocolFieldPackageId.
  ///
  /// In hu, this message translates to:
  /// **'Csomagazonosító'**
  String get protocolFieldPackageId;

  /// No description provided for @protocolFieldMassKg.
  ///
  /// In hu, this message translates to:
  /// **'Tömeg (kg)'**
  String get protocolFieldMassKg;

  /// No description provided for @protocolFieldOrigin.
  ///
  /// In hu, this message translates to:
  /// **'Eredet (épület, helyiség)'**
  String get protocolFieldOrigin;

  /// No description provided for @protocolFieldHalfLife.
  ///
  /// In hu, this message translates to:
  /// **'Felezési idő kategória'**
  String get protocolFieldHalfLife;

  /// No description provided for @protocolFieldContainer.
  ///
  /// In hu, this message translates to:
  /// **'Csomagolóeszköz'**
  String get protocolFieldContainer;

  /// No description provided for @protocolFieldStorage.
  ///
  /// In hu, this message translates to:
  /// **'Tárolási hely'**
  String get protocolFieldStorage;

  /// No description provided for @protocolFieldBetaWork.
  ///
  /// In hu, this message translates to:
  /// **'Béta-izotópos munka'**
  String get protocolFieldBetaWork;

  /// No description provided for @protocolFieldWipeResult.
  ///
  /// In hu, this message translates to:
  /// **'Dörzsminta eredménye'**
  String get protocolFieldWipeResult;

  /// No description provided for @protocolFieldWasteCategory.
  ///
  /// In hu, this message translates to:
  /// **'Besorolás (VLLW / LLW / ILW)'**
  String get protocolFieldWasteCategory;

  /// No description provided for @protocolFieldMeasuredBy.
  ///
  /// In hu, this message translates to:
  /// **'Mérést végezte'**
  String get protocolFieldMeasuredBy;

  /// No description provided for @halfLifeVeryShort.
  ///
  /// In hu, this message translates to:
  /// **'Nagyon rövid (< 65 nap)'**
  String get halfLifeVeryShort;

  /// No description provided for @halfLifeShortMedium.
  ///
  /// In hu, this message translates to:
  /// **'Rövid–közepes (≤ 30 év)'**
  String get halfLifeShortMedium;

  /// No description provided for @halfLifeLong.
  ///
  /// In hu, this message translates to:
  /// **'Hosszú (> 30 év)'**
  String get halfLifeLong;

  /// No description provided for @answerYes.
  ///
  /// In hu, this message translates to:
  /// **'Igen'**
  String get answerYes;

  /// No description provided for @answerNo.
  ///
  /// In hu, this message translates to:
  /// **'Nem'**
  String get answerNo;

  /// No description provided for @protoFieldsHeading.
  ///
  /// In hu, this message translates to:
  /// **'Kiegészítő adatok'**
  String get protoFieldsHeading;

  /// No description provided for @protoFieldsColField.
  ///
  /// In hu, this message translates to:
  /// **'Mező'**
  String get protoFieldsColField;

  /// No description provided for @protoFieldsColValue.
  ///
  /// In hu, this message translates to:
  /// **'Érték'**
  String get protoFieldsColValue;

  /// No description provided for @wasteLimitLabel.
  ///
  /// In hu, this message translates to:
  /// **'Légkerma-határérték (10 cm, 10 mGy/h)'**
  String get wasteLimitLabel;

  /// No description provided for @wasteLimitNoKerma.
  ///
  /// In hu, this message translates to:
  /// **'Nincs légkerma (K) mérés, a határérték nem ellenőrizhető'**
  String get wasteLimitNoKerma;

  /// No description provided for @wasteLimitNoValidPoint.
  ///
  /// In hu, this message translates to:
  /// **'Nincs 10 cm-nél közelebb mért légkerma-pont'**
  String get wasteLimitNoValidPoint;

  /// No description provided for @wasteLimitMaxPrefix.
  ///
  /// In hu, this message translates to:
  /// **'legnagyobb'**
  String get wasteLimitMaxPrefix;

  /// No description provided for @wasteLimitOk.
  ///
  /// In hu, this message translates to:
  /// **'megfelel'**
  String get wasteLimitOk;

  /// No description provided for @wasteLimitExceeded.
  ///
  /// In hu, this message translates to:
  /// **'nem felel meg'**
  String get wasteLimitExceeded;

  /// No description provided for @wasteLimitOtherNote.
  ///
  /// In hu, this message translates to:
  /// **'H*(10)/Hp pontok nem hasonlíthatók össze'**
  String get wasteLimitOtherNote;

  /// No description provided for @wasteIsotopesLabel.
  ///
  /// In hu, this message translates to:
  /// **'Nuklidok'**
  String get wasteIsotopesLabel;

  /// No description provided for @wasteNoIsotopes.
  ///
  /// In hu, this message translates to:
  /// **'Nincs nuklid megadva'**
  String get wasteNoIsotopes;

  /// No description provided for @wasteIsotopeRowLabel.
  ///
  /// In hu, this message translates to:
  /// **'Nuklid'**
  String get wasteIsotopeRowLabel;

  /// No description provided for @wasteHalfLifeLe30.
  ///
  /// In hu, this message translates to:
  /// **'T½ ≤ 30 év'**
  String get wasteHalfLifeLe30;

  /// No description provided for @wasteHalfLifeGt30.
  ///
  /// In hu, this message translates to:
  /// **'T½ > 30 év'**
  String get wasteHalfLifeGt30;

  /// No description provided for @wasteSLabel.
  ///
  /// In hu, this message translates to:
  /// **'S-érték (Σ AK_i / SMEAK_i)'**
  String get wasteSLabel;

  /// No description provided for @wasteSNotComputable.
  ///
  /// In hu, this message translates to:
  /// **'nem számítható (hiányzó tömeg, aktivitás vagy SMEAK-érték)'**
  String get wasteSNotComputable;

  /// No description provided for @wasteCategoryLabel.
  ///
  /// In hu, this message translates to:
  /// **'Besorolás (tájékoztató)'**
  String get wasteCategoryLabel;

  /// No description provided for @isotopesSectionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Nuklidok és aktivitás'**
  String get isotopesSectionTitle;

  /// No description provided for @isotopeNameLabel.
  ///
  /// In hu, this message translates to:
  /// **'Nuklid (pl. Co-60)'**
  String get isotopeNameLabel;

  /// No description provided for @isotopeActivityLabel.
  ///
  /// In hu, this message translates to:
  /// **'Aktivitás (Bq)'**
  String get isotopeActivityLabel;

  /// No description provided for @isotopeHalfLifeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Felezési idő'**
  String get isotopeHalfLifeLabel;

  /// No description provided for @addIsotopeButton.
  ///
  /// In hu, this message translates to:
  /// **'Nuklid hozzáadása'**
  String get addIsotopeButton;

  /// No description provided for @removeIsotopeTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Nuklid törlése'**
  String get removeIsotopeTooltip;

  /// No description provided for @purposeDecommissioning.
  ///
  /// In hu, this message translates to:
  /// **'Inaktívvá nyilvánítás (felügyelet megszüntetése)'**
  String get purposeDecommissioning;

  /// No description provided for @protocolFieldsDecomSection.
  ///
  /// In hu, this message translates to:
  /// **'Inaktívvá nyilvánítás adatai'**
  String get protocolFieldsDecomSection;

  /// No description provided for @decomLimitLabel.
  ///
  /// In hu, this message translates to:
  /// **'Környezeti dózisegyenérték-határ (10 cm, 1 µSv/h)'**
  String get decomLimitLabel;

  /// No description provided for @decomLimitNoH10.
  ///
  /// In hu, this message translates to:
  /// **'Nincs H*(10) mérés, a határérték nem ellenőrizhető'**
  String get decomLimitNoH10;

  /// No description provided for @decomLimitNoValidPoint.
  ///
  /// In hu, this message translates to:
  /// **'Nincs 10 cm-nél közelebb mért H*(10) pont'**
  String get decomLimitNoValidPoint;

  /// No description provided for @decomLimitOtherNote.
  ///
  /// In hu, this message translates to:
  /// **'más mennyiségű pontok nem hasonlíthatók össze'**
  String get decomLimitOtherNote;

  /// No description provided for @decomSurfaceLabel.
  ///
  /// In hu, this message translates to:
  /// **'Felületi szennyezettség (3.1–3.3)'**
  String get decomSurfaceLabel;

  /// No description provided for @decomSurfaceMaxPrefix.
  ///
  /// In hu, this message translates to:
  /// **'legnagyobb mért érték'**
  String get decomSurfaceMaxPrefix;

  /// No description provided for @decomSurfaceReview.
  ///
  /// In hu, this message translates to:
  /// **'elbírálás szükséges (a határ fixált/nem fixált szennyezettségre és a sugárzás típusára vonatkozik)'**
  String get decomSurfaceReview;

  /// No description provided for @decomSurfaceNone.
  ///
  /// In hu, this message translates to:
  /// **'nincs mért felületi szennyezettség (Bq/cm²)'**
  String get decomSurfaceNone;

  /// No description provided for @decomWorkplaceName.
  ///
  /// In hu, this message translates to:
  /// **'Sugárveszélyes munkahely megnevezése'**
  String get decomWorkplaceName;

  /// No description provided for @decomWorkplaceAddress.
  ///
  /// In hu, this message translates to:
  /// **'Munkahely természetbeli címe'**
  String get decomWorkplaceAddress;

  /// No description provided for @decomUsePermit.
  ///
  /// In hu, this message translates to:
  /// **'Radioaktív anyag alkalmazási engedélyének száma'**
  String get decomUsePermit;

  /// No description provided for @decomDeconPermit.
  ///
  /// In hu, this message translates to:
  /// **'Dekontaminálási, leszerelési engedély száma és birtokosa'**
  String get decomDeconPermit;

  /// No description provided for @decomUseEndDate.
  ///
  /// In hu, this message translates to:
  /// **'Radioaktív anyag alkalmazásának megszüntetési dátuma'**
  String get decomUseEndDate;

  /// No description provided for @decomWorkplaceDescription.
  ///
  /// In hu, this message translates to:
  /// **'Munkahely leírása (kialakítás, felületek minősége, légelszívók, szennyvízgyűjtők)'**
  String get decomWorkplaceDescription;

  /// No description provided for @decomDeconMethod.
  ///
  /// In hu, this message translates to:
  /// **'Dekontamináció módja és a felületi szennyezettség kezdeti értékei'**
  String get decomDeconMethod;

  /// No description provided for @decomDismantledEquipment.
  ///
  /// In hu, this message translates to:
  /// **'Elbontott, leszerelt berendezések megnevezése és mennyisége'**
  String get decomDismantledEquipment;

  /// No description provided for @decomWasteRemoved.
  ///
  /// In hu, this message translates to:
  /// **'Radioaktív hulladék: jelleg, aktivitás, mennyiség, átvételi jegyzőkönyv másolata'**
  String get decomWasteRemoved;

  /// No description provided for @decomReleasedMaterials.
  ///
  /// In hu, this message translates to:
  /// **'Felszabadított anyagok: jelleg, aktivitás, mennyiség, felszabadítási engedély vagy bejelentés száma, átvételi jegyzőkönyv másolata'**
  String get decomReleasedMaterials;

  /// No description provided for @decomTransferredMaterials.
  ///
  /// In hu, this message translates to:
  /// **'Más engedélyesnek átadott radioaktív anyagok: jelleg, aktivitás, mennyiség, átadás-átvételi jegyzőkönyv másolata'**
  String get decomTransferredMaterials;

  /// No description provided for @decomSurfaceMethod.
  ///
  /// In hu, this message translates to:
  /// **'Felületi szennyezettség mérési módszere'**
  String get decomSurfaceMethod;

  /// No description provided for @decomSurfaceInstruments.
  ///
  /// In hu, this message translates to:
  /// **'Felületi szennyezettség mérőműszerei: típus, érzékenység, hitelesítés száma és érvényessége'**
  String get decomSurfaceInstruments;

  /// No description provided for @decomDoseInstruments.
  ///
  /// In hu, this message translates to:
  /// **'Dózisegyenérték-teljesítmény mérőműszerei: típus, hitelesítés száma és érvényessége'**
  String get decomDoseInstruments;

  /// No description provided for @decomSoilMethod.
  ///
  /// In hu, this message translates to:
  /// **'Szerkezeti anyagok, falazat, padló, talaj: mérési módszer és mintavételi helyek'**
  String get decomSoilMethod;

  /// No description provided for @decomMeasuringOrg.
  ///
  /// In hu, this message translates to:
  /// **'A méréseket végző szervezet neve'**
  String get decomMeasuringOrg;

  /// No description provided for @decomMeasurers.
  ///
  /// In hu, this message translates to:
  /// **'A méréseket végzők és kiértékelők munkaköre, szakmai és sugárvédelmi képzettsége'**
  String get decomMeasurers;

  /// No description provided for @decomSummary.
  ///
  /// In hu, this message translates to:
  /// **'A munkahely sugárzási viszonyainak összefoglaló értékelése'**
  String get decomSummary;

  /// No description provided for @decomAssessor.
  ///
  /// In hu, this message translates to:
  /// **'Értékelő szakmai és sugárvédelmi képzettsége, szakértő esetén nyilvántartási engedély száma'**
  String get decomAssessor;

  /// No description provided for @decomNoSources.
  ///
  /// In hu, this message translates to:
  /// **'Munkahelyen nincs radioaktív sugárforrás vagy hulladék (3.7)'**
  String get decomNoSources;

  /// No description provided for @decomResidualMaterials.
  ///
  /// In hu, this message translates to:
  /// **'Munkahelyen maradó anyagok aktivitáskoncentrációja (3.8)'**
  String get decomResidualMaterials;

  /// No description provided for @wasteShortLived.
  ///
  /// In hu, this message translates to:
  /// **'rövid élettartamú'**
  String get wasteShortLived;

  /// No description provided for @wasteLongLived.
  ///
  /// In hu, this message translates to:
  /// **'hosszú élettartamú'**
  String get wasteLongLived;

  /// No description provided for @planGpsFailed.
  ///
  /// In hu, this message translates to:
  /// **'Nem sikerült GPS-pozíciót lekérni.'**
  String get planGpsFailed;

  /// No description provided for @planCoordDialogTitle.
  ///
  /// In hu, this message translates to:
  /// **'Horgonypont koordinátái'**
  String get planCoordDialogTitle;

  /// No description provided for @planLatLabel.
  ///
  /// In hu, this message translates to:
  /// **'Szélesség (lat)'**
  String get planLatLabel;

  /// No description provided for @planLonLabel.
  ///
  /// In hu, this message translates to:
  /// **'Hosszúság (lon)'**
  String get planLonLabel;

  /// No description provided for @planInvalidValue.
  ///
  /// In hu, this message translates to:
  /// **'Érvénytelen érték.'**
  String get planInvalidValue;

  /// No description provided for @planDistanceLabel.
  ///
  /// In hu, this message translates to:
  /// **'Valós távolság A–B (m)'**
  String get planDistanceLabel;

  /// No description provided for @planCalibrationTitle.
  ///
  /// In hu, this message translates to:
  /// **'Alaprajz kalibrálása'**
  String get planCalibrationTitle;

  /// No description provided for @planCalibrationHint.
  ///
  /// In hu, this message translates to:
  /// **'1. Jelöld meg az A pontot (ahol a GPS-t rögzíted), 2. jelöld meg a B pontot, 3. add meg a két pont valós távolságát méterben.'**
  String get planCalibrationHint;

  /// No description provided for @planPointA.
  ///
  /// In hu, this message translates to:
  /// **'A pont'**
  String get planPointA;

  /// No description provided for @planPointB.
  ///
  /// In hu, this message translates to:
  /// **'B pont'**
  String get planPointB;

  /// No description provided for @planGpsAtAButton.
  ///
  /// In hu, this message translates to:
  /// **'GPS az A pontban'**
  String get planGpsAtAButton;

  /// No description provided for @planManualCoordButton.
  ///
  /// In hu, this message translates to:
  /// **'Koordináta kézzel'**
  String get planManualCoordButton;

  /// No description provided for @planDistanceButton.
  ///
  /// In hu, this message translates to:
  /// **'A–B távolság'**
  String get planDistanceButton;

  /// No description provided for @planSaveButton.
  ///
  /// In hu, this message translates to:
  /// **'Kalibrálás mentése'**
  String get planSaveButton;

  /// No description provided for @surveyMapModeOnline.
  ///
  /// In hu, this message translates to:
  /// **'Online térkép'**
  String get surveyMapModeOnline;

  /// No description provided for @surveyMapModePlan.
  ///
  /// In hu, this message translates to:
  /// **'Offline alaprajz'**
  String get surveyMapModePlan;

  /// No description provided for @planImageUnreadable.
  ///
  /// In hu, this message translates to:
  /// **'Az alaprajz nem olvasható.'**
  String get planImageUnreadable;

  /// No description provided for @planSourceImage.
  ///
  /// In hu, this message translates to:
  /// **'Feltöltött kép'**
  String get planSourceImage;

  /// No description provided for @planSourceGenerated.
  ///
  /// In hu, this message translates to:
  /// **'Generált háttér'**
  String get planSourceGenerated;

  /// No description provided for @planBgWidthLabel.
  ///
  /// In hu, this message translates to:
  /// **'Szélesség (m)'**
  String get planBgWidthLabel;

  /// No description provided for @planBgHeightLabel.
  ///
  /// In hu, this message translates to:
  /// **'Magasság (m)'**
  String get planBgHeightLabel;

  /// No description provided for @planBgColorLabel.
  ///
  /// In hu, this message translates to:
  /// **'Háttér színe'**
  String get planBgColorLabel;

  /// No description provided for @planColorWhite.
  ///
  /// In hu, this message translates to:
  /// **'Fehér'**
  String get planColorWhite;

  /// No description provided for @planColorLightGrey.
  ///
  /// In hu, this message translates to:
  /// **'Világosszürke'**
  String get planColorLightGrey;

  /// No description provided for @planColorCream.
  ///
  /// In hu, this message translates to:
  /// **'Krém'**
  String get planColorCream;

  /// No description provided for @planColorLightBlue.
  ///
  /// In hu, this message translates to:
  /// **'Világoskék'**
  String get planColorLightBlue;

  /// No description provided for @planColorLightGreen.
  ///
  /// In hu, this message translates to:
  /// **'Világoszöld'**
  String get planColorLightGreen;

  /// No description provided for @planCalibrationHintGenerated.
  ///
  /// In hu, this message translates to:
  /// **'Jelöld meg az A pontot az alaprajzon (ahol a GPS-t rögzíted), majd rögzítsd a GPS-koordinátáját.'**
  String get planCalibrationHintGenerated;

  /// No description provided for @planLocalModeSwitch.
  ///
  /// In hu, this message translates to:
  /// **'GPS nélkül (helyi koordináta)'**
  String get planLocalModeSwitch;

  /// No description provided for @planLocalModeHint.
  ///
  /// In hu, this message translates to:
  /// **'GPS nélkül: a pontok helyzete az alaprajzon belüli méterben (X/Y) lesz tárolva. A méretarány a távolságból vagy a generált lapból adódik.'**
  String get planLocalModeHint;

  /// No description provided for @planAccuracyLabel.
  ///
  /// In hu, this message translates to:
  /// **'Pontosság'**
  String get planAccuracyLabel;

  /// No description provided for @planLocalCoordLabel.
  ///
  /// In hu, this message translates to:
  /// **'Helyi koordináta'**
  String get planLocalCoordLabel;

  /// No description provided for @mapPlaceSourceTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Forrás elhelyezése'**
  String get mapPlaceSourceTooltip;

  /// No description provided for @mapPlaceSourceCancelTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Elhelyezés megszakítása'**
  String get mapPlaceSourceCancelTooltip;

  /// No description provided for @mapPlaceSourceTitle.
  ///
  /// In hu, this message translates to:
  /// **'Válassz forrást'**
  String get mapPlaceSourceTitle;

  /// No description provided for @mapPlaceSourceHint.
  ///
  /// In hu, this message translates to:
  /// **'Koppints a térképen a forrás helyére.'**
  String get mapPlaceSourceHint;

  /// No description provided for @mapNoSources.
  ///
  /// In hu, this message translates to:
  /// **'Nincs forrás a központi listában.'**
  String get mapNoSources;

  /// No description provided for @mapSourceRelocate.
  ///
  /// In hu, this message translates to:
  /// **'Áthelyezés'**
  String get mapSourceRelocate;

  /// No description provided for @mapSourceClearPosition.
  ///
  /// In hu, this message translates to:
  /// **'Pozíció törlése'**
  String get mapSourceClearPosition;

  /// No description provided for @mapSourceDialogClose.
  ///
  /// In hu, this message translates to:
  /// **'Bezárás'**
  String get mapSourceDialogClose;

  /// No description provided for @surveyFilterActive.
  ///
  /// In hu, this message translates to:
  /// **'Aktív'**
  String get surveyFilterActive;

  /// No description provided for @surveyFilterOpen.
  ///
  /// In hu, this message translates to:
  /// **'Nyitott'**
  String get surveyFilterOpen;

  /// No description provided for @surveyFilterClosed.
  ///
  /// In hu, this message translates to:
  /// **'Lezárt'**
  String get surveyFilterClosed;

  /// No description provided for @surveyFilterArchived.
  ///
  /// In hu, this message translates to:
  /// **'Archivált'**
  String get surveyFilterArchived;

  /// No description provided for @surveyTimeAll.
  ///
  /// In hu, this message translates to:
  /// **'Bármikor'**
  String get surveyTimeAll;

  /// No description provided for @surveyTimeLast7.
  ///
  /// In hu, this message translates to:
  /// **'Utolsó 7 nap'**
  String get surveyTimeLast7;

  /// No description provided for @surveyTimeLast30.
  ///
  /// In hu, this message translates to:
  /// **'Utolsó 30 nap'**
  String get surveyTimeLast30;

  /// No description provided for @surveyTimeThisYear.
  ///
  /// In hu, this message translates to:
  /// **'Idén'**
  String get surveyTimeThisYear;

  /// No description provided for @surveyTimeCustom.
  ///
  /// In hu, this message translates to:
  /// **'Egyéni időszak…'**
  String get surveyTimeCustom;

  /// No description provided for @surveySortTimeNewest.
  ///
  /// In hu, this message translates to:
  /// **'Idő: újabb elöl'**
  String get surveySortTimeNewest;

  /// No description provided for @surveySortTimeOldest.
  ///
  /// In hu, this message translates to:
  /// **'Idő: régebbi elöl'**
  String get surveySortTimeOldest;

  /// No description provided for @surveySortNameAsc.
  ///
  /// In hu, this message translates to:
  /// **'Név: A–Z'**
  String get surveySortNameAsc;

  /// No description provided for @surveySortNameDesc.
  ///
  /// In hu, this message translates to:
  /// **'Név: Z–A'**
  String get surveySortNameDesc;

  /// No description provided for @surveyArchiveAction.
  ///
  /// In hu, this message translates to:
  /// **'Archiválás'**
  String get surveyArchiveAction;

  /// No description provided for @surveyArchiveConfirmTitle.
  ///
  /// In hu, this message translates to:
  /// **'Archiválod a felmérést?'**
  String get surveyArchiveConfirmTitle;

  /// No description provided for @surveyArchiveConfirmMessage.
  ///
  /// In hu, this message translates to:
  /// **'Az archivált felmérés kikerül az alapértelmezett listából. Az adatai nem változnak, az archiválás bármikor visszavonható.'**
  String get surveyArchiveConfirmMessage;

  /// No description provided for @surveyUnarchiveAction.
  ///
  /// In hu, this message translates to:
  /// **'Archiválás visszavonása'**
  String get surveyUnarchiveAction;

  /// No description provided for @measurementFilterAllKinds.
  ///
  /// In hu, this message translates to:
  /// **'Minden típus'**
  String get measurementFilterAllKinds;

  /// No description provided for @measurementFilterSourceOnly.
  ///
  /// In hu, this message translates to:
  /// **'Csak forrás-pozíció'**
  String get measurementFilterSourceOnly;

  /// No description provided for @measurementSortValueHighest.
  ///
  /// In hu, this message translates to:
  /// **'Érték: nagyobb elöl'**
  String get measurementSortValueHighest;

  /// No description provided for @measurementSortValueLowest.
  ///
  /// In hu, this message translates to:
  /// **'Érték: kisebb elöl'**
  String get measurementSortValueLowest;

  /// No description provided for @measurementCountShown.
  ///
  /// In hu, this message translates to:
  /// **'Találat'**
  String get measurementCountShown;

  /// No description provided for @sourceOnMapListLabel.
  ///
  /// In hu, this message translates to:
  /// **'Forrás a térképen'**
  String get sourceOnMapListLabel;

  /// No description provided for @protoPlanHeading.
  ///
  /// In hu, this message translates to:
  /// **'Alaprajz'**
  String get protoPlanHeading;

  /// No description provided for @protoPlanCaption.
  ///
  /// In hu, this message translates to:
  /// **'Alaprajz a mérési pontok (sorszám) és a térképen elhelyezett források (azonosító) jelölésével'**
  String get protoPlanCaption;

  /// No description provided for @protoSourcesOnMapHeading.
  ///
  /// In hu, this message translates to:
  /// **'Térképen elhelyezett források'**
  String get protoSourcesOnMapHeading;

  /// No description provided for @protoColPosition.
  ///
  /// In hu, this message translates to:
  /// **'Pozíció'**
  String get protoColPosition;

  /// No description provided for @measurementTypeChemical.
  ///
  /// In hu, this message translates to:
  /// **'Vegyi anyag'**
  String get measurementTypeChemical;

  /// No description provided for @rrAddChemical.
  ///
  /// In hu, this message translates to:
  /// **'Vegyi anyag hozzáadása'**
  String get rrAddChemical;

  /// No description provided for @rrChemicalSpecies.
  ///
  /// In hu, this message translates to:
  /// **'Vegyi anyag'**
  String get rrChemicalSpecies;

  /// No description provided for @physicalStateLabel.
  ///
  /// In hu, this message translates to:
  /// **'Halmazállapot'**
  String get physicalStateLabel;

  /// No description provided for @physStateGas.
  ///
  /// In hu, this message translates to:
  /// **'Gáz'**
  String get physStateGas;

  /// No description provided for @physStateLiquid.
  ///
  /// In hu, this message translates to:
  /// **'Folyadék'**
  String get physStateLiquid;

  /// No description provided for @physStateSolid.
  ///
  /// In hu, this message translates to:
  /// **'Szilárd'**
  String get physStateSolid;

  /// No description provided for @physStateAerosol.
  ///
  /// In hu, this message translates to:
  /// **'Aeroszol'**
  String get physStateAerosol;

  /// No description provided for @sampleAnalysisTitle.
  ///
  /// In hu, this message translates to:
  /// **'Mintavizsgálatok'**
  String get sampleAnalysisTitle;

  /// No description provided for @sampleAnalysisAddButton.
  ///
  /// In hu, this message translates to:
  /// **'Vizsgálat hozzáadása'**
  String get sampleAnalysisAddButton;

  /// No description provided for @sampleAnalysisEmpty.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs vizsgálat ezen a mintán.'**
  String get sampleAnalysisEmpty;

  /// No description provided for @sampleAnalysisTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Vizsgálatok'**
  String get sampleAnalysisTooltip;

  /// No description provided for @analysisMethodLabel.
  ///
  /// In hu, this message translates to:
  /// **'Módszer'**
  String get analysisMethodLabel;

  /// No description provided for @analysisMethodOther.
  ///
  /// In hu, this message translates to:
  /// **'Egyéb'**
  String get analysisMethodOther;

  /// No description provided for @analysisInstrumentLabel.
  ///
  /// In hu, this message translates to:
  /// **'Műszer'**
  String get analysisInstrumentLabel;

  /// No description provided for @analysisPerformedAtLabel.
  ///
  /// In hu, this message translates to:
  /// **'Vizsgálat ideje'**
  String get analysisPerformedAtLabel;

  /// No description provided for @analysisOperatorLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kezelő'**
  String get analysisOperatorLabel;

  /// No description provided for @analysisResultLabel.
  ///
  /// In hu, this message translates to:
  /// **'Eredmény / azonosítás'**
  String get analysisResultLabel;

  /// No description provided for @analysisNotesLabel.
  ///
  /// In hu, this message translates to:
  /// **'Megjegyzés'**
  String get analysisNotesLabel;

  /// No description provided for @analysisAttachFile.
  ///
  /// In hu, this message translates to:
  /// **'Fájl csatolása'**
  String get analysisAttachFile;

  /// No description provided for @analysisFileLabel.
  ///
  /// In hu, this message translates to:
  /// **'Csatolt fájl'**
  String get analysisFileLabel;

  /// No description provided for @analysisDeleteConfirm.
  ///
  /// In hu, this message translates to:
  /// **'Törlöd ezt a vizsgálatot? A csatolt fájl is törlődik.'**
  String get analysisDeleteConfirm;

  /// No description provided for @rrUnitMode.
  ///
  /// In hu, this message translates to:
  /// **'Típus'**
  String get rrUnitMode;

  /// No description provided for @rrUnitRatio.
  ///
  /// In hu, this message translates to:
  /// **'Arány'**
  String get rrUnitRatio;

  /// No description provided for @rrUnitMassPerBasis.
  ///
  /// In hu, this message translates to:
  /// **'Tömeg / alap'**
  String get rrUnitMassPerBasis;

  /// No description provided for @rrUnitMass.
  ///
  /// In hu, this message translates to:
  /// **'Tömeg'**
  String get rrUnitMass;

  /// No description provided for @rrUnitBasis.
  ///
  /// In hu, this message translates to:
  /// **'Alap'**
  String get rrUnitBasis;

  /// No description provided for @measurementTypeBiological.
  ///
  /// In hu, this message translates to:
  /// **'Biológiai anyag'**
  String get measurementTypeBiological;

  /// No description provided for @rrAddBioAgent.
  ///
  /// In hu, this message translates to:
  /// **'Biológiai anyag hozzáadása'**
  String get rrAddBioAgent;

  /// No description provided for @rrBioAgentName.
  ///
  /// In hu, this message translates to:
  /// **'Megnevezés'**
  String get rrBioAgentName;

  /// No description provided for @rrBioKindLabel.
  ///
  /// In hu, this message translates to:
  /// **'Típus'**
  String get rrBioKindLabel;

  /// No description provided for @rrBioQuantityLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mennyiség (szabad szöveg)'**
  String get rrBioQuantityLabel;

  /// No description provided for @bioKindBacterium.
  ///
  /// In hu, this message translates to:
  /// **'Baktérium'**
  String get bioKindBacterium;

  /// No description provided for @bioKindVirus.
  ///
  /// In hu, this message translates to:
  /// **'Vírus'**
  String get bioKindVirus;

  /// No description provided for @bioKindToxin.
  ///
  /// In hu, this message translates to:
  /// **'Toxin'**
  String get bioKindToxin;

  /// No description provided for @bioKindFungus.
  ///
  /// In hu, this message translates to:
  /// **'Gomba'**
  String get bioKindFungus;

  /// No description provided for @bioKindOther.
  ///
  /// In hu, this message translates to:
  /// **'Egyéb'**
  String get bioKindOther;

  /// No description provided for @pcrTargetLabel.
  ///
  /// In hu, this message translates to:
  /// **'Célpont (gén, kórokozó)'**
  String get pcrTargetLabel;

  /// No description provided for @pcrOutcomeLabel.
  ///
  /// In hu, this message translates to:
  /// **'PCR eredmény'**
  String get pcrOutcomeLabel;

  /// No description provided for @pcrCtLabel.
  ///
  /// In hu, this message translates to:
  /// **'Ct érték'**
  String get pcrCtLabel;

  /// No description provided for @pcrOutcomePositive.
  ///
  /// In hu, this message translates to:
  /// **'Pozitív'**
  String get pcrOutcomePositive;

  /// No description provided for @pcrOutcomeNegative.
  ///
  /// In hu, this message translates to:
  /// **'Negatív'**
  String get pcrOutcomeNegative;

  /// No description provided for @pcrOutcomeInvalid.
  ///
  /// In hu, this message translates to:
  /// **'Érvénytelen'**
  String get pcrOutcomeInvalid;

  /// No description provided for @protoBioHeading.
  ///
  /// In hu, this message translates to:
  /// **'Biológiai anyagok'**
  String get protoBioHeading;

  /// No description provided for @protoSampleAnalysesHeading.
  ///
  /// In hu, this message translates to:
  /// **'Mintavizsgálatok'**
  String get protoSampleAnalysesHeading;

  /// No description provided for @victimDetailsTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Sérült adatai és fantomrajz'**
  String get victimDetailsTooltip;

  /// No description provided for @victimDetailsTitle.
  ///
  /// In hu, this message translates to:
  /// **'Sérült adatai'**
  String get victimDetailsTitle;

  /// No description provided for @victimSexLabel.
  ///
  /// In hu, this message translates to:
  /// **'Nem'**
  String get victimSexLabel;

  /// No description provided for @victimSexFemale.
  ///
  /// In hu, this message translates to:
  /// **'Nő'**
  String get victimSexFemale;

  /// No description provided for @victimSexMale.
  ///
  /// In hu, this message translates to:
  /// **'Férfi'**
  String get victimSexMale;

  /// No description provided for @victimSexUnknown.
  ///
  /// In hu, this message translates to:
  /// **'Ismeretlen'**
  String get victimSexUnknown;

  /// No description provided for @victimAgeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kor (év)'**
  String get victimAgeLabel;

  /// No description provided for @victimWeightLabel.
  ///
  /// In hu, this message translates to:
  /// **'Súly (kg, közelítő)'**
  String get victimWeightLabel;

  /// No description provided for @victimPhantomFront.
  ///
  /// In hu, this message translates to:
  /// **'Elölnézet'**
  String get victimPhantomFront;

  /// No description provided for @victimPhantomBack.
  ///
  /// In hu, this message translates to:
  /// **'Hátulnézet'**
  String get victimPhantomBack;

  /// No description provided for @victimPhantomHint.
  ///
  /// In hu, this message translates to:
  /// **'Koppints a rajzra új jelöléshez, a meglévő jelölésre a szerkesztéséhez.'**
  String get victimPhantomHint;

  /// No description provided for @victimMarkerTitleNew.
  ///
  /// In hu, this message translates to:
  /// **'Új jelölés'**
  String get victimMarkerTitleNew;

  /// No description provided for @victimMarkerTitleEdit.
  ///
  /// In hu, this message translates to:
  /// **'Jelölés szerkesztése'**
  String get victimMarkerTitleEdit;

  /// No description provided for @victimMarkerKindLabel.
  ///
  /// In hu, this message translates to:
  /// **'Jelölés típusa'**
  String get victimMarkerKindLabel;

  /// No description provided for @victimMarkerKindInjury.
  ///
  /// In hu, this message translates to:
  /// **'Sérülés'**
  String get victimMarkerKindInjury;

  /// No description provided for @victimMarkerKindContamination.
  ///
  /// In hu, this message translates to:
  /// **'Szennyezés'**
  String get victimMarkerKindContamination;

  /// No description provided for @victimMarkerIsotopeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Izotóp'**
  String get victimMarkerIsotopeLabel;

  /// No description provided for @victimMarkerNoteLabel.
  ///
  /// In hu, this message translates to:
  /// **'Megjegyzés (pl. égés, törés)'**
  String get victimMarkerNoteLabel;

  /// No description provided for @victimMarkerDelete.
  ///
  /// In hu, this message translates to:
  /// **'Jelölés törlése'**
  String get victimMarkerDelete;

  /// No description provided for @victimMarkersHeading.
  ///
  /// In hu, this message translates to:
  /// **'Jelölések'**
  String get victimMarkersHeading;

  /// No description provided for @victimNoMarkers.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs jelölés.'**
  String get victimNoMarkers;

  /// No description provided for @protoHandoverHeading.
  ///
  /// In hu, this message translates to:
  /// **'Kórházi átadó adatok'**
  String get protoHandoverHeading;

  /// No description provided for @protoColContamination.
  ///
  /// In hu, this message translates to:
  /// **'Szennyezés (izotóp)'**
  String get protoColContamination;

  /// No description provided for @protoColInjuryLocations.
  ///
  /// In hu, this message translates to:
  /// **'Sérülés helye'**
  String get protoColInjuryLocations;

  /// No description provided for @victimMarkerChemicalLabel.
  ///
  /// In hu, this message translates to:
  /// **'Vegyi szennyező'**
  String get victimMarkerChemicalLabel;

  /// No description provided for @victimMarkerBioLabel.
  ///
  /// In hu, this message translates to:
  /// **'Biológiai szennyező'**
  String get victimMarkerBioLabel;

  /// No description provided for @victimContaminantHeading.
  ///
  /// In hu, this message translates to:
  /// **'Szennyezés (opcionális)'**
  String get victimContaminantHeading;

  /// No description provided for @victimHeightLabel.
  ///
  /// In hu, this message translates to:
  /// **'Magasság (cm)'**
  String get victimHeightLabel;

  /// No description provided for @personPhysicalHeading.
  ///
  /// In hu, this message translates to:
  /// **'Testi adatok (sérült esetén)'**
  String get personPhysicalHeading;

  /// No description provided for @victimPersonDataHeading.
  ///
  /// In hu, this message translates to:
  /// **'Személyes adatok'**
  String get victimPersonDataHeading;

  /// No description provided for @victimPersonDataHint.
  ///
  /// In hu, this message translates to:
  /// **'Nem, kor, súly és magasság a személy adatlapján szerkeszthetők.'**
  String get victimPersonDataHint;

  /// No description provided for @personIdentifierLabel.
  ///
  /// In hu, this message translates to:
  /// **'Azonosító'**
  String get personIdentifierLabel;

  /// No description provided for @personAddressLabel.
  ///
  /// In hu, this message translates to:
  /// **'Cím'**
  String get personAddressLabel;

  /// No description provided for @lastUsedRoleLabel.
  ///
  /// In hu, this message translates to:
  /// **'Utoljára'**
  String get lastUsedRoleLabel;

  /// No description provided for @personPatientSheetsHeading.
  ///
  /// In hu, this message translates to:
  /// **'Beteglapok'**
  String get personPatientSheetsHeading;

  /// No description provided for @personPatientSheetsEmpty.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs beteglap.'**
  String get personPatientSheetsEmpty;

  /// No description provided for @protoIdentityHeading.
  ///
  /// In hu, this message translates to:
  /// **'Személyek azonosítója'**
  String get protoIdentityHeading;

  /// No description provided for @protoPhantomHeading.
  ///
  /// In hu, this message translates to:
  /// **'Fantomrajz'**
  String get protoPhantomHeading;

  /// No description provided for @btnSectionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Bluetooth-gombok'**
  String get btnSectionTitle;

  /// No description provided for @btnEnabledLabel.
  ///
  /// In hu, this message translates to:
  /// **'Bluetooth gombvezérlés'**
  String get btnEnabledLabel;

  /// No description provided for @btnEnabledHelp.
  ///
  /// In hu, this message translates to:
  /// **'A Bluetooth-os médiagombos távirányító (lejátszás, következő, előző) és a billentyűzetes vagy lapozó távirányító parancsokat küld az appnak. Csak akkor működik, ha az app előtérben van. iPhone-on a hangerő gombok nem használhatók.'**
  String get btnEnabledHelp;

  /// No description provided for @btnKeyboardSectionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Billentyűzetes / lapozó távirányító'**
  String get btnKeyboardSectionTitle;

  /// No description provided for @btnKeyboardHelp.
  ///
  /// In hu, this message translates to:
  /// **'Billentyű hozzáadásához nyomd meg a gombot a távirányítón. Minden megtanult billentyű egy parancsot futtat. A médiagombok parancsait a fenti gombok adják meg.'**
  String get btnKeyboardHelp;

  /// No description provided for @btnKeyboardAdd.
  ///
  /// In hu, this message translates to:
  /// **'Billentyű hozzáadása'**
  String get btnKeyboardAdd;

  /// No description provided for @btnKeyboardLearnTitle.
  ///
  /// In hu, this message translates to:
  /// **'Nyomd meg a távirányító gombját'**
  String get btnKeyboardLearnTitle;

  /// No description provided for @btnKeyboardLearnBody.
  ///
  /// In hu, this message translates to:
  /// **'Várakozás billentyű lenyomására. A leállításhoz koppints a Mégse gombra.'**
  String get btnKeyboardLearnBody;

  /// No description provided for @btnKeyboardEmpty.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs hozzáadott billentyű.'**
  String get btnKeyboardEmpty;

  /// No description provided for @pointSavedMessage.
  ///
  /// In hu, this message translates to:
  /// **'Mérés mentve'**
  String get pointSavedMessage;

  /// No description provided for @cameraUnavailableError.
  ///
  /// In hu, this message translates to:
  /// **'A kamera nem érhető el. Ellenőrizd a kamera engedélyét.'**
  String get cameraUnavailableError;

  /// No description provided for @saveValidationError.
  ///
  /// In hu, this message translates to:
  /// **'Hiányzó vagy hibás adat van a mezők között.'**
  String get saveValidationError;

  /// No description provided for @keepScreenOnLabel.
  ///
  /// In hu, this message translates to:
  /// **'Képernyő folyamatosan ébren'**
  String get keepScreenOnLabel;

  /// No description provided for @keepScreenOnHelp.
  ///
  /// In hu, this message translates to:
  /// **'Amíg az app meg van nyitva, a képernyő nem kapcsol ki. Több akkumulátort fogyaszt.'**
  String get keepScreenOnHelp;

  /// No description provided for @btnKeyVolumeUp.
  ///
  /// In hu, this message translates to:
  /// **'Hangerő fel'**
  String get btnKeyVolumeUp;

  /// No description provided for @btnKeyVolumeDown.
  ///
  /// In hu, this message translates to:
  /// **'Hangerő le'**
  String get btnKeyVolumeDown;

  /// No description provided for @btnKeyPlay.
  ///
  /// In hu, this message translates to:
  /// **'Lejátszás / szünet'**
  String get btnKeyPlay;

  /// No description provided for @btnKeyNext.
  ///
  /// In hu, this message translates to:
  /// **'Következő gomb'**
  String get btnKeyNext;

  /// No description provided for @btnKeyPrevious.
  ///
  /// In hu, this message translates to:
  /// **'Előző gomb'**
  String get btnKeyPrevious;

  /// No description provided for @btnCommandNothing.
  ///
  /// In hu, this message translates to:
  /// **'Nincs'**
  String get btnCommandNothing;

  /// No description provided for @btnCommandNewPoint.
  ///
  /// In hu, this message translates to:
  /// **'Új mérési pont'**
  String get btnCommandNewPoint;

  /// No description provided for @btnCommandTakePhoto.
  ///
  /// In hu, this message translates to:
  /// **'Fénykép készítése'**
  String get btnCommandTakePhoto;

  /// No description provided for @btnCommandModbus.
  ///
  /// In hu, this message translates to:
  /// **'Modbus-adat lekérdezése'**
  String get btnCommandModbus;

  /// No description provided for @btnCommandSavePoint.
  ///
  /// In hu, this message translates to:
  /// **'Mérési pont mentése'**
  String get btnCommandSavePoint;

  /// No description provided for @btnCommandSaveAndNew.
  ///
  /// In hu, this message translates to:
  /// **'Mentés és új pont'**
  String get btnCommandSaveAndNew;

  /// No description provided for @btnCommandDiscard.
  ///
  /// In hu, this message translates to:
  /// **'Mégse (mentés nélkül)'**
  String get btnCommandDiscard;

  /// No description provided for @btnCommandNextType.
  ///
  /// In hu, this message translates to:
  /// **'Következő mérési típus'**
  String get btnCommandNextType;

  /// No description provided for @btnCommandPrevType.
  ///
  /// In hu, this message translates to:
  /// **'Előző mérési típus'**
  String get btnCommandPrevType;

  /// No description provided for @btnCommandAveraging.
  ///
  /// In hu, this message translates to:
  /// **'Modbus-átlagolás indítása / kész'**
  String get btnCommandAveraging;

  /// No description provided for @btnCommandSourcePosition.
  ///
  /// In hu, this message translates to:
  /// **'Forrás pozíció be/ki'**
  String get btnCommandSourcePosition;

  /// No description provided for @btnCommandToggleAutoLog.
  ///
  /// In hu, this message translates to:
  /// **'Automatikus rögzítés indítása / leállítása'**
  String get btnCommandToggleAutoLog;

  /// No description provided for @discardConfirmHint.
  ///
  /// In hu, this message translates to:
  /// **'Még egyszer nyomd meg 3 másodpercen belül a mégsemhez'**
  String get discardConfirmHint;

  /// No description provided for @modbusChannelQuantityLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mennyiség'**
  String get modbusChannelQuantityLabel;

  /// No description provided for @modbusAverageRadiationOnly.
  ///
  /// In hu, this message translates to:
  /// **'Az átlagolás csak sugárzási mérési típusnál érhető el (dózisteljesítmény, felületi szennyezés, beütésszám).'**
  String get modbusAverageRadiationOnly;

  /// No description provided for @autoLogSourcesTitle.
  ///
  /// In hu, this message translates to:
  /// **'Rögzítendő csatornák'**
  String get autoLogSourcesTitle;

  /// No description provided for @autoLogSourcesHelper.
  ///
  /// In hu, this message translates to:
  /// **'Jelölje ki, mely műszerek mely értékeit mentse. Egyszerre több műszer is rögzíthető, például az egyiké CPS, a másiké gázkoncentráció.'**
  String get autoLogSourcesHelper;

  /// No description provided for @autoLogSelectChannel.
  ///
  /// In hu, this message translates to:
  /// **'Jelöljön ki legalább egy csatornát.'**
  String get autoLogSelectChannel;

  /// No description provided for @mapColorScaleTitle.
  ///
  /// In hu, this message translates to:
  /// **'Színezett mennyiség'**
  String get mapColorScaleTitle;

  /// No description provided for @mapScaleRangeSettings.
  ///
  /// In hu, this message translates to:
  /// **'Színskála tartománya'**
  String get mapScaleRangeSettings;

  /// No description provided for @mapScaleAutomatic.
  ///
  /// In hu, this message translates to:
  /// **'Automatikus'**
  String get mapScaleAutomatic;

  /// No description provided for @mapScaleManual.
  ///
  /// In hu, this message translates to:
  /// **'Kézi'**
  String get mapScaleManual;

  /// No description provided for @mapScaleMinimum.
  ///
  /// In hu, this message translates to:
  /// **'Alsó határ'**
  String get mapScaleMinimum;

  /// No description provided for @mapScaleMaximum.
  ///
  /// In hu, this message translates to:
  /// **'Felső határ'**
  String get mapScaleMaximum;

  /// No description provided for @mapScaleInvalidNumber.
  ///
  /// In hu, this message translates to:
  /// **'Adj meg egy érvényes számot.'**
  String get mapScaleInvalidNumber;

  /// No description provided for @mapScaleInvalidRange.
  ///
  /// In hu, this message translates to:
  /// **'A felső határ legyen nagyobb az alsónál.'**
  String get mapScaleInvalidRange;

  /// No description provided for @mapScaleHideOutside.
  ///
  /// In hu, this message translates to:
  /// **'Tartományon kívüli pontok elrejtése'**
  String get mapScaleHideOutside;

  /// No description provided for @mapScaleOutsideHint.
  ///
  /// In hu, this message translates to:
  /// **'Kikapcsolva a tartományon kívüli pontok szürkék. Az interpolációból mindenképpen kimaradnak.'**
  String get mapScaleOutsideHint;

  /// No description provided for @mapScaleOutsideLegend.
  ///
  /// In hu, this message translates to:
  /// **'Tartományon kívül'**
  String get mapScaleOutsideLegend;

  /// No description provided for @mapInterpolationTitle.
  ///
  /// In hu, this message translates to:
  /// **'Interpolációs réteg'**
  String get mapInterpolationTitle;

  /// No description provided for @mapInterpolationSubtitle.
  ///
  /// In hu, this message translates to:
  /// **'Becsült felület a pontok között (IDW). Nem mérés, csak becslés.'**
  String get mapInterpolationSubtitle;

  /// No description provided for @mapInterpolationLegend.
  ///
  /// In hu, this message translates to:
  /// **'Becsült (IDW)'**
  String get mapInterpolationLegend;

  /// No description provided for @mapNoScalableValues.
  ///
  /// In hu, this message translates to:
  /// **'Nincs színezhető numerikus mérés ebben a felmérésben.'**
  String get mapNoScalableValues;

  /// No description provided for @mapToolsTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Rajzolás és mérés'**
  String get mapToolsTooltip;

  /// No description provided for @mapLayersTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Rétegek'**
  String get mapLayersTooltip;

  /// No description provided for @mapMeasureStopTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Távolságmérés befejezése'**
  String get mapMeasureStopTooltip;

  /// No description provided for @mapVisibilityTitle.
  ///
  /// In hu, this message translates to:
  /// **'Megjelenítés'**
  String get mapVisibilityTitle;

  /// No description provided for @mapPointsLayerTitle.
  ///
  /// In hu, this message translates to:
  /// **'Mérési pontok'**
  String get mapPointsLayerTitle;

  /// No description provided for @mapAreasLayerTitle.
  ///
  /// In hu, this message translates to:
  /// **'Területek'**
  String get mapAreasLayerTitle;

  /// No description provided for @mapSourcesLayerTitle.
  ///
  /// In hu, this message translates to:
  /// **'Forrás pozíciók'**
  String get mapSourcesLayerTitle;

  /// No description provided for @mapDistancesLayerTitle.
  ///
  /// In hu, this message translates to:
  /// **'Távolságok'**
  String get mapDistancesLayerTitle;

  /// No description provided for @mapToggleAllLabel.
  ///
  /// In hu, this message translates to:
  /// **'Összes be/ki'**
  String get mapToggleAllLabel;

  /// No description provided for @mapScaleGroupTypes.
  ///
  /// In hu, this message translates to:
  /// **'Mérési típusok'**
  String get mapScaleGroupTypes;

  /// No description provided for @mapLineDeleteConfirm.
  ///
  /// In hu, this message translates to:
  /// **'Törli ezt a mérővonalat?'**
  String get mapLineDeleteConfirm;

  /// No description provided for @mapLineDeleteTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Mérővonal törlése'**
  String get mapLineDeleteTooltip;

  /// No description provided for @mapNoDistanceLines.
  ///
  /// In hu, this message translates to:
  /// **'Nincs mentett mérővonal.'**
  String get mapNoDistanceLines;

  /// No description provided for @personListFieldsTitle.
  ///
  /// In hu, this message translates to:
  /// **'Megjelenített adatok'**
  String get personListFieldsTitle;

  /// No description provided for @personListFieldExpiry.
  ///
  /// In hu, this message translates to:
  /// **'Lejárati dátumok'**
  String get personListFieldExpiry;

  /// No description provided for @personListFieldContact.
  ///
  /// In hu, this message translates to:
  /// **'Telefon és e-mail'**
  String get personListFieldContact;

  /// No description provided for @personListFieldAnnualDose.
  ///
  /// In hu, this message translates to:
  /// **'Éves dózis'**
  String get personListFieldAnnualDose;

  /// No description provided for @personListFieldDoseBreakdown.
  ///
  /// In hu, this message translates to:
  /// **'Dózis forrásonként'**
  String get personListFieldDoseBreakdown;

  /// No description provided for @personListFieldLimit.
  ///
  /// In hu, this message translates to:
  /// **'Dózis-keret kihasználtsága'**
  String get personListFieldLimit;

  /// No description provided for @personListFieldLastStatus.
  ///
  /// In hu, this message translates to:
  /// **'Utolsó állapot'**
  String get personListFieldLastStatus;

  /// No description provided for @personFilterAll.
  ///
  /// In hu, this message translates to:
  /// **'Mind'**
  String get personFilterAll;

  /// No description provided for @personFilterExpired.
  ///
  /// In hu, this message translates to:
  /// **'Csak lejárt'**
  String get personFilterExpired;

  /// No description provided for @modbusToolTitle.
  ///
  /// In hu, this message translates to:
  /// **'Modbus segéd'**
  String get modbusToolTitle;

  /// No description provided for @modbusToolEmpty.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs regiszter felvéve. Az „Új regiszter” gombbal adhatsz hozzá.'**
  String get modbusToolEmpty;

  /// No description provided for @modbusToolAddRegister.
  ///
  /// In hu, this message translates to:
  /// **'Új regiszter'**
  String get modbusToolAddRegister;

  /// No description provided for @modbusToolEditRegister.
  ///
  /// In hu, this message translates to:
  /// **'Regiszter szerkesztése'**
  String get modbusToolEditRegister;

  /// No description provided for @modbusToolReadAll.
  ///
  /// In hu, this message translates to:
  /// **'Összes kiolvasása'**
  String get modbusToolReadAll;

  /// No description provided for @modbusToolRead.
  ///
  /// In hu, this message translates to:
  /// **'Olvasás'**
  String get modbusToolRead;

  /// No description provided for @modbusToolWrite.
  ///
  /// In hu, this message translates to:
  /// **'Írás'**
  String get modbusToolWrite;

  /// No description provided for @modbusToolSend.
  ///
  /// In hu, this message translates to:
  /// **'Küldés'**
  String get modbusToolSend;

  /// No description provided for @modbusToolNameLabel.
  ///
  /// In hu, this message translates to:
  /// **'Megnevezés'**
  String get modbusToolNameLabel;

  /// No description provided for @modbusToolKindLabel.
  ///
  /// In hu, this message translates to:
  /// **'Típus'**
  String get modbusToolKindLabel;

  /// No description provided for @modbusToolAddressLabel.
  ///
  /// In hu, this message translates to:
  /// **'Cím'**
  String get modbusToolAddressLabel;

  /// No description provided for @modbusToolAddressHint.
  ///
  /// In hu, this message translates to:
  /// **'0-tól számozott protokollcím, hexában is megadható (0x10)'**
  String get modbusToolAddressHint;

  /// No description provided for @modbusToolDataTypeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Adattípus'**
  String get modbusToolDataTypeLabel;

  /// No description provided for @modbusToolByteOrderLabel.
  ///
  /// In hu, this message translates to:
  /// **'Bájtsorrend'**
  String get modbusToolByteOrderLabel;

  /// No description provided for @modbusToolScaleLabel.
  ///
  /// In hu, this message translates to:
  /// **'Szorzó'**
  String get modbusToolScaleLabel;

  /// No description provided for @modbusToolScaleHint.
  ///
  /// In hu, this message translates to:
  /// **'Kijelzett érték = nyers érték × szorzó'**
  String get modbusToolScaleHint;

  /// No description provided for @modbusToolNoteHint.
  ///
  /// In hu, this message translates to:
  /// **'pl. 0 = 2400, 1 = 4800, 2 = 9600'**
  String get modbusToolNoteHint;

  /// No description provided for @modbusToolInvalidAddress.
  ///
  /// In hu, this message translates to:
  /// **'0 és 65535 közötti egész szám'**
  String get modbusToolInvalidAddress;

  /// No description provided for @modbusToolInvalidValue.
  ///
  /// In hu, this message translates to:
  /// **'Érvénytelen vagy tartományon kívüli érték'**
  String get modbusToolInvalidValue;

  /// No description provided for @modbusToolValueLabel.
  ///
  /// In hu, this message translates to:
  /// **'Új érték'**
  String get modbusToolValueLabel;

  /// No description provided for @modbusToolWriteWarning.
  ///
  /// In hu, this message translates to:
  /// **'A parancs azonnal kimegy a műszernek. A kommunikációs paraméterek (baud rate, paritás, Modbus ID) átírása után a kapcsolat megszakadhat.'**
  String get modbusToolWriteWarning;

  /// No description provided for @modbusToolWriteOk.
  ///
  /// In hu, this message translates to:
  /// **'Kiírva: {name}'**
  String modbusToolWriteOk(String name);

  /// No description provided for @modbusToolWriteError.
  ///
  /// In hu, this message translates to:
  /// **'Modbus hiba az írás során: {code}'**
  String modbusToolWriteError(String code);

  /// No description provided for @modbusToolNotRead.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs kiolvasva'**
  String get modbusToolNotRead;

  /// No description provided for @modbusToolOn.
  ///
  /// In hu, this message translates to:
  /// **'BE'**
  String get modbusToolOn;

  /// No description provided for @modbusToolOff.
  ///
  /// In hu, this message translates to:
  /// **'KI'**
  String get modbusToolOff;

  /// No description provided for @modbusToolExport.
  ///
  /// In hu, this message translates to:
  /// **'Mentés fájlba'**
  String get modbusToolExport;

  /// No description provided for @modbusToolImport.
  ///
  /// In hu, this message translates to:
  /// **'Beolvasás fájlból'**
  String get modbusToolImport;

  /// No description provided for @modbusToolCopyFrom.
  ///
  /// In hu, this message translates to:
  /// **'Másolás másik műszerről'**
  String get modbusToolCopyFrom;

  /// No description provided for @modbusToolImportModeTitle.
  ///
  /// In hu, this message translates to:
  /// **'Mi legyen a meglévő regiszterekkel?'**
  String get modbusToolImportModeTitle;

  /// No description provided for @modbusToolImportAppend.
  ///
  /// In hu, this message translates to:
  /// **'Hozzáadás a meglévőkhöz'**
  String get modbusToolImportAppend;

  /// No description provided for @modbusToolImportReplace.
  ///
  /// In hu, this message translates to:
  /// **'Meglévők cseréje'**
  String get modbusToolImportReplace;

  /// No description provided for @modbusToolImported.
  ///
  /// In hu, this message translates to:
  /// **'{count} regiszter átvéve'**
  String modbusToolImported(int count);

  /// No description provided for @modbusToolImportInvalid.
  ///
  /// In hu, this message translates to:
  /// **'A fájl nem tartalmaz Modbus regisztereket.'**
  String get modbusToolImportInvalid;

  /// No description provided for @modbusToolNoOtherSource.
  ///
  /// In hu, this message translates to:
  /// **'Nincs másik műszer elmentett regiszterekkel.'**
  String get modbusToolNoOtherSource;

  /// No description provided for @modbusToolPollTitle.
  ///
  /// In hu, this message translates to:
  /// **'Időzített lekérdezés'**
  String get modbusToolPollTitle;

  /// No description provided for @modbusToolPollInterval.
  ///
  /// In hu, this message translates to:
  /// **'Időköz (s)'**
  String get modbusToolPollInterval;

  /// No description provided for @modbusToolPollStart.
  ///
  /// In hu, this message translates to:
  /// **'Indítás'**
  String get modbusToolPollStart;

  /// No description provided for @modbusToolPollStop.
  ///
  /// In hu, this message translates to:
  /// **'Leállítás'**
  String get modbusToolPollStop;

  /// No description provided for @modbusToolPollSamples.
  ///
  /// In hu, this message translates to:
  /// **'{count} lekérdezés'**
  String modbusToolPollSamples(int count);

  /// No description provided for @modbusToolPollSave.
  ///
  /// In hu, this message translates to:
  /// **'Lekérdezések mentése'**
  String get modbusToolPollSave;

  /// No description provided for @modbusToolPollSelectHint.
  ///
  /// In hu, this message translates to:
  /// **'Jelöld be a lekérdezendő sorokat.'**
  String get modbusToolPollSelectHint;

  /// No description provided for @modbusToolTimeColumn.
  ///
  /// In hu, this message translates to:
  /// **'Idő'**
  String get modbusToolTimeColumn;

  /// No description provided for @pingButton.
  ///
  /// In hu, this message translates to:
  /// **'Ping'**
  String get pingButton;

  /// No description provided for @pingOkResult.
  ///
  /// In hu, this message translates to:
  /// **'Elérhető ({ms} ms)'**
  String pingOkResult(int ms);

  /// No description provided for @pingFailedResult.
  ///
  /// In hu, this message translates to:
  /// **'Nem elérhető: {error}'**
  String pingFailedResult(String error);

  /// No description provided for @pingTimeoutResult.
  ///
  /// In hu, this message translates to:
  /// **'Nem válaszol (időtúllépés)'**
  String get pingTimeoutResult;

  /// No description provided for @scanUnitIdsButton.
  ///
  /// In hu, this message translates to:
  /// **'Keresés'**
  String get scanUnitIdsButton;

  /// No description provided for @scanDialogTitle.
  ///
  /// In hu, this message translates to:
  /// **'Unit ID keresés'**
  String get scanDialogTitle;

  /// No description provided for @scanFromLabel.
  ///
  /// In hu, this message translates to:
  /// **'Első ID'**
  String get scanFromLabel;

  /// No description provided for @scanToLabel.
  ///
  /// In hu, this message translates to:
  /// **'Utolsó ID'**
  String get scanToLabel;

  /// No description provided for @scanRangeHint.
  ///
  /// In hu, this message translates to:
  /// **'Érvényes tartomány: 1–247'**
  String get scanRangeHint;

  /// No description provided for @scanRangeInvalid.
  ///
  /// In hu, this message translates to:
  /// **'1 és 247 közötti számot adj meg, az első ne legyen nagyobb az utolsónál.'**
  String get scanRangeInvalid;

  /// No description provided for @scanStartButton.
  ///
  /// In hu, this message translates to:
  /// **'Indítás'**
  String get scanStartButton;

  /// No description provided for @scanStopButton.
  ///
  /// In hu, this message translates to:
  /// **'Leállítás'**
  String get scanStopButton;

  /// No description provided for @scanRestartButton.
  ///
  /// In hu, this message translates to:
  /// **'Új keresés'**
  String get scanRestartButton;

  /// No description provided for @scanProgress.
  ///
  /// In hu, this message translates to:
  /// **'{done} / {total} ellenőrizve'**
  String scanProgress(int done, int total);

  /// No description provided for @scanFoundItem.
  ///
  /// In hu, this message translates to:
  /// **'Unit ID {id} – válaszolt'**
  String scanFoundItem(int id);

  /// No description provided for @scanNoneFound.
  ///
  /// In hu, this message translates to:
  /// **'Egyik ID sem válaszolt. Ellenőrizd az IP-címet, a portot és a mérési csatorna címét.'**
  String get scanNoneFound;

  /// No description provided for @scanMultipleHint.
  ///
  /// In hu, this message translates to:
  /// **'Több ID is válaszolt. Közvetlen TCP-kapcsolatnál a műszer gyakran minden ID-ra válaszol, ezért a helyes értéket a műszer dokumentációjából ellenőrizd.'**
  String get scanMultipleHint;

  /// No description provided for @scanCancelled.
  ///
  /// In hu, this message translates to:
  /// **'Megszakítva.'**
  String get scanCancelled;

  /// No description provided for @scanProbeChannel.
  ///
  /// In hu, this message translates to:
  /// **'A keresés a mérési csatorna címét kérdezi le (holding regiszter {address}).'**
  String scanProbeChannel(int address);

  /// No description provided for @scanProbeDefault.
  ///
  /// In hu, this message translates to:
  /// **'Nincs mérési csatorna megadva, ezért a 0-s holding regisztert és a 0-s coilt kérdezem le. Ha a műszer ezeken nem válaszol, adj meg egy mérési csatornát, és úgy keress újra.'**
  String get scanProbeDefault;

  /// No description provided for @autoLogPositionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Pozíció műszerenként'**
  String get autoLogPositionTitle;

  /// No description provided for @autoLogPositionHelper.
  ///
  /// In hu, this message translates to:
  /// **'Az adott műszer pontjai ezt a pozíciót kapják.'**
  String get autoLogPositionHelper;

  /// No description provided for @autoLogPositionSourceLabel.
  ///
  /// In hu, this message translates to:
  /// **'Pozíció forrása'**
  String get autoLogPositionSourceLabel;

  /// No description provided for @autoLogPositionPhone.
  ///
  /// In hu, this message translates to:
  /// **'Telefon GPS'**
  String get autoLogPositionPhone;

  /// No description provided for @autoLogPositionFixed.
  ///
  /// In hu, this message translates to:
  /// **'Fix koordináta'**
  String get autoLogPositionFixed;

  /// No description provided for @autoLogPositionModbus.
  ///
  /// In hu, this message translates to:
  /// **'Műszer GPS (Modbus)'**
  String get autoLogPositionModbus;

  /// No description provided for @autoLogPositionFixedNotSet.
  ///
  /// In hu, this message translates to:
  /// **'Nincs koordináta megadva'**
  String get autoLogPositionFixedNotSet;

  /// No description provided for @autoLogPositionPickMap.
  ///
  /// In hu, this message translates to:
  /// **'Térképen'**
  String get autoLogPositionPickMap;

  /// No description provided for @autoLogPositionType.
  ///
  /// In hu, this message translates to:
  /// **'Beírás'**
  String get autoLogPositionType;

  /// No description provided for @autoLogCoordinatesTitle.
  ///
  /// In hu, this message translates to:
  /// **'Koordináta megadása'**
  String get autoLogCoordinatesTitle;

  /// No description provided for @autoLogLatLabel.
  ///
  /// In hu, this message translates to:
  /// **'Szélesség (°)'**
  String get autoLogLatLabel;

  /// No description provided for @autoLogLonLabel.
  ///
  /// In hu, this message translates to:
  /// **'Hosszúság (°)'**
  String get autoLogLonLabel;

  /// No description provided for @autoLogCoordinatesInvalid.
  ///
  /// In hu, this message translates to:
  /// **'Szélesség −90…90, hosszúság −180…180 között legyen.'**
  String get autoLogCoordinatesInvalid;

  /// No description provided for @autoLogPositionModbusError.
  ///
  /// In hu, this message translates to:
  /// **'{name}: nincs Modbus GPS beállítva.'**
  String autoLogPositionModbusError(String name);

  /// No description provided for @autoLogPositionFixedError.
  ///
  /// In hu, this message translates to:
  /// **'{name}: nincs fix koordináta megadva.'**
  String autoLogPositionFixedError(String name);

  /// No description provided for @autoLogDistanceNeedsMoving.
  ///
  /// In hu, this message translates to:
  /// **'Távolság módhoz legalább egy telefon- vagy Modbus-GPS-es műszer kell.'**
  String get autoLogDistanceNeedsMoving;

  /// No description provided for @autoLogNoPosition.
  ///
  /// In hu, this message translates to:
  /// **'Nincs pozíció ehhez a műszerhez: {name}. A pont kimarad.'**
  String autoLogNoPosition(String name);

  /// No description provided for @autoLogDoseSourceLabel.
  ///
  /// In hu, this message translates to:
  /// **'Személyekhez mentett dózis forrása'**
  String get autoLogDoseSourceLabel;

  /// No description provided for @autoLogDoseSourceHelper.
  ///
  /// In hu, this message translates to:
  /// **'Csak ennek a műszernek a dózisa kerül a személyekhez. A többi dózisa csak a mérés alatt látszik.'**
  String get autoLogDoseSourceHelper;

  /// No description provided for @autoLogDoseSourceLine.
  ///
  /// In hu, this message translates to:
  /// **'Összegyűlt dózis ({channel}): {dose}'**
  String autoLogDoseSourceLine(String channel, String dose);

  /// No description provided for @autoLogDoseSavedMark.
  ///
  /// In hu, this message translates to:
  /// **' · leálláskor a személyekhez mentődik'**
  String get autoLogDoseSavedMark;

  /// No description provided for @mapTimeFilterTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Időszűrő'**
  String get mapTimeFilterTooltip;

  /// No description provided for @mapTimeFilterStart.
  ///
  /// In hu, this message translates to:
  /// **'Kezdet'**
  String get mapTimeFilterStart;

  /// No description provided for @mapTimeFilterEnd.
  ///
  /// In hu, this message translates to:
  /// **'Vége'**
  String get mapTimeFilterEnd;

  /// No description provided for @mapTimeFilterPlay.
  ///
  /// In hu, this message translates to:
  /// **'Lejátszás'**
  String get mapTimeFilterPlay;

  /// No description provided for @mapTimeFilterPause.
  ///
  /// In hu, this message translates to:
  /// **'Szünet'**
  String get mapTimeFilterPause;

  /// No description provided for @mapTimeFilterReset.
  ///
  /// In hu, this message translates to:
  /// **'Teljes időtartam'**
  String get mapTimeFilterReset;

  /// No description provided for @mapTimeFilterCount.
  ///
  /// In hu, this message translates to:
  /// **'{count} pont a kiválasztott időszakban'**
  String mapTimeFilterCount(int count);

  /// No description provided for @mapTimeFilterNoSpan.
  ///
  /// In hu, this message translates to:
  /// **'Minden pont ugyanabban az időpontban készült.'**
  String get mapTimeFilterNoSpan;

  /// No description provided for @mapTimeFilterStepBack.
  ///
  /// In hu, this message translates to:
  /// **'Egy időponttal vissza'**
  String get mapTimeFilterStepBack;

  /// No description provided for @mapTimeFilterStepForward.
  ///
  /// In hu, this message translates to:
  /// **'Egy időponttal előre'**
  String get mapTimeFilterStepForward;

  /// No description provided for @mapTimeFilterSingleMoment.
  ///
  /// In hu, this message translates to:
  /// **'Csak az aktuális időpont'**
  String get mapTimeFilterSingleMoment;

  /// No description provided for @timelapseMenuTooltip.
  ///
  /// In hu, this message translates to:
  /// **'Időszak exportálása (GIF / PNG)'**
  String get timelapseMenuTooltip;

  /// No description provided for @timelapseDialogTitle.
  ///
  /// In hu, this message translates to:
  /// **'Időszak exportja'**
  String get timelapseDialogTitle;

  /// No description provided for @timelapseFormatLabel.
  ///
  /// In hu, this message translates to:
  /// **'Formátum'**
  String get timelapseFormatLabel;

  /// No description provided for @timelapseResolutionLabel.
  ///
  /// In hu, this message translates to:
  /// **'Felbontás (szélesség)'**
  String get timelapseResolutionLabel;

  /// No description provided for @timelapseFormatGif.
  ///
  /// In hu, this message translates to:
  /// **'GIF'**
  String get timelapseFormatGif;

  /// No description provided for @timelapseFormatZip.
  ///
  /// In hu, this message translates to:
  /// **'PNG (ZIP)'**
  String get timelapseFormatZip;

  /// No description provided for @timelapseModeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Képkockák'**
  String get timelapseModeLabel;

  /// No description provided for @timelapseModeMoment.
  ///
  /// In hu, this message translates to:
  /// **'Mérési időpontonként'**
  String get timelapseModeMoment;

  /// No description provided for @timelapseModeStep.
  ///
  /// In hu, this message translates to:
  /// **'Fix időlépés'**
  String get timelapseModeStep;

  /// No description provided for @timelapseStepLabel.
  ///
  /// In hu, this message translates to:
  /// **'Időlépés (felmérési másodperc)'**
  String get timelapseStepLabel;

  /// No description provided for @timelapseDelayLabel.
  ///
  /// In hu, this message translates to:
  /// **'Képkocka-késleltetés (ms)'**
  String get timelapseDelayLabel;

  /// No description provided for @timelapseFrameCount.
  ///
  /// In hu, this message translates to:
  /// **'{count} képkocka'**
  String timelapseFrameCount(int count);

  /// No description provided for @timelapseTooMany.
  ///
  /// In hu, this message translates to:
  /// **'Legfeljebb {max} képkocka exportálható. Növeld az időlépést vagy szűkítsd az időszakot.'**
  String timelapseTooMany(int max);

  /// No description provided for @timelapseStart.
  ///
  /// In hu, this message translates to:
  /// **'Exportálás'**
  String get timelapseStart;

  /// No description provided for @timelapseNoPoints.
  ///
  /// In hu, this message translates to:
  /// **'Nincs mérési pont az exportáláshoz.'**
  String get timelapseNoPoints;

  /// No description provided for @timelapseNoFrames.
  ///
  /// In hu, this message translates to:
  /// **'Nem készült képkocka.'**
  String get timelapseNoFrames;

  /// No description provided for @timelapseProgress.
  ///
  /// In hu, this message translates to:
  /// **'Képkocka {done} / {total}'**
  String timelapseProgress(int done, int total);

  /// No description provided for @timelapseEncoding.
  ///
  /// In hu, this message translates to:
  /// **'Kódolás…'**
  String get timelapseEncoding;

  /// No description provided for @timelapseExporting.
  ///
  /// In hu, this message translates to:
  /// **'Exportálás folyamatban'**
  String get timelapseExporting;

  /// No description provided for @timelapseFailed.
  ///
  /// In hu, this message translates to:
  /// **'Az export nem sikerült: {error}'**
  String timelapseFailed(String error);

  /// No description provided for @timelapseCancelled.
  ///
  /// In hu, this message translates to:
  /// **'Az export megszakítva.'**
  String get timelapseCancelled;

  /// No description provided for @warningLevelLabel.
  ///
  /// In hu, this message translates to:
  /// **'Figyelmeztetési szint'**
  String get warningLevelLabel;

  /// No description provided for @alarmLevelLabel.
  ///
  /// In hu, this message translates to:
  /// **'Riasztási szint'**
  String get alarmLevelLabel;

  /// No description provided for @warningAboveAlarmError.
  ///
  /// In hu, this message translates to:
  /// **'{type}: a figyelmeztetési szintnek kisebbnek kell lennie a riasztási szintnél.'**
  String warningAboveAlarmError(String type);

  /// No description provided for @autoLogAlarmExceeded.
  ///
  /// In hu, this message translates to:
  /// **'Riasztási szint túllépve'**
  String get autoLogAlarmExceeded;

  /// No description provided for @autoLogWarningExceeded.
  ///
  /// In hu, this message translates to:
  /// **'Figyelmeztetési szint túllépve'**
  String get autoLogWarningExceeded;

  /// No description provided for @autoLogStatusMeasuring.
  ///
  /// In hu, this message translates to:
  /// **'Mérés folyamatban'**
  String get autoLogStatusMeasuring;

  /// No description provided for @autoLogStatusStopped.
  ///
  /// In hu, this message translates to:
  /// **'Mérés leállítva'**
  String get autoLogStatusStopped;

  /// No description provided for @autoLogChartNow.
  ///
  /// In hu, this message translates to:
  /// **'most'**
  String get autoLogChartNow;

  /// No description provided for @extDisplayTitle.
  ///
  /// In hu, this message translates to:
  /// **'Külső kijelzők'**
  String get extDisplayTitle;

  /// No description provided for @extDisplayEnable.
  ///
  /// In hu, this message translates to:
  /// **'Mért érték a kijelzőkre'**
  String get extDisplayEnable;

  /// No description provided for @extDisplayEnableHint.
  ///
  /// In hu, this message translates to:
  /// **'Az automatikus mérés megjelenített csatornájának aktuális értéke megy ki a listában lévő kijelzőkre.'**
  String get extDisplayEnableHint;

  /// No description provided for @extDisplayLayoutTitle.
  ///
  /// In hu, this message translates to:
  /// **'Kép a kijelzőn'**
  String get extDisplayLayoutTitle;

  /// No description provided for @extDisplayLayoutValueBars.
  ///
  /// In hu, this message translates to:
  /// **'Érték és oszlopok'**
  String get extDisplayLayoutValueBars;

  /// No description provided for @extDisplayLayoutValueBarsHint.
  ///
  /// In hu, this message translates to:
  /// **'Felül az érték, alatta az utolsó 16 mérés oszlopokban.'**
  String get extDisplayLayoutValueBarsHint;

  /// No description provided for @extDisplayLayoutBigValue.
  ///
  /// In hu, this message translates to:
  /// **'Nagy érték'**
  String get extDisplayLayoutBigValue;

  /// No description provided for @extDisplayLayoutBigValueHint.
  ///
  /// In hu, this message translates to:
  /// **'Csak az érték, dupla magas számokkal.'**
  String get extDisplayLayoutBigValueHint;

  /// No description provided for @extDisplayLayoutScroll.
  ///
  /// In hu, this message translates to:
  /// **'Görgető szöveg'**
  String get extDisplayLayoutScroll;

  /// No description provided for @extDisplayLayoutScrollHint.
  ///
  /// In hu, this message translates to:
  /// **'Az érték a mértékegységgel végigfut a kijelzőn.'**
  String get extDisplayLayoutScrollHint;

  /// No description provided for @extDisplayColorLabel.
  ///
  /// In hu, this message translates to:
  /// **'Normál szín'**
  String get extDisplayColorLabel;

  /// No description provided for @extDisplayColorHint.
  ///
  /// In hu, this message translates to:
  /// **'Figyelmeztetési szinten sárga, riasztási szinten piros.'**
  String get extDisplayColorHint;

  /// No description provided for @extDisplayAlarmTitle.
  ///
  /// In hu, this message translates to:
  /// **'Riasztási szint felett'**
  String get extDisplayAlarmTitle;

  /// No description provided for @extDisplayAlarmBlink.
  ///
  /// In hu, this message translates to:
  /// **'Villogjon az érték'**
  String get extDisplayAlarmBlink;

  /// No description provided for @extDisplayAlarmBeep.
  ///
  /// In hu, this message translates to:
  /// **'Szóljon a hangjelző'**
  String get extDisplayAlarmBeep;

  /// No description provided for @extDisplayAlarmBeepHint.
  ///
  /// In hu, this message translates to:
  /// **'A LED-kijelző hangjelzője röviden sípol, a telefonos kijelző rezeg. Akkor szól, amikor az érték átlépi a riasztási szintet.'**
  String get extDisplayAlarmBeepHint;

  /// No description provided for @extDisplayListTitle.
  ///
  /// In hu, this message translates to:
  /// **'Kijelzők'**
  String get extDisplayListTitle;

  /// No description provided for @extDisplayPortBusy.
  ///
  /// In hu, this message translates to:
  /// **'A 6328-as port foglalt, a kijelzők visszajelzése nem érkezik meg. Valószínűleg ezen a telefonon fut a TimerSidekick vagy a MatchSidekick: zárd be, vagy a TimerSidekickben állítsd a Beállítások > Háttérben pontot Automatikusra vagy Mindig leállra, majd nyisd meg újra ezt az oldalt.'**
  String get extDisplayPortBusy;

  /// No description provided for @extDisplaySearch.
  ///
  /// In hu, this message translates to:
  /// **'Keresés'**
  String get extDisplaySearch;

  /// No description provided for @extDisplayAddIp.
  ///
  /// In hu, this message translates to:
  /// **'IP-cím megadása'**
  String get extDisplayAddIp;

  /// No description provided for @extDisplayIpLabel.
  ///
  /// In hu, this message translates to:
  /// **'IP-cím'**
  String get extDisplayIpLabel;

  /// No description provided for @extDisplayIpInvalid.
  ///
  /// In hu, this message translates to:
  /// **'Érvénytelen IP-cím.'**
  String get extDisplayIpInvalid;

  /// No description provided for @extDisplayEmpty.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs kijelző. Kapcsold be a kijelzőt ugyanazon a wifin, és nyomd meg a Keresés gombot.'**
  String get extDisplayEmpty;

  /// No description provided for @extDisplayKindPhone.
  ///
  /// In hu, this message translates to:
  /// **'telefon'**
  String get extDisplayKindPhone;

  /// No description provided for @extDisplayKindLed.
  ///
  /// In hu, this message translates to:
  /// **'LED-kijelző'**
  String get extDisplayKindLed;

  /// No description provided for @extDisplayStatusOnline.
  ///
  /// In hu, this message translates to:
  /// **'elérhető'**
  String get extDisplayStatusOnline;

  /// No description provided for @extDisplayStatusOffline.
  ///
  /// In hu, this message translates to:
  /// **'nem elérhető'**
  String get extDisplayStatusOffline;

  /// No description provided for @extDisplayStatusLocked.
  ///
  /// In hu, this message translates to:
  /// **'jelszóval védett'**
  String get extDisplayStatusLocked;

  /// No description provided for @extDisplayHasPassword.
  ///
  /// In hu, this message translates to:
  /// **'feloldva'**
  String get extDisplayHasPassword;

  /// No description provided for @extDisplayTest.
  ///
  /// In hu, this message translates to:
  /// **'Próbakép'**
  String get extDisplayTest;

  /// No description provided for @extDisplayUnlock.
  ///
  /// In hu, this message translates to:
  /// **'Feloldás jelszóval'**
  String get extDisplayUnlock;

  /// No description provided for @extDisplayUnlockButton.
  ///
  /// In hu, this message translates to:
  /// **'Feloldás'**
  String get extDisplayUnlockButton;

  /// No description provided for @extDisplayUnlockHint.
  ///
  /// In hu, this message translates to:
  /// **'A kijelző jelszava, amit a TimerSidekickben vagy a MatchSidekickben állítottál be.'**
  String get extDisplayUnlockHint;

  /// No description provided for @extDisplayPasswordLabel.
  ///
  /// In hu, this message translates to:
  /// **'Jelszó'**
  String get extDisplayPasswordLabel;

  /// No description provided for @extDisplayUnlocking.
  ///
  /// In hu, this message translates to:
  /// **'Feloldás folyamatban…'**
  String get extDisplayUnlocking;

  /// No description provided for @extDisplayUnlocked.
  ///
  /// In hu, this message translates to:
  /// **'A kijelző feloldva.'**
  String get extDisplayUnlocked;

  /// No description provided for @extDisplayWrongPassword.
  ///
  /// In hu, this message translates to:
  /// **'Rossz jelszó.'**
  String get extDisplayWrongPassword;

  /// No description provided for @extDisplayNoId.
  ///
  /// In hu, this message translates to:
  /// **'A kijelző azonosítója nem olvasható. Ehhez 1.1.18-as vagy újabb firmware kell, és a kijelzőnek elérhetőnek kell lennie.'**
  String get extDisplayNoId;

  /// No description provided for @extDisplayPasswordTooShort.
  ///
  /// In hu, this message translates to:
  /// **'A jelszó legalább {min} karakter.'**
  String extDisplayPasswordTooShort(int min);

  /// No description provided for @extDisplayNoAnswer.
  ///
  /// In hu, this message translates to:
  /// **'A kijelző nem válaszolt. A jelszót megjegyeztem; ha a kijelző elérhető lesz, működni fog.'**
  String get extDisplayNoAnswer;

  /// No description provided for @extDisplayForgetKey.
  ///
  /// In hu, this message translates to:
  /// **'Jelszó elfelejtése'**
  String get extDisplayForgetKey;

  /// No description provided for @extDisplayRemove.
  ///
  /// In hu, this message translates to:
  /// **'Törlés'**
  String get extDisplayRemove;

  /// No description provided for @extDisplayFirmwareHint.
  ///
  /// In hu, this message translates to:
  /// **'A LED-kijelzőn a mért érték és a figyelmeztető tábla az 1.1.20-as vagy újabb firmware-rel jelenik meg (a kijelző ⋮ menüjében: Firmware-frissítés). Ha a kijelző jelszó nélkül a TSK/MSK közös kulcsával van beállítva, a RadRecon nem tudja vezérelni: állíts be neki jelszót a TSK-ban vagy az MSK-ban, és itt oldd fel ugyanazzal.'**
  String get extDisplayFirmwareHint;

  /// No description provided for @phoneDisplayTitle.
  ///
  /// In hu, this message translates to:
  /// **'Telefon mint kijelző'**
  String get phoneDisplayTitle;

  /// No description provided for @phoneDisplayPassword.
  ///
  /// In hu, this message translates to:
  /// **'Kijelző jelszava'**
  String get phoneDisplayPassword;

  /// No description provided for @phoneDisplayPasswordHint.
  ///
  /// In hu, this message translates to:
  /// **'Jelszóval csak az a RadRecon küldhet ide, amelyik ismeri. Ugyanazt a jelszót kell megadni a vezérlő telefonon a feloldáskor.'**
  String get phoneDisplayPasswordHint;

  /// No description provided for @phoneDisplayPasswordRemove.
  ///
  /// In hu, this message translates to:
  /// **'Jelszó törlése'**
  String get phoneDisplayPasswordRemove;

  /// No description provided for @phoneDisplayPasswordSet.
  ///
  /// In hu, this message translates to:
  /// **'Jelszó beállítva.'**
  String get phoneDisplayPasswordSet;

  /// No description provided for @phoneDisplayPasswordRemoved.
  ///
  /// In hu, this message translates to:
  /// **'Jelszó törölve.'**
  String get phoneDisplayPasswordRemoved;

  /// No description provided for @phoneDisplayPortBusy.
  ///
  /// In hu, this message translates to:
  /// **'A 6327-es port foglalt: egy másik app (TimerSidekick vagy MatchSidekick) kijelző módban van ezen a telefonon. Lépj ki ott a kijelző módból, vagy zárd be az appot.'**
  String get phoneDisplayPortBusy;

  /// No description provided for @phoneDisplayConnected.
  ///
  /// In hu, this message translates to:
  /// **'Vezérli: {ip}'**
  String phoneDisplayConnected(String ip);

  /// No description provided for @phoneDisplayWaiting.
  ///
  /// In hu, this message translates to:
  /// **'Vezérlőre vár… A másik telefonon: Külső kijelzők → Keresés.'**
  String get phoneDisplayWaiting;

  /// No description provided for @phoneDisplayOwnIp.
  ///
  /// In hu, this message translates to:
  /// **'Saját cím'**
  String get phoneDisplayOwnIp;

  /// No description provided for @phoneDisplayHint.
  ///
  /// In hu, this message translates to:
  /// **'Érintésre eltűnik a leírás. A képernyő nem alszik el, amíg ez az oldal nyitva van.'**
  String get phoneDisplayHint;

  /// No description provided for @signTitle.
  ///
  /// In hu, this message translates to:
  /// **'Figyelmeztető kijelző'**
  String get signTitle;

  /// No description provided for @signIconLabel.
  ///
  /// In hu, this message translates to:
  /// **'Jel'**
  String get signIconLabel;

  /// No description provided for @signIconNone.
  ///
  /// In hu, this message translates to:
  /// **'Nincs'**
  String get signIconNone;

  /// No description provided for @signIconRadiation.
  ///
  /// In hu, this message translates to:
  /// **'Sugárveszély'**
  String get signIconRadiation;

  /// No description provided for @signIconBiohazard.
  ///
  /// In hu, this message translates to:
  /// **'Biológiai veszély'**
  String get signIconBiohazard;

  /// No description provided for @signIconChemical.
  ///
  /// In hu, this message translates to:
  /// **'Vegyi anyag'**
  String get signIconChemical;

  /// No description provided for @signIconToxic.
  ///
  /// In hu, this message translates to:
  /// **'Mérgező anyag'**
  String get signIconToxic;

  /// No description provided for @signIconWarning.
  ///
  /// In hu, this message translates to:
  /// **'Általános figyelmeztetés'**
  String get signIconWarning;

  /// No description provided for @signIconNoEntry.
  ///
  /// In hu, this message translates to:
  /// **'Behajtani / belépni tilos'**
  String get signIconNoEntry;

  /// No description provided for @signIconInfo.
  ///
  /// In hu, this message translates to:
  /// **'Tájékoztatás'**
  String get signIconInfo;

  /// No description provided for @signTextLabel.
  ///
  /// In hu, this message translates to:
  /// **'Szöveg'**
  String get signTextLabel;

  /// No description provided for @signTextHint.
  ///
  /// In hu, this message translates to:
  /// **'A helyszínen lévőknek szóló üzenet'**
  String get signTextHint;

  /// No description provided for @signPreset1.
  ///
  /// In hu, this message translates to:
  /// **'Sugárveszély – belépni tilos'**
  String get signPreset1;

  /// No description provided for @signPreset2.
  ///
  /// In hu, this message translates to:
  /// **'Lezárt terület'**
  String get signPreset2;

  /// No description provided for @signPreset3.
  ///
  /// In hu, this message translates to:
  /// **'Csak védőfelszerelésben'**
  String get signPreset3;

  /// No description provided for @signPreset4.
  ///
  /// In hu, this message translates to:
  /// **'Gyülekezőhely'**
  String get signPreset4;

  /// No description provided for @signPreset5.
  ///
  /// In hu, this message translates to:
  /// **'Mérés folyamatban, kérjük, várjon'**
  String get signPreset5;

  /// No description provided for @signModeLabel.
  ///
  /// In hu, this message translates to:
  /// **'Mit mutasson'**
  String get signModeLabel;

  /// No description provided for @signModeIcon.
  ///
  /// In hu, this message translates to:
  /// **'Csak a jel'**
  String get signModeIcon;

  /// No description provided for @signModeText.
  ///
  /// In hu, this message translates to:
  /// **'Csak a szöveg'**
  String get signModeText;

  /// No description provided for @signModeAlternate.
  ///
  /// In hu, this message translates to:
  /// **'Felváltva'**
  String get signModeAlternate;

  /// No description provided for @signColorLabel.
  ///
  /// In hu, this message translates to:
  /// **'A szöveg színe'**
  String get signColorLabel;

  /// No description provided for @signBlink.
  ///
  /// In hu, this message translates to:
  /// **'Villogjon a jel'**
  String get signBlink;

  /// No description provided for @signDisplaysLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kijelzők'**
  String get signDisplaysLabel;

  /// No description provided for @signNoDisplays.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs kijelző. A Külső kijelzők oldalon kereshetsz.'**
  String get signNoDisplays;

  /// No description provided for @signManageDisplays.
  ///
  /// In hu, this message translates to:
  /// **'Kijelzők kezelése'**
  String get signManageDisplays;

  /// No description provided for @signShow.
  ///
  /// In hu, this message translates to:
  /// **'Kiírás'**
  String get signShow;

  /// No description provided for @signStop.
  ///
  /// In hu, this message translates to:
  /// **'Levétel'**
  String get signStop;

  /// No description provided for @signShown.
  ///
  /// In hu, this message translates to:
  /// **'A tábla kint van {count} kijelzőn.'**
  String signShown(int count);

  /// No description provided for @signStopped.
  ///
  /// In hu, this message translates to:
  /// **'A tábla levéve.'**
  String get signStopped;

  /// No description provided for @signNoTarget.
  ///
  /// In hu, this message translates to:
  /// **'Jelölj ki legalább egy kijelzőt.'**
  String get signNoTarget;

  /// No description provided for @signActiveHint.
  ///
  /// In hu, this message translates to:
  /// **'Most {count} kijelzőn látszik. Ezeken a mért érték szünetel, amíg le nem veszed.'**
  String signActiveHint(int count);

  /// No description provided for @signFirmwareHint.
  ///
  /// In hu, this message translates to:
  /// **'A LED-kijelzőhöz 1.1.20-as vagy újabb firmware kell. A LED-kijelző a magyar ékezeteket is kiírja; az ő és ű helyett ö és ü látszik.'**
  String get signFirmwareHint;

  /// No description provided for @firmwareMenu.
  ///
  /// In hu, this message translates to:
  /// **'Firmware-frissítés'**
  String get firmwareMenu;

  /// No description provided for @firmwareTitle.
  ///
  /// In hu, this message translates to:
  /// **'Kijelző firmware'**
  String get firmwareTitle;

  /// No description provided for @firmwareRecheck.
  ///
  /// In hu, this message translates to:
  /// **'Újraellenőrzés'**
  String get firmwareRecheck;

  /// No description provided for @firmwareInstalled.
  ///
  /// In hu, this message translates to:
  /// **'Telepített verzió: {version}'**
  String firmwareInstalled(String version);

  /// No description provided for @firmwareUnknown.
  ///
  /// In hu, this message translates to:
  /// **'A kijelző verziója nem olvasható.'**
  String get firmwareUnknown;

  /// No description provided for @firmwareAvailable.
  ///
  /// In hu, this message translates to:
  /// **'Elérhető verzió: {version}'**
  String firmwareAvailable(String version);

  /// No description provided for @firmwareLatestUnknown.
  ///
  /// In hu, this message translates to:
  /// **'Az elérhető verzió nem tölthető le.'**
  String get firmwareLatestUnknown;

  /// No description provided for @firmwareUpToDate.
  ///
  /// In hu, this message translates to:
  /// **'A kijelző naprakész.'**
  String get firmwareUpToDate;

  /// No description provided for @firmwareBusyNow.
  ///
  /// In hu, this message translates to:
  /// **'Időmérő vagy teszt fut a kijelzőn. Állítsd le a frissítés előtt.'**
  String get firmwareBusyNow;

  /// No description provided for @firmwareStart.
  ///
  /// In hu, this message translates to:
  /// **'Frissítés indítása'**
  String get firmwareStart;

  /// No description provided for @firmwareDownloading.
  ///
  /// In hu, this message translates to:
  /// **'Letöltés…'**
  String get firmwareDownloading;

  /// No description provided for @firmwareUploading.
  ///
  /// In hu, this message translates to:
  /// **'Feltöltés a kijelzőre…'**
  String get firmwareUploading;

  /// No description provided for @firmwareRestarting.
  ///
  /// In hu, this message translates to:
  /// **'A kijelző újraindul…'**
  String get firmwareRestarting;

  /// No description provided for @firmwareDone.
  ///
  /// In hu, this message translates to:
  /// **'Frissítve: {version}.'**
  String firmwareDone(String version);

  /// No description provided for @firmwareFailed.
  ///
  /// In hu, this message translates to:
  /// **'A frissítés nem sikerült: {message}'**
  String firmwareFailed(String message);

  /// No description provided for @firmwareHint.
  ///
  /// In hu, this message translates to:
  /// **'A kijelző csak az aláírt Sidekick firmware-t fogadja el. Frissítés közben ne kapcsold ki a kijelzőt, és maradj ezen az oldalon.'**
  String get firmwareHint;

  /// No description provided for @displayNameLabel.
  ///
  /// In hu, this message translates to:
  /// **'Név (például Bejárat)'**
  String get displayNameLabel;

  /// No description provided for @displayFirmwareVersion.
  ///
  /// In hu, this message translates to:
  /// **'firmware {version}'**
  String displayFirmwareVersion(String version);

  /// No description provided for @displayBattery.
  ///
  /// In hu, this message translates to:
  /// **'Akku: ~{percent}% ({volts} V)'**
  String displayBattery(int percent, String volts);

  /// No description provided for @displayBatteryLow.
  ///
  /// In hu, this message translates to:
  /// **'Az akku a beállított határ alatt van, töltsd fel.'**
  String get displayBatteryLow;

  /// No description provided for @displayLockedHint.
  ///
  /// In hu, this message translates to:
  /// **'A kijelző jelszóval védett, és a RadRecon még nem ismeri. Oldd fel a jelszavával.'**
  String get displayLockedHint;

  /// No description provided for @displaySectionPicture.
  ///
  /// In hu, this message translates to:
  /// **'Kép'**
  String get displaySectionPicture;

  /// No description provided for @displayPowerLabel.
  ///
  /// In hu, this message translates to:
  /// **'Kép bekapcsolva'**
  String get displayPowerLabel;

  /// No description provided for @displayPowerHint.
  ///
  /// In hu, this message translates to:
  /// **'Kikapcsolva a kijelző sötét, de a hálózaton marad, és bármikor visszakapcsolható.'**
  String get displayPowerHint;

  /// No description provided for @displayBrightness.
  ///
  /// In hu, this message translates to:
  /// **'Fényerő: {percent}%'**
  String displayBrightness(int percent);

  /// No description provided for @displayOrientationLabel.
  ///
  /// In hu, this message translates to:
  /// **'Forgatás'**
  String get displayOrientationLabel;

  /// No description provided for @displayOrientationUp.
  ///
  /// In hu, this message translates to:
  /// **'Fel'**
  String get displayOrientationUp;

  /// No description provided for @displayOrientationRight.
  ///
  /// In hu, this message translates to:
  /// **'Jobbra'**
  String get displayOrientationRight;

  /// No description provided for @displayOrientationDown.
  ///
  /// In hu, this message translates to:
  /// **'Fejjel lefelé'**
  String get displayOrientationDown;

  /// No description provided for @displayOrientationLeft.
  ///
  /// In hu, this message translates to:
  /// **'Balra'**
  String get displayOrientationLeft;

  /// No description provided for @displaySettingsSavedHint.
  ///
  /// In hu, this message translates to:
  /// **'A kijelző a fényerőt és a forgatást megjegyzi, újraindítás után is így indul.'**
  String get displaySettingsSavedHint;

  /// No description provided for @displayBuzzerTest.
  ///
  /// In hu, this message translates to:
  /// **'Hangjelző próba'**
  String get displayBuzzerTest;

  /// No description provided for @displaySectionAccess.
  ///
  /// In hu, this message translates to:
  /// **'Hozzáférés'**
  String get displaySectionAccess;

  /// No description provided for @displayKeyForgotten.
  ///
  /// In hu, this message translates to:
  /// **'A jelszót elfelejtettem.'**
  String get displayKeyForgotten;

  /// No description provided for @displayOffShort.
  ///
  /// In hu, this message translates to:
  /// **'kikapcsolva'**
  String get displayOffShort;

  /// No description provided for @signSpeed.
  ///
  /// In hu, this message translates to:
  /// **'Görgetés sebessége'**
  String get signSpeed;

  /// No description provided for @signTextSize.
  ///
  /// In hu, this message translates to:
  /// **'Betűméret'**
  String get signTextSize;

  /// No description provided for @signTextSizeSmall.
  ///
  /// In hu, this message translates to:
  /// **'kicsi'**
  String get signTextSizeSmall;

  /// No description provided for @signTextSizeTall.
  ///
  /// In hu, this message translates to:
  /// **'magas'**
  String get signTextSizeTall;

  /// No description provided for @signTextSizeLarge.
  ///
  /// In hu, this message translates to:
  /// **'nagy'**
  String get signTextSizeLarge;

  /// No description provided for @autoLogEventsTitle.
  ///
  /// In hu, this message translates to:
  /// **'Események'**
  String get autoLogEventsTitle;

  /// No description provided for @autoLogEventsClear.
  ///
  /// In hu, this message translates to:
  /// **'Események törlése'**
  String get autoLogEventsClear;

  /// No description provided for @autoLogEventsShowAll.
  ///
  /// In hu, this message translates to:
  /// **'Mind a {count} esemény'**
  String autoLogEventsShowAll(int count);

  /// No description provided for @autoLogEventsShowLess.
  ///
  /// In hu, this message translates to:
  /// **'Kevesebb'**
  String get autoLogEventsShowLess;

  /// No description provided for @autoLogEventStart.
  ///
  /// In hu, this message translates to:
  /// **'Mérés indítva, {count} csatorna'**
  String autoLogEventStart(int count);

  /// No description provided for @autoLogEventStop.
  ///
  /// In hu, this message translates to:
  /// **'Mérés leállítva, {count} rögzített pont'**
  String autoLogEventStop(int count);

  /// No description provided for @autoLogEventAlarm.
  ///
  /// In hu, this message translates to:
  /// **'Riasztási szint túllépve: {channel}, {value}'**
  String autoLogEventAlarm(String channel, String value);

  /// No description provided for @autoLogEventWarning.
  ///
  /// In hu, this message translates to:
  /// **'Figyelmeztetési szint túllépve: {channel}, {value}'**
  String autoLogEventWarning(String channel, String value);

  /// No description provided for @autoLogEventNormal.
  ///
  /// In hu, this message translates to:
  /// **'Normál szinten: {channel}, {value}'**
  String autoLogEventNormal(String channel, String value);

  /// No description provided for @autoLogEventReadError.
  ///
  /// In hu, this message translates to:
  /// **'Olvasási hiba: {instrument}: {message}'**
  String autoLogEventReadError(String instrument, String message);

  /// No description provided for @autoLogEventRecovered.
  ///
  /// In hu, this message translates to:
  /// **'Kapcsolat helyreállt: {instrument} ({count} sikertelen olvasás után)'**
  String autoLogEventRecovered(String instrument, int count);

  /// No description provided for @autoLogEventWifiBound.
  ///
  /// In hu, this message translates to:
  /// **'A wifin nincs internet: a műszer forgalma a wifin marad, nem a mobilneten.'**
  String get autoLogEventWifiBound;

  /// No description provided for @autoLogFullScreen.
  ///
  /// In hu, this message translates to:
  /// **'Teljes képernyős műszer'**
  String get autoLogFullScreen;

  /// No description provided for @autoLogFullScreenExit.
  ///
  /// In hu, this message translates to:
  /// **'Kilépés a teljes képernyőből'**
  String get autoLogFullScreenExit;

  /// No description provided for @navDocuments.
  ///
  /// In hu, this message translates to:
  /// **'Dokuk'**
  String get navDocuments;

  /// No description provided for @navWarningSign.
  ///
  /// In hu, this message translates to:
  /// **'Kijelzés'**
  String get navWarningSign;

  /// No description provided for @navExtDisplays.
  ///
  /// In hu, this message translates to:
  /// **'Kijelzők'**
  String get navExtDisplays;

  /// No description provided for @navPhoneDisplay.
  ///
  /// In hu, this message translates to:
  /// **'Telefon kijelző'**
  String get navPhoneDisplay;

  /// No description provided for @phoneDisplayNormalStyle.
  ///
  /// In hu, this message translates to:
  /// **'Telefonos kép'**
  String get phoneDisplayNormalStyle;

  /// No description provided for @phoneDisplayLedStyle.
  ///
  /// In hu, this message translates to:
  /// **'LED-es kép'**
  String get phoneDisplayLedStyle;

  /// No description provided for @signPresetAdd.
  ///
  /// In hu, this message translates to:
  /// **'Hozzáadás'**
  String get signPresetAdd;

  /// No description provided for @signPresetEditTitle.
  ///
  /// In hu, this message translates to:
  /// **'Gyakori szöveg'**
  String get signPresetEditTitle;

  /// No description provided for @signPresetEditHint.
  ///
  /// In hu, this message translates to:
  /// **'Koppintásra beíródik, az × törli, hosszan nyomva szerkeszthető.'**
  String get signPresetEditHint;

  /// No description provided for @signPresetDeleted.
  ///
  /// In hu, this message translates to:
  /// **'Törölve: {text}'**
  String signPresetDeleted(String text);

  /// No description provided for @signPresetUndo.
  ///
  /// In hu, this message translates to:
  /// **'Visszavonás'**
  String get signPresetUndo;

  /// No description provided for @autoLogEventsCopy.
  ///
  /// In hu, this message translates to:
  /// **'Másolás a vágólapra'**
  String get autoLogEventsCopy;

  /// No description provided for @autoLogEventsCopied.
  ///
  /// In hu, this message translates to:
  /// **'Az események a vágólapra kerültek.'**
  String get autoLogEventsCopied;

  /// No description provided for @autoLogEventsShare.
  ///
  /// In hu, this message translates to:
  /// **'Küldés (e-mail, üzenet, fájl)'**
  String get autoLogEventsShare;

  /// No description provided for @autoLogEventsFileTitle.
  ///
  /// In hu, this message translates to:
  /// **'RadRecon – automatikus mérés eseményei'**
  String get autoLogEventsFileTitle;

  /// No description provided for @navFullScreen.
  ///
  /// In hu, this message translates to:
  /// **'Műszer'**
  String get navFullScreen;

  /// No description provided for @navSaveAndNew.
  ///
  /// In hu, this message translates to:
  /// **'Mentés + új'**
  String get navSaveAndNew;

  /// No description provided for @navAutoLog.
  ///
  /// In hu, this message translates to:
  /// **'Auto mérés'**
  String get navAutoLog;

  /// No description provided for @navProtocol.
  ///
  /// In hu, this message translates to:
  /// **'Jegyzőkönyv'**
  String get navProtocol;

  /// No description provided for @navSearching.
  ///
  /// In hu, this message translates to:
  /// **'Keresés…'**
  String get navSearching;

  /// No description provided for @navAddIp.
  ///
  /// In hu, this message translates to:
  /// **'IP-cím'**
  String get navAddIp;

  /// No description provided for @navNewCompany.
  ///
  /// In hu, this message translates to:
  /// **'Új cég'**
  String get navNewCompany;

  /// No description provided for @navCompanyFromFile.
  ///
  /// In hu, this message translates to:
  /// **'Fájlból'**
  String get navCompanyFromFile;

  /// No description provided for @extDisplayLayoutValueUnit.
  ///
  /// In hu, this message translates to:
  /// **'Érték és mértékegység'**
  String get extDisplayLayoutValueUnit;

  /// No description provided for @extDisplayLayoutValueUnitHint.
  ///
  /// In hu, this message translates to:
  /// **'Felül nagy betűkkel az érték, alatta a mértékegység (pl. nSv/h).'**
  String get extDisplayLayoutValueUnitHint;

  /// No description provided for @autoLogEventFirstValue.
  ///
  /// In hu, this message translates to:
  /// **'Első érték megérkezett: {value}'**
  String autoLogEventFirstValue(String value);

  /// No description provided for @autoLogAvgSwitch.
  ///
  /// In hu, this message translates to:
  /// **'Átlagolt mentés'**
  String get autoLogAvgSwitch;

  /// No description provided for @autoLogAvgSwitchHint.
  ///
  /// In hu, this message translates to:
  /// **'Nem minden leolvasást ment, hanem az átlagot a bizonytalansággal. Az átlagolás alatt maradj egy helyben.'**
  String get autoLogAvgSwitchHint;

  /// No description provided for @autoLogAvgFixed.
  ///
  /// In hu, this message translates to:
  /// **'Fix idő'**
  String get autoLogAvgFixed;

  /// No description provided for @autoLogAvgPrecision.
  ///
  /// In hu, this message translates to:
  /// **'Cél pontosság'**
  String get autoLogAvgPrecision;

  /// No description provided for @autoLogAvgSecondsLabel.
  ///
  /// In hu, this message translates to:
  /// **'Átlagolási idő (másodperc)'**
  String get autoLogAvgSecondsLabel;

  /// No description provided for @autoLogAvgTargetLabel.
  ///
  /// In hu, this message translates to:
  /// **'Cél bizonytalanság (k=2), %'**
  String get autoLogAvgTargetLabel;

  /// No description provided for @autoLogAvgMaxLabel.
  ///
  /// In hu, this message translates to:
  /// **'Legfeljebb (másodperc)'**
  String get autoLogAvgMaxLabel;

  /// No description provided for @autoLogAvgInvalid.
  ///
  /// In hu, this message translates to:
  /// **'Az átlagolási idő legalább {seconds} másodperc legyen (5 s és az időköz kétszerese), a cél bizonytalanság 0,5 és 100 % között.'**
  String autoLogAvgInvalid(int seconds);

  /// No description provided for @autoLogAvgStayStill.
  ///
  /// In hu, this message translates to:
  /// **'Átlagolás folyik – ne mozogj a műszerrel!'**
  String get autoLogAvgStayStill;

  /// No description provided for @autoLogAvgProgress.
  ///
  /// In hu, this message translates to:
  /// **'Átlagolás: {elapsed} / {total} s · {count} leolvasás'**
  String autoLogAvgProgress(int elapsed, int total, int count);

  /// No description provided for @autoLogAvgUncertainty.
  ///
  /// In hu, this message translates to:
  /// **'Bizonytalanság most: ±{percent} % (k=2)'**
  String autoLogAvgUncertainty(String percent);

  /// No description provided for @autoLogAvgUncertaintyPending.
  ///
  /// In hu, this message translates to:
  /// **'Bizonytalanság: még kevés a leolvasás'**
  String get autoLogAvgUncertaintyPending;

  /// No description provided for @autoLogAvgStartFixed.
  ///
  /// In hu, this message translates to:
  /// **'Átlagolt mentés: {seconds} másodpercenként egy átlag-pont'**
  String autoLogAvgStartFixed(int seconds);

  /// No description provided for @autoLogAvgStartTarget.
  ///
  /// In hu, this message translates to:
  /// **'Átlagolt mentés: ±{percent} % (k=2) eléréséig, legfeljebb {seconds} s-ig'**
  String autoLogAvgStartTarget(String percent, int seconds);

  /// No description provided for @autoLogAvgSaved.
  ///
  /// In hu, this message translates to:
  /// **'Átlag mentve ({channel}): {value} (1σ, n={count}, {seconds} s)'**
  String autoLogAvgSaved(String channel, String value, int count, int seconds);

  /// No description provided for @autoLogAvgTargetMissed.
  ///
  /// In hu, this message translates to:
  /// **'A cél pontosság {seconds} s alatt nem jött ki, az átlag így is mentve.'**
  String autoLogAvgTargetMissed(int seconds);

  /// No description provided for @autoLogAvgMoved.
  ///
  /// In hu, this message translates to:
  /// **'Elmozdulás átlagolás közben: {instrument}, kb. {meters} m'**
  String autoLogAvgMoved(String instrument, int meters);

  /// No description provided for @autoLogAvgMovedNote.
  ///
  /// In hu, this message translates to:
  /// **'Átlagolás közben kb. {meters} m elmozdulás'**
  String autoLogAvgMovedNote(int meters);

  /// No description provided for @simShot.
  ///
  /// In hu, this message translates to:
  /// **'Támadóidő'**
  String get simShot;

  /// No description provided for @simGame.
  ///
  /// In hu, this message translates to:
  /// **'Játékidő'**
  String get simGame;

  /// No description provided for @simScore.
  ///
  /// In hu, this message translates to:
  /// **'Eredmény'**
  String get simScore;

  /// No description provided for @simExclusions.
  ///
  /// In hu, this message translates to:
  /// **'Kiállítások'**
  String get simExclusions;

  /// No description provided for @simTimeout.
  ///
  /// In hu, this message translates to:
  /// **'Időkérés'**
  String get simTimeout;

  /// No description provided for @simLap.
  ///
  /// In hu, this message translates to:
  /// **'Köridő'**
  String get simLap;

  /// No description provided for @simTotal.
  ///
  /// In hu, this message translates to:
  /// **'Összidő'**
  String get simTotal;

  /// No description provided for @simLaps.
  ///
  /// In hu, this message translates to:
  /// **'Körök'**
  String get simLaps;

  /// No description provided for @simTimeOfDay.
  ///
  /// In hu, this message translates to:
  /// **'Pontos idő'**
  String get simTimeOfDay;

  /// No description provided for @bgSectionTitle.
  ///
  /// In hu, this message translates to:
  /// **'Háttérben'**
  String get bgSectionTitle;

  /// No description provided for @bgAutomatic.
  ///
  /// In hu, this message translates to:
  /// **'Automatikus (alapértelmezett)'**
  String get bgAutomatic;

  /// No description provided for @bgAutomaticHint.
  ///
  /// In hu, this message translates to:
  /// **'A futó automatikus mérés háttérben is gyűjti az adatokat és frissíti a kijelzőket. Mérés nélkül a kijelzők portja felszabadul, így ugyanezen a telefonon a TimerSidekick vagy a MatchSidekick is elérheti a kijelzőket.'**
  String get bgAutomaticHint;

  /// No description provided for @bgAlwaysStop.
  ///
  /// In hu, this message translates to:
  /// **'Mindig leáll'**
  String get bgAlwaysStop;

  /// No description provided for @bgAlwaysStopHint.
  ///
  /// In hu, this message translates to:
  /// **'Háttérbe kerüléskor vagy a képernyő lezárásakor az automatikus mérés leáll, és a kijelzők portja felszabadul.'**
  String get bgAlwaysStopHint;

  /// No description provided for @bgAlwaysRun.
  ///
  /// In hu, this message translates to:
  /// **'Mindig fut tovább'**
  String get bgAlwaysRun;

  /// No description provided for @bgAlwaysRunHint.
  ///
  /// In hu, this message translates to:
  /// **'A kijelzők portja háttérben sem szabadul fel. Ilyenkor ugyanezen a telefonon a TimerSidekick és a MatchSidekick nem éri el a kijelzőket.'**
  String get bgAlwaysRunHint;

  /// No description provided for @bgPhoneNote.
  ///
  /// In hu, this message translates to:
  /// **'A telefon rendszere a háttérben lévő appot egy idő után felfüggesztheti, főleg iPhone-on. Hosszú méréshez tartsd előtérben az appot.'**
  String get bgPhoneNote;

  /// No description provided for @signPreview.
  ///
  /// In hu, this message translates to:
  /// **'Előnézet'**
  String get signPreview;

  /// No description provided for @signPreviewTooltip.
  ///
  /// In hu, this message translates to:
  /// **'A beállított tábla teljes képernyőn ezen a telefonon, kiküldés előtt'**
  String get signPreviewTooltip;

  /// No description provided for @signPreviewHint.
  ///
  /// In hu, this message translates to:
  /// **'Így fog kinézni a kijelzőkön. Koppints a bezáráshoz.'**
  String get signPreviewHint;

  /// No description provided for @displaysPurpose.
  ///
  /// In hu, this message translates to:
  /// **'Ugyanazon a LAN- vagy WiFi-hálózaton lévő LED-kijelzőkön vagy kijelzőként futó telefonokon figyelmeztető információt tehetsz ki a helyszínen lévőknek, automatikus adatlekérdezésnél pedig a mért érték jelenik meg rajtuk.'**
  String get displaysPurpose;

  /// No description provided for @ocrProfiles.
  ///
  /// In hu, this message translates to:
  /// **'Kamerás profilok'**
  String get ocrProfiles;

  /// No description provided for @ocrProfile.
  ///
  /// In hu, this message translates to:
  /// **'Profil'**
  String get ocrProfile;

  /// No description provided for @ocrProfileTitle.
  ///
  /// In hu, this message translates to:
  /// **'Kamerás profil'**
  String get ocrProfileTitle;

  /// No description provided for @ocrProfilesEmpty.
  ///
  /// In hu, this message translates to:
  /// **'Még nincs kamerás profil. Vegyél fel egyet a műszer kijelzőjéhez, és az app a kameraképről olvassa le az értéket.'**
  String get ocrProfilesEmpty;

  /// No description provided for @ocrNewProfile.
  ///
  /// In hu, this message translates to:
  /// **'Új profil'**
  String get ocrNewProfile;

  /// No description provided for @ocrGeneric.
  ///
  /// In hu, this message translates to:
  /// **'Kamera (általános)'**
  String get ocrGeneric;

  /// No description provided for @ocrDuplicate.
  ///
  /// In hu, this message translates to:
  /// **'Másolat készítése'**
  String get ocrDuplicate;

  /// No description provided for @ocrCopyName.
  ///
  /// In hu, this message translates to:
  /// **'{name} (másolat)'**
  String ocrCopyName(String name);

  /// No description provided for @ocrDeleteTitle.
  ///
  /// In hu, this message translates to:
  /// **'Profil törlése'**
  String get ocrDeleteTitle;

  /// No description provided for @ocrDeleteBody.
  ///
  /// In hu, this message translates to:
  /// **'Törlöd ezt a profilt: {name}? A vele rögzített mérések megmaradnak.'**
  String ocrDeleteBody(String name);

  /// No description provided for @ocrSettingsTitle.
  ///
  /// In hu, this message translates to:
  /// **'Kamera beállítás'**
  String get ocrSettingsTitle;

  /// No description provided for @ocrUnitApp.
  ///
  /// In hu, this message translates to:
  /// **'Csak a szám, az app mértékegységével'**
  String get ocrUnitApp;

  /// No description provided for @ocrNumberOnlyHelper.
  ///
  /// In hu, this message translates to:
  /// **'A kijelzőn látszó betűket kihagyja. Ha egyértelműen más mértékegységet lát, nem veszi át az értéket.'**
  String get ocrNumberOnlyHelper;

  /// No description provided for @ocrIssueUnitDiffers.
  ///
  /// In hu, this message translates to:
  /// **'A kijelzőn más mértékegység látszik, mint a beállított.'**
  String get ocrIssueUnitDiffers;

  /// No description provided for @ocrTabCamera.
  ///
  /// In hu, this message translates to:
  /// **'Előnézet'**
  String get ocrTabCamera;

  /// No description provided for @ocrTabSettings.
  ///
  /// In hu, this message translates to:
  /// **'Beállítások'**
  String get ocrTabSettings;

  /// No description provided for @ocrProfileName.
  ///
  /// In hu, this message translates to:
  /// **'Profil neve'**
  String get ocrProfileName;

  /// No description provided for @ocrManufacturer.
  ///
  /// In hu, this message translates to:
  /// **'Gyártó (opcionális)'**
  String get ocrManufacturer;

  /// No description provided for @ocrModel.
  ///
  /// In hu, this message translates to:
  /// **'Típus (opcionális)'**
  String get ocrModel;

  /// No description provided for @ocrInstrumentHelper.
  ///
  /// In hu, this message translates to:
  /// **'A pontok ezt a műszert és a kalibrációját kapják.'**
  String get ocrInstrumentHelper;

  /// No description provided for @ocrRoiValue.
  ///
  /// In hu, this message translates to:
  /// **'Érték'**
  String get ocrRoiValue;

  /// No description provided for @ocrRoiUnit.
  ///
  /// In hu, this message translates to:
  /// **'Mértékegység'**
  String get ocrRoiUnit;

  /// No description provided for @ocrUnitPlace.
  ///
  /// In hu, this message translates to:
  /// **'Hol látszik a mértékegység'**
  String get ocrUnitPlace;

  /// No description provided for @ocrUnitTogether.
  ///
  /// In hu, this message translates to:
  /// **'Az értékkel együtt'**
  String get ocrUnitTogether;

  /// No description provided for @ocrUnitSeparate.
  ///
  /// In hu, this message translates to:
  /// **'Külön területen'**
  String get ocrUnitSeparate;

  /// No description provided for @ocrUnitAlternating.
  ///
  /// In hu, this message translates to:
  /// **'Az értékkel váltakozva'**
  String get ocrUnitAlternating;

  /// No description provided for @ocrUnitManual.
  ///
  /// In hu, this message translates to:
  /// **'Csak a szám, megadott mértékegységgel'**
  String get ocrUnitManual;

  /// No description provided for @ocrConfiguredUnit.
  ///
  /// In hu, this message translates to:
  /// **'Beállított mértékegység'**
  String get ocrConfiguredUnit;

  /// No description provided for @ocrConfiguredUnitHelper.
  ///
  /// In hu, this message translates to:
  /// **'A mérés ebben az egységben kapja az értéket. Más felismert egységet csak ismert szorzóval vált át.'**
  String get ocrConfiguredUnitHelper;

  /// No description provided for @ocrAliasHelper.
  ///
  /// In hu, this message translates to:
  /// **'Ha a felismerő egy egységet mindig másképp olvas (például µSv/h helyett pSv/h), itt rendelheted a helyes egységhez.'**
  String get ocrAliasHelper;

  /// No description provided for @ocrAliasAdd.
  ///
  /// In hu, this message translates to:
  /// **'Írásmód hozzáadása'**
  String get ocrAliasAdd;

  /// No description provided for @ocrAliasText.
  ///
  /// In hu, this message translates to:
  /// **'Felismert szöveg'**
  String get ocrAliasText;

  /// No description provided for @ocrSectionRecognition.
  ///
  /// In hu, this message translates to:
  /// **'Felismerés'**
  String get ocrSectionRecognition;

  /// No description provided for @ocrDisplayType.
  ///
  /// In hu, this message translates to:
  /// **'Kijelző fajtája'**
  String get ocrDisplayType;

  /// No description provided for @ocrDisplayDotMatrix.
  ///
  /// In hu, this message translates to:
  /// **'Pontmátrix'**
  String get ocrDisplayDotMatrix;

  /// No description provided for @ocrDisplayOther.
  ///
  /// In hu, this message translates to:
  /// **'Egyéb'**
  String get ocrDisplayOther;

  /// No description provided for @ocrMethod.
  ///
  /// In hu, this message translates to:
  /// **'Felismerés módja'**
  String get ocrMethod;

  /// No description provided for @ocrMethodHelper.
  ///
  /// In hu, this message translates to:
  /// **'Szegmenses LCD- és LED-számokhoz a hétszegmenses, pontmátrixos vagy grafikus kijelzőhöz az általános való.'**
  String get ocrMethodHelper;

  /// No description provided for @ocrMethodAuto.
  ///
  /// In hu, this message translates to:
  /// **'Mindkettő, egyezéssel'**
  String get ocrMethodAuto;

  /// No description provided for @ocrMethodGeneral.
  ///
  /// In hu, this message translates to:
  /// **'Általános szövegfelismerés'**
  String get ocrMethodGeneral;

  /// No description provided for @ocrMethodSevenSegment.
  ///
  /// In hu, this message translates to:
  /// **'Hétszegmenses'**
  String get ocrMethodSevenSegment;

  /// No description provided for @ocrDecimalSeparator.
  ///
  /// In hu, this message translates to:
  /// **'Tizedesjel a kijelzőn'**
  String get ocrDecimalSeparator;

  /// No description provided for @ocrDecimalAuto.
  ///
  /// In hu, this message translates to:
  /// **'Automatikus'**
  String get ocrDecimalAuto;

  /// No description provided for @ocrDecimalDot.
  ///
  /// In hu, this message translates to:
  /// **'Pont (1.23)'**
  String get ocrDecimalDot;

  /// No description provided for @ocrDecimalComma.
  ///
  /// In hu, this message translates to:
  /// **'Vessző (1,23)'**
  String get ocrDecimalComma;

  /// No description provided for @ocrDecimalNone.
  ///
  /// In hu, this message translates to:
  /// **'Nincs, egész számok'**
  String get ocrDecimalNone;

  /// No description provided for @ocrDecimals.
  ///
  /// In hu, this message translates to:
  /// **'Tizedesjegyek száma (opcionális)'**
  String get ocrDecimals;

  /// No description provided for @ocrDecimalsHelper.
  ///
  /// In hu, this message translates to:
  /// **'Csak akkor add meg, ha a műszer mindig ugyanannyi tizedesjegyet mutat. Védelem az elveszett tizedespont ellen.'**
  String get ocrDecimalsHelper;

  /// No description provided for @ocrRangeMin.
  ///
  /// In hu, this message translates to:
  /// **'Várt minimum'**
  String get ocrRangeMin;

  /// No description provided for @ocrRangeMax.
  ///
  /// In hu, this message translates to:
  /// **'Várt maximum'**
  String get ocrRangeMax;

  /// No description provided for @ocrRangeInvalid.
  ///
  /// In hu, this message translates to:
  /// **'A minimum legyen kisebb a maximumnál.'**
  String get ocrRangeInvalid;

  /// No description provided for @ocrMinConfidence.
  ///
  /// In hu, this message translates to:
  /// **'Legkisebb megbízhatóság'**
  String get ocrMinConfidence;

  /// No description provided for @ocrStableFrames.
  ///
  /// In hu, this message translates to:
  /// **'Szükséges egyező leolvasások'**
  String get ocrStableFrames;

  /// No description provided for @ocrFrequency.
  ///
  /// In hu, this message translates to:
  /// **'Felismerés gyakorisága'**
  String get ocrFrequency;

  /// No description provided for @ocrFrequencyHelper.
  ///
  /// In hu, this message translates to:
  /// **'Ha a kijelző másodpercenként frissül, a gyakoriság legyen nagyobb a szükséges egyező leolvasások számánál, különben az érték sosem lesz stabil.'**
  String get ocrFrequencyHelper;

  /// No description provided for @ocrSectionImage.
  ///
  /// In hu, this message translates to:
  /// **'Kép'**
  String get ocrSectionImage;

  /// No description provided for @ocrRotation.
  ///
  /// In hu, this message translates to:
  /// **'Kép forgatása'**
  String get ocrRotation;

  /// No description provided for @ocrBrightness.
  ///
  /// In hu, this message translates to:
  /// **'Fényerő'**
  String get ocrBrightness;

  /// No description provided for @ocrContrast.
  ///
  /// In hu, this message translates to:
  /// **'Kontraszt'**
  String get ocrContrast;

  /// No description provided for @ocrDenoise.
  ///
  /// In hu, this message translates to:
  /// **'Zajszűrés'**
  String get ocrDenoise;

  /// No description provided for @ocrAcquisitionMode.
  ///
  /// In hu, this message translates to:
  /// **'Rögzítés módja'**
  String get ocrAcquisitionMode;

  /// No description provided for @ocrAcquisitionHelper.
  ///
  /// In hu, this message translates to:
  /// **'Az időköz az automatikus mérésnél állítható. Átlagolt mentésnél és távolság szerinti rögzítésnél mindig az időzítés számít.'**
  String get ocrAcquisitionHelper;

  /// No description provided for @ocrModeTime.
  ///
  /// In hu, this message translates to:
  /// **'Időközönként'**
  String get ocrModeTime;

  /// No description provided for @ocrModeChange.
  ///
  /// In hu, this message translates to:
  /// **'Változáskor'**
  String get ocrModeChange;

  /// No description provided for @ocrModeCombined.
  ///
  /// In hu, this message translates to:
  /// **'Időközönként és változáskor'**
  String get ocrModeCombined;

  /// No description provided for @ocrChangeThreshold.
  ///
  /// In hu, this message translates to:
  /// **'Legkisebb jelentős változás'**
  String get ocrChangeThreshold;

  /// No description provided for @ocrChangeHelper.
  ///
  /// In hu, this message translates to:
  /// **'0: minden stabil értékváltozást rögzít.'**
  String get ocrChangeHelper;

  /// No description provided for @ocrStatusStarting.
  ///
  /// In hu, this message translates to:
  /// **'Kamera indul…'**
  String get ocrStatusStarting;

  /// No description provided for @ocrStatusSearching.
  ///
  /// In hu, this message translates to:
  /// **'Kijelző keresése'**
  String get ocrStatusSearching;

  /// No description provided for @ocrStatusConfirming.
  ///
  /// In hu, this message translates to:
  /// **'Ellenőrzés, tartsd mozdulatlanul'**
  String get ocrStatusConfirming;

  /// No description provided for @ocrStatusStable.
  ///
  /// In hu, this message translates to:
  /// **'Stabil leolvasás'**
  String get ocrStatusStable;

  /// No description provided for @ocrStatusUncertain.
  ///
  /// In hu, this message translates to:
  /// **'Bizonytalan leolvasás'**
  String get ocrStatusUncertain;

  /// No description provided for @ocrStatusUnknownUnit.
  ///
  /// In hu, this message translates to:
  /// **'Ismeretlen mértékegység'**
  String get ocrStatusUnknownUnit;

  /// No description provided for @ocrStatusInvalid.
  ///
  /// In hu, this message translates to:
  /// **'Érvénytelen leolvasás'**
  String get ocrStatusInvalid;

  /// No description provided for @ocrStatusPaused.
  ///
  /// In hu, this message translates to:
  /// **'Szüneteltetve'**
  String get ocrStatusPaused;

  /// No description provided for @ocrStatusCameraError.
  ///
  /// In hu, this message translates to:
  /// **'Kamerahiba'**
  String get ocrStatusCameraError;

  /// No description provided for @ocrStatusEngineError.
  ///
  /// In hu, this message translates to:
  /// **'Szövegfelismerési hiba'**
  String get ocrStatusEngineError;

  /// No description provided for @ocrIssueNoNumber.
  ///
  /// In hu, this message translates to:
  /// **'Nincs felismerhető szám a kijelölt területen.'**
  String get ocrIssueNoNumber;

  /// No description provided for @ocrIssueMultiple.
  ///
  /// In hu, this message translates to:
  /// **'Több szám látszik. Szűkítsd a területet egyetlen értékre.'**
  String get ocrIssueMultiple;

  /// No description provided for @ocrIssueAmbiguous.
  ///
  /// In hu, this message translates to:
  /// **'Nem egyértelmű karakter a számban.'**
  String get ocrIssueAmbiguous;

  /// No description provided for @ocrIssueIncomplete.
  ///
  /// In hu, this message translates to:
  /// **'A szám hiányos.'**
  String get ocrIssueIncomplete;

  /// No description provided for @ocrIssueSeparator.
  ///
  /// In hu, this message translates to:
  /// **'A tizedesjel nem egyértelmű. Állítsd be a profilban.'**
  String get ocrIssueSeparator;

  /// No description provided for @ocrIssueSeparatorMissing.
  ///
  /// In hu, this message translates to:
  /// **'Valószínűleg hiányzik a tizedesjel. Ellenőrizd a kijelzőn.'**
  String get ocrIssueSeparatorMissing;

  /// No description provided for @ocrIssueOverRange.
  ///
  /// In hu, this message translates to:
  /// **'A műszer méréstartományon kívüli értéket vagy hibát jelez.'**
  String get ocrIssueOverRange;

  /// No description provided for @ocrIssueUnitMissing.
  ///
  /// In hu, this message translates to:
  /// **'Nem látszik mértékegység. Jelöld ki, vagy add meg kézzel.'**
  String get ocrIssueUnitMissing;

  /// No description provided for @ocrIssueUnitUnknown.
  ///
  /// In hu, this message translates to:
  /// **'A mértékegység nem azonosítható vagy nem váltható át.'**
  String get ocrIssueUnitUnknown;

  /// No description provided for @ocrIssueOutOfRange.
  ///
  /// In hu, this message translates to:
  /// **'Az érték a várt tartományon kívül van. Ha helyes, erősítsd meg.'**
  String get ocrIssueOutOfRange;

  /// No description provided for @ocrIssueLowConfidence.
  ///
  /// In hu, this message translates to:
  /// **'Alacsony megbízhatóság. Menj közelebb, vagy javíts a fényeken.'**
  String get ocrIssueLowConfidence;

  /// No description provided for @ocrIssueDisagree.
  ///
  /// In hu, this message translates to:
  /// **'A két felismerő mást olvasott.'**
  String get ocrIssueDisagree;

  /// No description provided for @ocrNoValidReading.
  ///
  /// In hu, this message translates to:
  /// **'nincs friss, stabil leolvasás a kijelzőről'**
  String get ocrNoValidReading;

  /// No description provided for @ocrConfidenceValue.
  ///
  /// In hu, this message translates to:
  /// **'Megbízhatóság: {percent}%'**
  String ocrConfidenceValue(int percent);

  /// No description provided for @ocrRawText.
  ///
  /// In hu, this message translates to:
  /// **'Felismert szöveg'**
  String get ocrRawText;

  /// No description provided for @ocrVerifyNotice.
  ///
  /// In hu, this message translates to:
  /// **'A kamerával leolvasott értéket mindig ellenőrizd a műszer kijelzőjén, különösen sugárvédelmi és ABV-helyzetben.'**
  String get ocrVerifyNotice;

  /// No description provided for @ocrCorrect.
  ///
  /// In hu, this message translates to:
  /// **'Javítás'**
  String get ocrCorrect;

  /// No description provided for @ocrCorrectTitle.
  ///
  /// In hu, this message translates to:
  /// **'Érték javítása vagy megerősítése'**
  String get ocrCorrectTitle;

  /// No description provided for @ocrCorrectInvalid.
  ///
  /// In hu, this message translates to:
  /// **'Adj meg számot, és válassz mértékegységet.'**
  String get ocrCorrectInvalid;

  /// No description provided for @ocrTorch.
  ///
  /// In hu, this message translates to:
  /// **'Lámpa'**
  String get ocrTorch;

  /// No description provided for @ocrRetry.
  ///
  /// In hu, this message translates to:
  /// **'Újra'**
  String get ocrRetry;

  /// No description provided for @ocrPause.
  ///
  /// In hu, this message translates to:
  /// **'Szünet'**
  String get ocrPause;

  /// No description provided for @ocrResume.
  ///
  /// In hu, this message translates to:
  /// **'Folytatás'**
  String get ocrResume;

  /// No description provided for @ocrAim.
  ///
  /// In hu, this message translates to:
  /// **'Terület igazítása'**
  String get ocrAim;

  /// No description provided for @ocrScanButton.
  ///
  /// In hu, this message translates to:
  /// **'Leolvasás a kijelzőről'**
  String get ocrScanButton;

  /// No description provided for @ocrScanTitle.
  ///
  /// In hu, this message translates to:
  /// **'Kijelző leolvasása'**
  String get ocrScanTitle;

  /// No description provided for @ocrUseValue.
  ///
  /// In hu, this message translates to:
  /// **'Érték átvétele'**
  String get ocrUseValue;

  /// No description provided for @ocrNoteRead.
  ///
  /// In hu, this message translates to:
  /// **'Kamerával leolvasva: „{text}”, megbízhatóság {confidence}'**
  String ocrNoteRead(String text, String confidence);

  /// No description provided for @ocrNoteCorrected.
  ///
  /// In hu, this message translates to:
  /// **'Kamerával leolvasva, kézzel megerősítve vagy javítva; felismert szöveg: „{text}”'**
  String ocrNoteCorrected(String text);

  /// No description provided for @ocrNoteAveraged.
  ///
  /// In hu, this message translates to:
  /// **'{count} kamerás leolvasás átlaga, legkisebb megbízhatóság {confidence}'**
  String ocrNoteAveraged(int count, String confidence);

  /// No description provided for @navPhoto.
  ///
  /// In hu, this message translates to:
  /// **'Fotó'**
  String get navPhoto;

  /// No description provided for @ocrStatusHeld.
  ///
  /// In hu, this message translates to:
  /// **'Megvan, az érték rögzítve'**
  String get ocrStatusHeld;

  /// No description provided for @ocrReset.
  ///
  /// In hu, this message translates to:
  /// **'Visszaállítás alapbeállításra'**
  String get ocrReset;

  /// No description provided for @ocrResetDone.
  ///
  /// In hu, this message translates to:
  /// **'Alapbeállítások visszaállítva. Mentéskor lesz végleges.'**
  String get ocrResetDone;

  /// No description provided for @ocrSaveAsNew.
  ///
  /// In hu, this message translates to:
  /// **'Mentés új profilként'**
  String get ocrSaveAsNew;

  /// No description provided for @ocrProfileSaved.
  ///
  /// In hu, this message translates to:
  /// **'Profil elmentve'**
  String get ocrProfileSaved;

  /// No description provided for @ocrUnsavedTitle.
  ///
  /// In hu, this message translates to:
  /// **'Mentsem a módosításokat?'**
  String get ocrUnsavedTitle;

  /// No description provided for @ocrDiscard.
  ///
  /// In hu, this message translates to:
  /// **'Elvetés'**
  String get ocrDiscard;

  /// No description provided for @ocrHintSwitch.
  ///
  /// In hu, this message translates to:
  /// **'Másik felismerés felajánlása'**
  String get ocrHintSwitch;

  /// No description provided for @ocrHintSwitchHelper.
  ///
  /// In hu, this message translates to:
  /// **'Ha nem jön össze érték. Minden profilra érvényes.'**
  String get ocrHintSwitchHelper;

  /// No description provided for @ocrTryOther.
  ///
  /// In hu, this message translates to:
  /// **'Próbáld ezzel'**
  String get ocrTryOther;

  /// No description provided for @ocrReadAgain.
  ///
  /// In hu, this message translates to:
  /// **'Új leolvasás'**
  String get ocrReadAgain;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'en',
    'es',
    'fr',
    'hu',
    'it',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'hu':
      return AppLocalizationsHu();
    case 'it':
      return AppLocalizationsIt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
