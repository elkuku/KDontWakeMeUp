import 'package:flutter/material.dart';

import 'zone_time.dart';

/// Says in big letters whether the person at GMT-5 is asleep or can be called.
class CallMessage extends StatelessWidget {
  const CallMessage({super.key, required this.now});

  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final (icons, text) = ClockZone.gmtMinus5.isAsleepAt(now)
        ? ('😴 🛌', 'Estoy durmiendo')
        : ('😀 📞', 'Llámame!');
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(icons, style: const TextStyle(fontSize: 72)),
          Text(
            text,
            style: const TextStyle(
              fontSize: 52,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
