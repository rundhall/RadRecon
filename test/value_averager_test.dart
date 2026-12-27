import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:rad_recon/services/value_averager.dart';

void main() {
  test('stats of known sample', () {
    final s = valueStats([2, 4, 4, 4, 5, 5, 7, 9])!;
    expect(s.n, 8);
    expect(s.mean, 5);
    expect(s.stdDev, closeTo(2.13809, 1e-4));
    expect(s.standardError, closeTo(2.13809 / 2.8284271, 1e-4));
  });

  test('single value has no error', () {
    final s = valueStats([3.2])!;
    expect(s.standardError, isNull);
    expect(valueStats([]), isNull);
  });

  test('formatValueWithError rounds to 2 significant digits of the error', () {
    expect(formatValueWithError(0.123456, 0.00412), '0.1235 ± 0.0041');
    expect(formatValueWithError(123.456, 4.2), '123.5 ± 4.2');
    expect(formatValueWithError(1234.0, 120.0), '1234 ± 120');
    expect(formatValueWithError(0.123456, null), '0.1235');
  });

  test('független minták: a bizonytalanság s/√n', () {
    final v = [1.0, 3.0, 1.0, 3.0, 2.0, 1.0, 3.0, 2.0, 1.0, 3.0, 2.0, 2.0];
    final a = averageReadings(v)!;
    expect(a.rho, lessThanOrEqualTo(0));
    expect(a.effectiveN, a.n);
    expect(a.standardUncertainty, closeTo(a.stats.stdDev / math.sqrt(a.n), 1e-12));
  });

  test('simított (korrelált) leolvasások: nagyobb bizonytalanság', () {
    // Lassan változó jel: a szomszédos értékek erősen hasonlóak.
    final v = [for (var i = 0; i < 60; i++) 10 + math.sin(i / 6)];
    final a = averageReadings(v)!;
    expect(a.rho, greaterThan(0.8));
    expect(a.effectiveN, lessThan(a.n / 5));
    expect(a.standardUncertainty!, greaterThan(a.stats.stdDev / math.sqrt(a.n)));
  });

  test('azonos leolvasásokból nincs bizonytalanság', () {
    expect(averageReadings(List.filled(20, 0.4))!.standardUncertainty, isNull);
    expect(averageReadings([1, 2, 3])!.standardUncertainty, isNull); // kevés minta
  });

  test('relatív kiterjesztett bizonytalanság', () {
    final a = averageReadings([9.0, 11.0, 9.0, 11.0, 9.0, 11.0])!;
    expect(a.relativeExpanded(k: 2), closeTo(2 * a.standardUncertainty! / 10, 1e-12));
  });
}
