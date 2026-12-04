import 'dart:async';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
// Import halaman tujuan
import 'package:gunadarma_hackathon/halaman_login.dart';
import 'package:gunadarma_hackathon/screens/home_screen.dart';
import 'package:gunadarma_hackathon/screens/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

// Gunakan SingleTickerProviderStateMixin untuk animasi
class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Inisialisasi AnimationController
    _controller = AnimationController(
      duration: const Duration(seconds: 2), // Durasi animasi
      vsync: this,
    );

    // Inisialisasi Animasi (menggabungkan efek fade dan scale)
    _animation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    );

    // Memulai animasi
    _controller.forward();

    // Timer untuk pindah ke halaman utama
    Timer(const Duration(seconds: 4), () async {
      // Total durasi splash screen
      await _checkLoginStatus();
    });
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('is_logged_in') ?? false;
    final onboardingCompleted = prefs.getBool('onboarding_completed') ?? false;

    if (!onboardingCompleted) {
      // First time user, show onboarding
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (BuildContext context) => const OnboardingScreen(),
        ),
      );
    } else if (isLoggedIn) {
      // User is logged in, go to home screen
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (BuildContext context) => const HomeScreen(),
        ),
      );
    } else {
      // User is not logged in, go to login screen
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (BuildContext context) => const LoginPage(),
        ),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose(); // Jangan lupa dispose controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Background warna hijau bisa disesuaikan agar lebih cocok dengan logo
      backgroundColor: const Color(
          0xFF000000), // Diganti menjadi hitam agar cocok dengan background logo
      body: Center(
        // Gunakan FadeTransition dan ScaleTransition untuk efek animasi
        child: FadeTransition(
          opacity: _animation,
          child: ScaleTransition(
            scale: _animation,
            // GANTI BAGIAN INI: Gunakan Image.asset untuk menampilkan logo dari file
            child: Image.asset(
              'assets/images/TrahCashlogo.png', // Pastikan path ini sesuai
              width: 300, // Anda bisa menyesuaikan ukuran logo di sini
            ),
          ),
        ),
      ),
    );
  }
}
