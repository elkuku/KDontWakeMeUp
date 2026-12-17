import 'dart:math';

import 'package:flutter/material.dart';

import 'zone_time.dart';

const _nightColor = Color(0xFF2C4BA0);
const _dayColor = Color(0xFFFFCC33);
const _handColor = Color(0xFF1A1A1A);

/// Distance from the dial's center to the end of a hand, relative to the dial
/// radius. The faces are centered there.
const double handLength = 0.5;

/// Paints the 24-hour dial with its night and day areas, and one hand for each
/// entry in [hours].
class ClockPainter extends CustomPainter {
  const ClockPainter({required this.hours});

  final List<double> hours;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.shortestSide / 2;
    if (radius <= 0) return;
    final center = size.center(Offset.zero);

    _paintArea(
      canvas,
      center,
      radius,
      nightStartHour,
      nightEndHour,
      _nightColor,
      Icons.nightlight_round,
      Colors.white,
    );
    _paintArea(
      canvas,
      center,
      radius,
      nightEndHour,
      nightStartHour,
      _dayColor,
      Icons.wb_sunny,
      Colors.black,
    );

    for (var hour = 0; hour < 24; hour++) {
      _paintHourMark(canvas, center, radius, hour);
    }

    for (final hour in hours) {
      final end =
          center + Offset.fromDirection(hourToAngle(hour), radius * handLength);
      _paintHand(canvas, center, end, Colors.white, radius * 0.08);
      _paintHand(canvas, center, end, _handColor, radius * 0.05);
    }
    canvas.drawCircle(center, radius * 0.07, Paint()..color = Colors.white);
    canvas.drawCircle(center, radius * 0.05, Paint()..color = _handColor);
  }

  void _paintArea(
    Canvas canvas,
    Offset center,
    double radius,
    int from,
    int to,
    Color color,
    IconData icon,
    Color iconColor,
  ) {
    final length = (to - from) % 24;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      hourToAngle(from.toDouble()),
      length / 24 * 2 * pi,
      true,
      Paint()..color = color,
    );
    _paintText(
      canvas,
      center +
          Offset.fromDirection(hourToAngle(from + length / 2), radius * 0.24),
      String.fromCharCode(icon.codePoint),
      TextStyle(
        fontFamily: icon.fontFamily,
        fontSize: radius * 0.18,
        color: iconColor.withValues(alpha: 0.8),
      ),
    );
  }

  void _paintHourMark(Canvas canvas, Offset center, double radius, int hour) {
    final angle = hourToAngle(hour.toDouble());
    final isNight = hour >= nightStartHour || hour < nightEndHour;
    final color = isNight ? Colors.white : Colors.black;
    // An outline in the area's own color keeps 20 and 8 readable, as they sit
    // right on the border between night and day.
    final outline = Paint()
      ..color = isNight ? _nightColor : _dayColor
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = radius * 0.04;
    final tickStart = center + Offset.fromDirection(angle, radius * 0.92);
    final tickEnd = center + Offset.fromDirection(angle, radius * 0.98);
    canvas.drawLine(tickStart, tickEnd, outline);
    canvas.drawLine(
      tickStart,
      tickEnd,
      Paint()
        ..color = color
        ..strokeWidth = radius * 0.015,
    );
    final position = center + Offset.fromDirection(angle, radius * 0.81);
    final text = hour == 0 ? '24' : '$hour';
    final style = TextStyle(
      fontSize: radius * (hour.isEven ? 0.115 : 0.08),
      fontWeight: FontWeight.w800,
    );
    _paintText(canvas, position, text, style.copyWith(foreground: outline));
    _paintText(canvas, position, text, style.copyWith(color: color));
  }

  void _paintHand(
    Canvas canvas,
    Offset from,
    Offset to,
    Color color,
    double width,
  ) {
    canvas.drawLine(
      from,
      to,
      Paint()
        ..color = color
        ..strokeWidth = width
        ..strokeCap = StrokeCap.round,
    );
  }

  void _paintText(Canvas canvas, Offset center, String text, TextStyle style) {
    final painter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(canvas, center - painter.size.center(Offset.zero));
    painter.dispose();
  }

  @override
  bool shouldRepaint(ClockPainter oldDelegate) => oldDelegate.hours != hours;
}
