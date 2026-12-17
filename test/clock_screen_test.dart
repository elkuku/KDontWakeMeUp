import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kdontwakemeup/clock_screen.dart';
import 'package:kdontwakemeup/day_night_clock.dart';
import 'package:kdontwakemeup/zone_time.dart';

void main() {
  testWidgets('faces sit at their hours and move with time', (tester) async {
    // 18:00 at GMT+1 (left) and 12:00 at GMT-5 (bottom).
    var now = DateTime.utc(2026, 12, 17, 17);
    await tester.pumpWidget(MaterialApp(home: ClockScreen(now: () => now)));
    final center = tester.getCenter(find.byType(DayNightClock));
    Offset face(ClockZone zone) =>
        tester.getCenter(find.byKey(ValueKey(zone))) - center;

    expect(face(ClockZone.gmtPlus1).dx, lessThan(-50));
    expect(face(ClockZone.gmtPlus1).dy, moreOrLessEquals(0, epsilon: 0.01));
    expect(face(ClockZone.gmtMinus5).dx, moreOrLessEquals(0, epsilon: 0.01));
    expect(face(ClockZone.gmtMinus5).dy, greaterThan(50));

    // Six hours later: 24:00 (top) and 18:00 (left).
    now = now.add(const Duration(hours: 6));
    await tester.pump(const Duration(seconds: 15));
    expect(face(ClockZone.gmtPlus1).dy, lessThan(-50));
    expect(face(ClockZone.gmtMinus5).dx, lessThan(-50));
  });

  testWidgets('message follows GMT-5 and changes on the minute', (
    tester,
  ) async {
    late DateTime now;
    // GMT-5 is five hours behind UTC.
    for (final (hour, minute, text) in [
      (19, 59, 'Llámame!'),
      (20, 0, 'Estoy durmiendo'),
      (8, 0, 'Estoy durmiendo'),
      (8, 1, 'Llámame!'),
    ]) {
      now = DateTime.utc(2026, 12, 17, hour + 5, minute);
      await tester.pumpWidget(
        MaterialApp(
          home: ClockScreen(key: UniqueKey(), now: () => now),
        ),
      );
      expect(find.text(text), findsOneWidget, reason: '$hour:$minute');
    }

    // Updates by itself while the app is open.
    now = DateTime.utc(2026, 12, 18, 1);
    await tester.pump(const Duration(seconds: 15));
    expect(find.text('Estoy durmiendo'), findsOneWidget);
    expect(find.text('Llámame!'), findsNothing);
  });
}
