import 'package:flutter/services.dart';

import '../../models/ocr_profile.dart';
import 'gray_image.dart';
import 'ocr_parser.dart';
import 'seven_segment.dart';

/// Egy felismerő algoritmus. Új módszer hozzáadásához ezt kell megvalósítani
/// és az [ocrEnginesFor] listájába felvenni; a mérés többi része nem változik.
abstract interface class OcrEngine {
  /// Az eredményekkel együtt eltárolt azonosító.
  String get id;

  Future<OcrTextResult> recognize(GrayImage image);
}

/// Egy felismert sor, a képhez viszonyított (0..1) helyzettel.
class OcrLine {
  const OcrLine(this.text, this.confidence, this.left, this.top, this.height);

  final String text;
  final double? confidence;
  final double left;
  final double top;
  final double height;

  double get middle => top + height / 2;
}

/// A sorok olvasási sorrendben, egy szövegként. Az egy magasságban lévő
/// darabok (nagy szám, mellette kis egység) egy sorba kerülnek.
OcrTextResult joinOcrLines(String method, List<OcrLine> lines) {
  final left = [...lines]..sort((a, b) => a.top.compareTo(b.top));
  final ordered = <OcrLine>[];
  while (left.isNotEmpty) {
    final first = left.first;
    final row = [
      for (final l in left)
        if (identical(l, first) ||
            (l.middle >= first.top && l.middle <= first.top + first.height) ||
            (first.middle >= l.top && first.middle <= l.top + l.height))
          l,
    ]..sort((a, b) => a.left.compareTo(b.left));
    ordered.addAll(row);
    left.removeWhere((l) => row.any((r) => identical(r, l)));
  }
  double? confidence = 1;
  for (final l in ordered) {
    final c = l.confidence;
    if (c == null || confidence == null) {
      confidence = null;
    } else if (c < confidence) {
      confidence = c;
    }
  }
  return OcrTextResult(
    method,
    ordered.map((l) => l.text.trim()).join(' '),
    ordered.isEmpty ? null : confidence,
  );
}

/// Az eszközön futó általános szövegfelismerő: Androidon a beépített modellű
/// ML Kit, iOS-en az Apple Vision. Mindkettő internet nélkül működik, és
/// ugyanazt a szürke képet kapja, ugyanazzal a válaszformával.
class PlatformTextEngine implements OcrEngine {
  const PlatformTextEngine();

  static const _channel = MethodChannel('radrecon/ocr');

  @override
  String get id => 'text';

  @override
  Future<OcrTextResult> recognize(GrayImage image) async {
    // Kis kivágást nagyít, mert a betűknek legalább 24 képpont kell.
    final prepared = image
        .enlarged(image.height < 48
            ? 3
            : image.height < 96
                ? 2
                : 1)
        .padded(24);
    final raw = await _channel.invokeListMethod<Object?>('recognize', {
      'bytes': prepared.pixels,
      'width': prepared.width,
      'height': prepared.height,
    });
    final lines = <OcrLine>[];
    for (final e in raw ?? const <Object?>[]) {
      if (e is! Map) continue;
      final text = e['text'];
      if (text is! String || text.trim().isEmpty) continue;
      double number(String key) => (e[key] as num?)?.toDouble() ?? 0;
      lines.add(OcrLine(
        text,
        (e['confidence'] as num?)?.toDouble(),
        number('left'),
        number('top'),
        number('height'),
      ));
    }
    return joinOcrLines(id, lines);
  }
}

/// A saját hétszegmenses felismerő.
class SevenSegmentEngine implements OcrEngine {
  const SevenSegmentEngine({this.bright});

  /// Világító jelek (LED); null: a képből dönti el.
  final bool? bright;

  @override
  String get id => kSevenSegmentMethod;

  @override
  Future<OcrTextResult> recognize(GrayImage image) async {
    final r = recognizeSevenSegment(image, bright: bright);
    return OcrTextResult(id, r.text, r.text.isEmpty ? null : r.confidence);
  }
}

/// A profil módszeréhez tartozó felismerők a számterülethez.
///
/// A hétszegmenses csak akkor fut, ha az egység nincs a szám mellett: a
/// betűket számjegynek nézné.
List<OcrEngine> ocrEnginesFor(OcrProfile profile) {
  final seven = SevenSegmentEngine(
    bright: profile.displayType == OcrDisplayType.led ? true : null,
  );
  const text = PlatformTextEngine();
  return switch (profile.method) {
    OcrMethod.general => const [text],
    OcrMethod.sevenSegment => [seven],
    OcrMethod.auto => [
        text,
        if (profile.unitMode != OcrUnitMode.together) seven,
      ],
  };
}
