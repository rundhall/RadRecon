# RadRecon 1.1.10 (build 20) – kiadás

## Újdonságok (bolti „What's new”, nyelvenként 500 karakter alatt)

### hu
- Átlagolt mentés az automatikus mérésben: fix ideig vagy cél pontosságig mér, és az átlagot a bizonytalansággal menti
- Teljes képernyős műszer mód és eseménylista (másolható, megosztható)
- Az app megjegyzi a legutóbbi automatikus mérés beállításait
- Feliratos alsó gombsávok a fő képernyőkön
- Mért érték külső LED-kijelzőn és telefonon, új kép: érték és mértékegység
- Figyelmeztető kijelző szerkeszthető szövegekkel
- Stabilabb Modbus-kapcsolat

### en
- Averaged saving in automatic logging: measures for a fixed time or to a target precision and saves the mean with its uncertainty
- Full-screen instrument mode and an event list you can copy and share
- The app remembers the settings of your last automatic logging
- Labelled bottom button bars on the main screens
- Measured value on external LED displays and phones, new value-and-unit layout
- Warning display with editable texts
- More reliable Modbus connection

### de
- Gemittelte Speicherung in der automatischen Erfassung: feste Zeit oder Zielgenauigkeit, Mittelwert mit Unsicherheit
- Vollbild-Messgerätemodus und Ereignisliste zum Kopieren und Teilen
- Die App merkt sich die Einstellungen der letzten automatischen Erfassung
- Beschriftete Schaltflächenleisten unten auf den Hauptbildschirmen
- Messwert auf externen LED-Anzeigen und Telefonen, neues Bild mit Wert und Einheit
- Warnanzeige mit bearbeitbaren Texten
- Stabilere Modbus-Verbindung

### fr
- Enregistrement moyenné : durée fixe ou précision visée, moyenne avec son incertitude
- Mode instrument plein écran et liste d’événements copiable et partageable
- L’app mémorise les réglages du dernier enregistrement automatique
- Barres de boutons libellés en bas des écrans principaux
- Mesure sur afficheurs LED externes et téléphones, nouvelle image valeur et unité
- Afficheur d’avertissement avec textes modifiables
- Connexion Modbus plus fiable

### es
- Guardado promediado en el registro automático: tiempo fijo o precisión objetivo, media con su incertidumbre
- Modo de instrumento a pantalla completa y lista de eventos que se puede copiar y compartir
- La app recuerda los ajustes del último registro automático
- Barras de botones con texto en la parte inferior de las pantallas principales
- Medición en pantallas LED externas y teléfonos, nueva imagen de valor y unidad
- Pantalla de aviso con textos editables
- Conexión Modbus más estable

### it
- Salvataggio mediato nella registrazione automatica: tempo fisso o precisione obiettivo, media con incertezza
- Modalità strumento a schermo intero ed elenco eventi da copiare e condividere
- L’app ricorda le impostazioni dell’ultima registrazione automatica
- Barre di pulsanti con testo in basso nelle schermate principali
- Misura su display LED esterni e telefoni, nuova immagine valore e unità
- Display di avviso con testi modificabili
- Connessione Modbus più stabile

## Ellenőrzőlista

1. `flutter gen-l10n`, `flutter analyze`, `flutter test` – mind hiba nélkül.
2. Kipróbálás telefonon: automatikus mérés átlagolással (fix idő és cél pontosság), leállítás félbehagyott ablakkal, eseménylista megosztása, külső kijelző érték + mértékegység képpel.
3. Firmware 1.1.24 (`Waterpolo_coach_assistant`): `pio run`, aláírt bin és manifest közzététele. Az érték + mértékegység képhez ez kell.
4. Commit és push (verzió: `pubspec.yaml` → 1.1.10+20).
5. Buildek: `./build_android_release.sh`, `./build_iphone_release.sh`, `./build_macos_dmg.sh`, Windowson `build_windows_release.bat`.
6. Feltöltés: Play Console, App Store Connect (a fenti újdonságok szövegével), a DMG és a Windows telepítő a `downloads` mappába.
7. A landing oldal és a kézikönyv (`landingpage/*/index.html`, `landingpage/user_manual/*/manual.html`) feltölthető most is.
8. **Csak miután a boltokban élesedett:** `landingpage/version.json` minden platformon `"latest_build": 20`, `"latest_version": "1.1.10"`, majd feltöltés. Előbb ne, mert az app ez alapján kínál frissítést.
