import 'dart:async';

import 'package:flutter/material.dart';

import 'call_message.dart';
import 'day_night_clock.dart';

/// The app's only screen: the clock with the message below it, or beside it in
/// landscape. Keeps both up to date.
class ClockScreen extends StatefulWidget {
  const ClockScreen({super.key, this.now = DateTime.now});

  /// Where the current time comes from; replaced in tests.
  final DateTime Function() now;

  @override
  State<ClockScreen> createState() => _ClockScreenState();
}

class _ClockScreenState extends State<ClockScreen> {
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
    final isLandscape =
        MediaQuery.orientationOf(context) == Orientation.landscape;
    return Scaffold(
      backgroundColor: const Color(0xFF10131C),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Flex(
            direction: isLandscape ? Axis.horizontal : Axis.vertical,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(flex: 3, child: DayNightClock(now: _now)),
              const SizedBox.square(dimension: 32),
              Flexible(flex: 2, child: CallMessage(now: _now)),
            ],
          ),
        ),
      ),
    );
  }
}
