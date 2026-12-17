import 'package:flutter/material.dart';

import 'clock_painter.dart';
import 'zone_time.dart';

/// The 24-hour clock: one equal hand per [ClockZone], told apart by the face at
/// its end.
class DayNightClock extends StatelessWidget {
  const DayNightClock({super.key, required this.now});

  final DateTime now;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final radius = constraints.maxWidth / 2;
          return CustomPaint(
            painter: ClockPainter(
              hours: [for (final zone in ClockZone.values) zone.hourAt(now)],
            ),
            child: Stack(
              children: [
                for (final zone in ClockZone.values) _buildFace(zone, radius),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFace(ClockZone zone, double radius) {
    final center =
        Offset(radius, radius) +
        Offset.fromDirection(
          hourToAngle(zone.hourAt(now)),
          radius * handLength,
        );
    return Positioned.fromRect(
      key: ValueKey(zone),
      rect: Rect.fromCircle(center: center, radius: radius * 0.17),
      child: Container(
        padding: EdgeInsets.all(radius * 0.012),
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: ClipOval(child: Image.asset(zone.faceAsset, fit: BoxFit.cover)),
      ),
    );
  }
}
