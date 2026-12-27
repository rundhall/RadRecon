import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:rad_recon/services/display/display_key.dart';
import 'package:rad_recon/services/display/led_frame.dart';
import 'package:rad_recon/services/display/led_sign.dart';
import 'package:rad_recon/services/display/phone_display_link.dart';
import 'package:rad_recon/services/display/udp_auth.dart';

void main() {
  group('ledValueText', () {
    test('legfeljebb 4 karakter, 3 értékes jegy', () {
      expect(ledValueText(0), '0');
      expect(ledValueText(0.123), '.123');
      expect(ledValueText(0.0456), '.046');
      expect(ledValueText(0.9999), '1.00');
      expect(ledValueText(1.234), '1.23');
      expect(ledValueText(12.34), '12.3');
      expect(ledValueText(123.4), '123');
      expect(ledValueText(1234), '1234');
      expect(ledValueText(12345), '12k');
      expect(ledValueText(2.5e6), '2.5M');
      for (final v in [0.001, 0.5, 3.3, 47.0, 999.0, 9999.0, 54321.0, 7.7e6]) {
        expect(ledValueText(v).length, lessThanOrEqualTo(4), reason: '$v');
      }
    });

    test('kifér a 16 oszlopba', () {
      for (final v in [0.123, 1.23, 12.3, 1234.0, 123456.0]) {
        final px = ledTinyPixels(ledValueText(v));
        expect(px.every((p) => p.$1 >= 0 && p.$1 < 16), isTrue, reason: '$v');
      }
    });
  });

  test('görgető szöveg: nincs vessző, kis a és µ', () {
    final t = ledScrollText('0,123', 'µSv/a');
    expect(t, '0.123 uSv/A');
    expect(t.contains(','), isFalse);
  });

  test('oszlopok szintek szerint', () {
    final bars = ledBars([1, 2, 3, 4], warning: 2.5, alarm: 3.5);
    expect(bars.length, 4);
    expect(bars[0], '2'); // 1/4*8
    expect(bars[1], '4');
    expect(bars[2], String.fromCharCode(0x41 + 6)); // sárga, 6 magas
    expect(bars[3], String.fromCharCode(0x4A + 8)); // piros, teljes
    expect(ledBars(List.filled(20, 1.0)).length, 16);
  });

  test('a parancs oda-vissza', () {
    final cmd = ledMeasurementCommand(
      layout: LedLayout.valueBars,
      level: LedLevel.warning,
      blink: true,
      colorCode: 4,
      text: '1.23',
      bars: ledBars([1, 2, 3], warning: 2.5, alarm: 10),
    );
    expect(cmd.startsWith('30,0,1,1,4,1.23,'), isTrue);
    expect(cmd.endsWith(',a'), isTrue);
    expect(cmd.substring(0, cmd.length - 2).contains('a'), isFalse);
    final f = LedMeasurementFrame.tryParse(cmd)!;
    expect(f.layout, LedLayout.valueBars);
    expect(f.level, LedLevel.warning);
    expect(f.text, '1.23');
    expect(f.bars.length, 3);
    expect(f.bars.last.level, LedLevel.warning);
    expect(LedMeasurementFrame.tryParse('19,0,0,1,1,0,4,a'), isNull);
  });

  test('érték és mértékegység', () {
    expect(ledUnitText('µSv/h'), 'uSv/h');
    expect(ledUnitText('Bq/cm²'), 'Bq/cm');
    final cmd = ledMeasurementCommand(
      layout: LedLayout.valueUnit,
      level: LedLevel.normal,
      blink: false,
      colorCode: 4,
      text: '12.3',
      unit: 'nSv/h',
    );
    expect(cmd, '30,3,0,0,4,12.3,nSv/h,a');
    final f = LedMeasurementFrame.tryParse(cmd)!;
    expect(f.layout, LedLayout.valueUnit);
    expect(f.unit, 'nSv/h');
    expect(f.bars, isEmpty);
    for (final u in ['nSv/h', 'µSv/h', 'mSv/h', 'µGy/h', 'Bq/kg', 'Bq/cm²', 'cps']) {
      final px = ledUnitPixels(u);
      expect(px.every((p) => p.$1 >= 0 && p.$1 < 16 && p.$2 >= 0 && p.$2 < 5), isTrue, reason: u);
    }
  });

  test('PBKDF2-HMAC-SHA256 (RFC 7914 tesztvektor)', () {
    expect(
      bytesToHex(pbkdf2Sha256('password'.codeUnits, 'salt'.codeUnits, 1)),
      '120fb6cffcf8b32c43e7225256c4f837a86548c92ccc35480805987cb70be17b',
    );
    expect(
      bytesToHex(pbkdf2Sha256('password'.codeUnits, 'salt'.codeUnits, 4096)),
      'c5e478d59288c841aa530db6845c4c8d962893a001ce4e11a4963873aa98134a',
    );
  });

  test('telefonos kijelző: jelszóval csak az aláírt parancs megy át', () {
    final key = List<int>.generate(32, (i) => i);
    final applied = <String>[];
    final link = PhoneDisplayLink(
      apply: (c) {
        applied.add(c);
        return true;
      },
      key: () => key,
      ownAddresses: () async => const [],
    );
    const cmd = '30,1,0,0,4,1.23,a';
    expect(link.handlePacket('192.168.1.2', cmd), isFalse);
    final wrong = signUdpCommand(List<int>.filled(32, 7), cmd, 1000);
    expect(link.handlePacket('192.168.1.2', wrong), isFalse);
    final good = signUdpCommand(key, cmd, 1001);
    expect(link.handlePacket('192.168.1.2', good), isTrue);
    expect(applied, [cmd]);
    // Ugyanaz a számláló még egyszer: régi csomag.
    expect(link.handlePacket('192.168.1.2', good), isFalse);
    link.dispose();
  });

  group('tábla (31-es parancs)', () {
    test('a kis a helyett 0x7F megy, a vessző maradhat', () {
      final cmd = ledSignCommand(
        icon: LedSignIcon.radiation,
        mode: LedSignMode.alternate,
        colorCode: 3,
        blink: true,
        text: 'Lezárt terület, belépni tilos',
      );
      expect(cmd.startsWith('31,1,2,3,1,1,65,'), isTrue);
      expect(cmd.substring(0, cmd.length - 2).contains('a'), isFalse);
      final f = LedSignFrame.tryParse(cmd)!;
      expect(f.icon, LedSignIcon.radiation);
      expect(f.mode, LedSignMode.alternate);
      expect(f.blink, isTrue);
      expect(f.text, 'Lezárt terület, belépni tilos');
      expect(f.size, 1);
      expect(f.pixelMs, 65);
      expect(LedSignFrame.tryParse('31,0,1,1,0,3,40,X,a')!.size, 3);
      expect(LedSignFrame.tryParse('31,0,1,1,0,4,40,X,a'), isNull);
    });

    test('a szöveg a bájtkorlátig, sorvége nélkül', () {
      final t = ledSignText('árvíztűrő\n' * 30);
      expect(t.contains('\n'), isFalse);
      expect(t.runes.isNotEmpty, isTrue);
      expect(const Utf8Encoder().convert(t).length, lessThanOrEqualTo(ledSignMaxBytes));
    });

    test('ikon nélkül szöveg, szöveg nélkül ikon', () {
      expect(LedSignFrame.tryParse('31,0,2,1,0,2,40,Hello,a')!.effectiveMode, LedSignMode.text);
      expect(LedSignFrame.tryParse('31,5,2,1,0,1,60,,a')!.effectiveMode, LedSignMode.icon);
      expect(ledSignIcons.length, LedSignIcon.values.length - 1);
      for (final icon in ledSignIcons) {
        expect(icon.length, 16);
        expect(icon.every((r) => r.length == 16), isTrue);
      }
    });
  });
}
