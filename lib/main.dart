import 'package:flutter/material.dart';
import 'halaman_register.dart';
import 'halaman_login.dart';
// Sesuaikan dengan nama folder proyek Anda
import 'splash_screen.dart';
import 'screens/enhanced_community_screen.dart';
import 'screens/onboarding_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const UpcycleApp());
}

// Di atas class UpcycleApp atau di file terpisah
class UpcycleApp extends StatelessWidget {
  const UpcycleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trash Cash',
      theme: ThemeData(
        primarySwatch: Colors.green,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        cardColor: Colors.white,
        textTheme: const TextTheme(
          titleLarge: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A4D2E)),
          titleMedium: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1A4D2E)),
          bodyMedium: TextStyle(fontSize: 16, color: Color(0xFF374151)),
          bodySmall: TextStyle(fontSize: 14, color: Color(0xFF6B7280)),
        ),
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.green,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF111827),
        cardColor: const Color(0xFF1F2937),
        textTheme: const TextTheme(
          titleLarge: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFF34D399)),
          titleMedium: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF34D399)),
          bodyMedium: TextStyle(fontSize: 16, color: Color(0xFFD1D5DB)),
          bodySmall: TextStyle(fontSize: 14, color: Color(0xFF9CA3AF)),
        ),
      ),
      themeMode: ThemeMode.light, // Change to light theme for white backgrounds
      home: const SplashScreen(),
      routes: {
        RegisterPage.routeName: (context) => const RegisterPage(),
        '/login': (context) => const LoginPage(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/community': (context) => const CommunityScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

