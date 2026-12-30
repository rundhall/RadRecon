import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rad_recon/l10n/app_localizations.dart';
import 'package:rad_recon/l10n/domain_labels.dart';
import 'package:rad_recon/models/concentration_unit.dart';
import 'package:rad_recon/models/gas_reading.dart';
import 'package:rad_recon/services/last_gases.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const ammonia = GasReading(
    name: 'Ammónia',
    formula: 'NH₃',
    concentration: 25,
    unit: ConcentrationUnit.ratio(RatioUnit.ppm),
  );
  const custom = GasReading(
    name: 'Saját anyag',
    formula: 'X',
    concentration: 1.5,
    unit: ConcentrationUnit.ratio(RatioUnit.lelPercent),
  );

  test('az anyag és az egység megmarad, a koncentráció nem', () async {
    SharedPreferences.setMockInitialValues({});
    await LastGasesController.load();
    expect(LastGasesController.current, isEmpty);

    await LastGasesController.remember([ammonia, custom]);
    await LastGasesController.remember(const []); // üres nem törli
    await LastGasesController.load();
    final all = LastGasesController.current;
    expect(all.map((g) => g.name), ['Ammónia', 'Saját anyag']);
    expect(all.last.unit.symbol, '%LEL');
    expect(all.every((g) => g.concentration == 0), isTrue);
  });

  test('összefoglaló a mérési listához', () {
    final hu = lookupAppLocalizations(const Locale('hu'));
    final text = gasSummaryText(hu, const [ammonia, custom]);
    expect(text, 'Ammónia: 25.0 ppm, Saját anyag: 1.5 %LEL');
    expect(gasSummaryText(hu, const []), '—');
  });
}
