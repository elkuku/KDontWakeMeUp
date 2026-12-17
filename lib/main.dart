import 'package:flutter/material.dart';

import 'day_night_clock.dart';

void main() => runApp(const KDontWakeMeUpApp());

class KDontWakeMeUpApp extends StatelessWidget {
  const KDontWakeMeUpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KDontWakeMeUp',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const Scaffold(
        backgroundColor: Color(0xFF10131C),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: DayNightClock()),
          ),
        ),
      ),
    );
  }
}
