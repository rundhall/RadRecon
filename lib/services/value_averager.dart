import 'dart:math' as math;

/// Ismételt leolvasások statisztikája.
class ValueStats {
  final int n;
  final double mean;

  /// Tapasztalati (minta) szórás, n-1 nevezővel; 0, ha n < 2.
  final double stdDev;

  const ValueStats(this.n, this.mean, this.stdDev);

  /// Az átlag standard hibája (1σ): szórás / √n. Null, ha n < 2.
  double? get standardError => n < 2 ? null : stdDev / math.sqrt(n);
}

ValueStats? valueStats(List<double> values) {
  if (values.isEmpty) return null;
  final n = values.length;
  final mean = values.reduce((a, b) => a + b) / n;
  if (n < 2) return ValueStats(n, mean, 0);
  var sq = 0.0;
  for (final v in values) {
    sq += (v - mean) * (v - mean);
  }
  return ValueStats(n, mean, math.sqrt(sq / (n - 1)));
}

/// Az egymás utáni leolvasások 1-es késleltetésű autokorrelációja (−1..1).
/// A dózisteljesítmény-mérők a kijelzett értéket egy időállandóval
/// simítják, ezért a másodpercenkénti leolvasások nem függetlenek: a
/// szomszédos értékek hasonlóak, és ρ > 0.
double lag1Autocorrelation(List<double> v) {
  final n = v.length;
  if (n < 3) return 0;
  final mean = v.reduce((a, b) => a + b) / n;
  var num = 0.0;
  var den = 0.0;
  for (var i = 0; i < n; i++) {
    final d = v[i] - mean;
    den += d * d;
    if (i > 0) num += d * (v[i - 1] - mean);
  }
  if (den <= 0) return 0;
  return (num / den).clamp(-1.0, 1.0);
}

/// Átlagolt leolvasások a bizonytalansággal.
class AveragedReading {
  final ValueStats stats;

  /// Az 1-es késleltetésű autokorreláció (lásd [lag1Autocorrelation]).
  final double rho;

  /// A független mintákkal egyenértékű mintaszám: n·(1−ρ)/(1+ρ), ha ρ > 0.
  final double effectiveN;

  /// Az átlag standard bizonytalansága (1σ, A típusú értékelés, GUM 4.2):
  /// s/√n_eff. Null, ha nem becsülhető (kevés minta, vagy minden leolvasás
  /// azonos, ami a műszer felbontása vagy frissítése miatt van, nem azért,
  /// mert pontos).
  final double? standardUncertainty;

  const AveragedReading(this.stats, this.rho, this.effectiveN, this.standardUncertainty);

  int get n => stats.n;
  double get mean => stats.mean;

  /// A kiterjesztett relatív bizonytalanság (k szorzóval), törtként.
  double? relativeExpanded({double k = 2}) {
    final u = standardUncertainty;
    if (u == null || stats.mean == 0) return null;
    return k * u / stats.mean.abs();
  }
}

/// Legalább ennyi leolvasás kell a bizonytalansághoz.
const averagingMinSamples = 5;

/// Az átlag és a bizonytalansága. A korreláció becslése 10 minta alatt
/// megbízhatatlan, ott a ρ = 0 (független minták) feltevéssel számol.
AveragedReading? averageReadings(List<double> values) {
  final stats = valueStats(values);
  if (stats == null) return null;
  final n = stats.n;
  var rho = n >= 10 ? lag1Autocorrelation(values) : 0.0;
  if (rho > 0.95) rho = 0.95;
  final nEff = rho > 0 ? math.max(1.0, n * (1 - rho) / (1 + rho)) : n.toDouble();
  // Lebegőpontos kerekítés: azonos értékeknél a szórás ~1e-17, nem 0.
  final flat = !(stats.stdDev > 1e-12 * math.max(1.0, stats.mean.abs()));
  final u = n < averagingMinSamples || flat
      ? null
      : stats.stdDev / math.sqrt(nEff);
  return AveragedReading(stats, rho, nEff, u);
}

/// "érték ± hiba" szöveg: a hibát 2 értékes jegyre kerekíti, az értéket
/// ugyanannyi tizedesre. Hiba nélkül csak az értéket adja (4 értékes jegy).
String formatValueWithError(double value, double? error) {
  if (error == null || !(error > 0) || error.isNaN || error.isInfinite) {
    return double.parse(value.toStringAsPrecision(4)).toString();
  }
  final exp = (math.log(error) / math.ln10).floor();
  final int decimals = (1 - exp).clamp(0, 12).toInt();
  return '${value.toStringAsFixed(decimals)} ± ${error.toStringAsFixed(decimals)}';
}
