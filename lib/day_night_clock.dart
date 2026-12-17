import 'dart:async';

import 'package:flutter/material.dart';

import 'clock_painter.dart';
import 'zone_time.dart';

/// The 24-hour clock: one equal hand per [ClockZone], told apart by the face at
/// its end.
class DayNightClock extends StatefulWidget {
  const DayNightClock({super.key, this.now = DateTime.now});

  /// Where the current time comes from; replaced in tests.
  final DateTime Function() now;

  @override
  State<DayNightClock> createState() => _DayNightClockState();
}

class _DayNightClockState extends State<DayNightClock> {
  late DateTime _now = widget.now();
  late final Timer _timer;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 15), (_) => _update());
    _lifecycle = AppLifecycleListener(onResume: _update);
  }

  @override
  void dispose() {
    _timer.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  void _update() => setState(() => _now = widget.now());

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final radius = constraints.maxWidth / 2;
          return CustomPaint(
            painter: ClockPainter(
              hours: [for (final zone in ClockZone.values) zone.hourAt(_now)],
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
          hourToAngle(zone.hourAt(_now)),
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
