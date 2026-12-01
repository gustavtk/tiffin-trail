import 'package:flutter/material.dart';

import 'screens/splash_screen.dart';
import 'theme.dart';

void main() {
  runApp(const TiffinTrailApp());
}

class TiffinTrailApp extends StatelessWidget {
  const TiffinTrailApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TiffinTrail',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      // On wide screens (web, tablet) keep the app at a phone-like width.
      builder: (context, child) {
        return ColoredBox(
          color: const Color(0xFFE9E1D3),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: ClipRect(child: child),
            ),
          ),
        );
      },
      home: const SplashScreen(),
    );
  }
}
