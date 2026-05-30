import 'package:flutter/material.dart';
import 'package:news_appgetx/main.dart';
import 'package:news_appgetx/page/home_page.dart';

class SplashScreenPages extends StatefulWidget {
  const SplashScreenPages({super.key});

  @override
  State<SplashScreenPages> createState() => _SplashScreenPagesState();
}

class _SplashScreenPagesState extends State<SplashScreenPages> {
  static const Duration splashDuration = Duration(milliseconds: 3);

  Future<void> _Next() async {
    await Future<void>.delayed(splashDuration);
    if (!mounted)
      return; // buat lihat kita akan pergi ke mana, dan lanjut atau ngga?

    Navigator.of(context).pushReplacement(
      // pushReplacemant menghapus widget sebelumnya atau lembaran sebelumnya
      MaterialPageRoute<void>(builder: (context) => HomePageScreen()),
    );
  }

  // initState itu adalah sesuatu yang pertama kali dijalankan ketika aplikasi dijalankan
  // ketika page dibuka atau diakses. dan cuma dijalankan melewati saja

  @override
  void initState() {
    // buat menjalankan sekali saat pertama kali dibuka dan menjalankan program setalahnya
    super.initState();
    _Next();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainApp.beige,
      body: SafeArea(
        // safeAra itu dipakai kalau di page nya ga pake appBar, biar ui nya ngga ke ganggu sama status bar dan navigation bar kalau ada appBar yaudah aman
        child: Center(
          child: ClipRRect(
            // buat ngebuletin gambar, di dalmnya ada atribut borderRadius
            borderRadius: BorderRadius.circular(24),
            child: Image.asset(
              'assets/images/logo.jpg',
              width: 160,
              height: 160,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    color: MainApp.navy.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Icon(
                    Icons.newspaper_rounded,
                    size: 65,
                    color: MainApp.navy,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
