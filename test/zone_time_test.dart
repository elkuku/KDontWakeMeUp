import 'package:flutter_test/flutter_test.dart';
import 'package:kdontwakemeup/zone_time.dart';

void main() {
  const plus1 = ClockZone.gmtPlus1;
  const minus5 = ClockZone.gmtMinus5;

  test('winter: 12:30 UTC is 13:30 and 07:30', () {
    final t = DateTime.utc(2026, 12, 17, 12, 30);
    expect(plus1.hourAt(t), 13.5);
    expect(minus5.hourAt(t), 7.5);
  });

  test('summer: 12:30 UTC is 14:30 and still 07:30', () {
    final t = DateTime.utc(2026, 7, 1, 12, 30);
    expect(plus1.hourAt(t), 14.5);
    expect(minus5.hourAt(t), 7.5);
  });

  test('hours wrap around midnight', () {
    expect(plus1.hourAt(DateTime.utc(2026, 12, 31, 23, 15)), 0.25);
    expect(minus5.hourAt(DateTime.utc(2026, 12, 17, 3)), 22);
  });

  // Last Sundays; 2024 has 31 March itself, the modulo edge case.
  for (final (year, march, october) in [
    (2024, 31, 27),
    (2026, 29, 25),
    (2027, 28, 31),
  ]) {
    test('summer time changes at 01:00 UTC in $year', () {
      const second = Duration(seconds: 1);
      final start = DateTime.utc(year, 3, march, 1);
      final end = DateTime.utc(year, 10, october, 1);
      expect(isEuropeanSummerTime(start.subtract(second)), isFalse);
      expect(isEuropeanSummerTime(start), isTrue);
      expect(isEuropeanSummerTime(end.subtract(second)), isTrue);
      expect(isEuropeanSummerTime(end), isFalse);
    });
  }
}
