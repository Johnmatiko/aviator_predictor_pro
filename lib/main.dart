import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:async';
import 'first_screen.dart';
import 'second_screen.dart';
import 'third_screen.dart';

void main() {
  runApp(const AviatorPredictorApp());
}

class AviatorPredictorApp extends StatelessWidget {
  const AviatorPredictorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aviator Predictor Pro',
      theme: ThemeData(primarySwatch: Colors.red),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/firstScreen': (context) => const FirstScreen(),
        '/secondScreen': (context) => const SecondScreen(),
        '/thirdScreen': (context) => const ThirdScreen(),
      },
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3), () {
      _navigateToFirstScreen();
    });
  }

  Future<void> _navigateToFirstScreen() async {
    final prefs = await SharedPreferences.getInstance();
    final int? lastRegistered = prefs.getInt('last_registered_time');
    final int? registrationCount = prefs.getInt('registration_count');

    final currentTime = DateTime.now().millisecondsSinceEpoch;
    final timeDifference = lastRegistered != null
        ? (currentTime - lastRegistered) / (1000 * 60 * 60 * 48)
        : double.infinity;

    if (registrationCount != null && registrationCount >= 2 && timeDifference < 1) {
      // If limit exceeded within 48 hours
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const BlockedScreen(),
        ),
      );
    } else {
      Navigator.pushReplacementNamed(context, '/firstScreen');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Welcome to Aviator Predictor Pro'),
          ],
        ),
      ),
    );
  }
}

class BlockedScreen extends StatelessWidget {
  const BlockedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.block, color: Colors.red, size: 100),
            const SizedBox(height: 20),
            const Text(
              'Registration Blocked',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'You have reached the registration limit. Please try again after 48 hours.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/firstScreen');
              },
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}
