import 'package:flutter/material.dart';
import 'package:news_appgetx/page/splash_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // warna tema aplikasi
  static const Color navy = Color(0xFFF48FB1);
  static const Color beige = Color(0xFFFCE4EC);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "news app jayla",
      home: SplashScreenPages(),
    );
  }
}
