import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp(const AppRoot());
}

class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dark Premium',
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF9B5CFF),
          secondary: Color(0xFF00F5D4),
        ),
        scaffoldBackgroundColor: Color(0xFF0F0F12),
        cardColor: Color(0xFF16161A),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
