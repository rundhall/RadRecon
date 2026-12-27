import 'package:flutter_test/flutter_test.dart';
import 'package:rad_recon/display_sim/led_frame.dart';
import 'package:rad_recon/display_sim/led_sign.dart';
import 'package:rad_recon/display_sim/phone_display.dart';

/// A közös telefonos kijelző (display_sim) ugyanúgy viselkedik mindhárom
/// appban, mint a LED-kijelző firmware-e. Ez a fájl mindhárom appban azonos,
/// csak a csomagnév más.
void main() {
  test('mért érték (30): eltakarja az időt, a 18 véget vet neki', () {
    final p = PhoneDisplay();
    expect(p.apply('19,0,60000,0,1,0,4,7,a', 0), isTrue);
    expect(p.running, isTrue);
    final cmd = ledMeasurementCommand(
      layout: LedLayout.valueUnit,
      level: LedLevel.warning,
      blink: false,
      colorCode: 4,
      text: '12.3',
      unit: 'nSv/h',
    );
    expect(p.apply(cmd, 1000), isTrue);
    expect(p.overlay, PhoneDisplayOverlay.measurement);
    expect(p.measurement!.text, '12.3');
    expect(p.measurement!.unit, 'nSv/h');
    // Mint a firmware-ben: a mért érték megállítja az önálló órát.
    expect(p.running, isFalse);
    // Az időmérő-parancs nem takarja el, a beállítás igen.
    expect(p.apply('19,0,60000,0,1,0,4,8,a', 2000), isTrue);
    expect(p.overlay, PhoneDisplayOverlay.measurement);
    expect(p.apply('18,0,255,1,1,0,a', 3000), isTrue);
    expect(p.overlay, PhoneDisplayOverlay.none);
    expect(p.measurement, isNull);
  });

  test('tábla (31) szöveggel, vesszővel és kis a betűvel', () {
    final p = PhoneDisplay();
    final cmd = ledSignCommand(
      icon: LedSignIcon.radiation,
      mode: LedSignMode.alternate,
      colorCode: 5,
      blink: true,
      text: 'Vigyázat, sugárzás',
    );
    expect(p.apply(cmd, 0), isTrue);
    expect(p.overlay, PhoneDisplayOverlay.sign);
    expect(p.sign!.icon, LedSignIcon.radiation);
    expect(p.sign!.text, 'Vigyázat, sugárzás');
    expect(p.apply('16,3,a', 10), isTrue);
    expect(p.overlay, PhoneDisplayOverlay.none);
    expect(p.content, PhoneDisplayContent.timeOfDay);
  });

  test('lámpa (32), ki- és bekapcsolás, fényerő, forgatás, pontos idő', () {
    final p = PhoneDisplay();
    expect(p.apply('32,9,0,3,a', 0), isTrue);
    expect(p.overlay, PhoneDisplayOverlay.traffic);
    expect(p.trafficView(100), (code: 9, visible: true));
    expect(p.apply('13,40,a', 0), isTrue);
    expect(p.brightness, 40);
    expect(p.apply('17,1,a', 0), isTrue);
    expect(p.quarterTurns, 1);
    expect(p.apply('7,a', 0), isTrue);
    expect(p.on, isFalse);
    expect(p.apply('14,a', 0), isTrue);
    expect(p.on, isTrue);
    expect(p.apply('15,1767225600,a', 0), isTrue);
    expect(p.overlay, PhoneDisplayOverlay.none);
    expect(p.content, PhoneDisplayContent.timeOfDay);
  });

  test('ismeretlen vagy hibás parancs', () {
    final p = PhoneDisplay();
    expect(p.apply('99,1,a', 0), isFalse);
    expect(p.apply('30,9,0,0,1,x,a', 0), isFalse);
    expect(p.apply('32,a', 0), isFalse);
    // Érzékelők, akku, újraindítás: elfogadja, nincs vele dolga.
    expect(p.apply('11,a', 0), isTrue);
    expect(p.apply('28,3300,a', 0), isTrue);
  });
}
