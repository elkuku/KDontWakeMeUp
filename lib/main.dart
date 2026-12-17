import 'package:flutter/material.dart';

import 'clock_screen.dart';

void main() => runApp(const KDontWakeMeUpApp());

class KDontWakeMeUpApp extends StatelessWidget {
  const KDontWakeMeUpApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Llámame',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const ClockScreen(),
    );
  }
}
