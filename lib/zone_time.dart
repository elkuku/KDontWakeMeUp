import 'dart:math';

/// Night runs from [nightStartHour] to [nightEndHour], crossing midnight.
const int nightStartHour = 20;
const int nightEndHour = 8;

/// The two time zones shown on the clock.
enum ClockZone {
  /// Central European Time: UTC+1, or UTC+2 during summer time.
  gmtPlus1('assets/faces/gmt_plus_1.png'),

  /// UTC-5 all year round, without summer time.
  gmtMinus5('assets/faces/gmt_minus_5.png');

  const ClockZone(this.faceAsset);

  /// The picture at the end of this zone's hand.
  final String faceAsset;

  Duration offsetAt(DateTime instant) => switch (this) {
    gmtPlus1 => Duration(hours: isEuropeanSummerTime(instant) ? 2 : 1),
    gmtMinus5 => const Duration(hours: -5),
  };

  /// Hours since local midnight at [instant], from 0 up to (not including) 24.
  double hourAt(DateTime instant) {
    final local = _localTime(instant);
    return local.hour + local.minute / 60 + local.second / 3600;
  }

  /// Whether it is night at [instant]: from 20:00 through 08:00, so the day
  /// starts at 08:01.
  bool isAsleepAt(DateTime instant) {
    final local = _localTime(instant);
    final minutes = local.hour * 60 + local.minute;
    return minutes >= nightStartHour * 60 || minutes <= nightEndHour * 60;
  }

  DateTime _localTime(DateTime instant) =>
      instant.toUtc().add(offsetAt(instant));
}

/// EU rule: summer time lasts from the last Sunday in March to the last Sunday
/// in October, changing at 01:00 UTC both times.
bool isEuropeanSummerTime(DateTime instant) {
  final utc = instant.toUtc();
  final start = _lastSundayAtOneUtc(utc.year, DateTime.march);
  final end = _lastSundayAtOneUtc(utc.year, DateTime.october);
  return !utc.isBefore(start) && utc.isBefore(end);
}

/// Only valid for months with 31 days.
DateTime _lastSundayAtOneUtc(int year, int month) {
  final lastDay = DateTime.utc(year, month, 31);
  return DateTime.utc(year, month, 31 - lastDay.weekday % 7, 1);
}

/// Dial angle in radians: 24 at the top, increasing clockwise.
double hourToAngle(double hour) => -pi / 2 + hour / 24 * 2 * pi;
