import 'screens/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const NostalgiaApp());
}

class NostalgiaApp extends StatelessWidget {
  const NostalgiaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nostalgia',
      theme: ThemeData(
        brightness: Brightness.dark,
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontFamily: 'DMSerif'),
          headlineMedium: TextStyle(fontFamily: 'DMSerif'),
          headlineSmall: TextStyle(fontFamily: 'DMSerif'),
        ),
      ),
      home: const SplashScreen(),

    );
  }
}
