import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_view.dart';
import 'onboarding_view.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 3), () async {
      final prefs = await SharedPreferences.getInstance();

      final bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
      final String userName = prefs.getString('userName') ?? "User";

      if (!mounted) return;

      if (isLoggedIn) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomeView(userName: userName)),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const OnboardingView()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF31150D),
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              const Spacer(),

              Container(
                width: 170,
                height: 170,
                decoration: BoxDecoration(
                  color: const Color(0xFF230A04),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: 15,
                    ),
                  ],
                ),
                child: Center(
                  child: Container(
                    width: 110,
                    height: 110,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF8C6542),
                    ),
                    child: Center(
                      child: Transform.rotate(
                        angle: 15 * math.pi / 180,
                        child: Container(
                          width: 55,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Center(
                            child: Image.asset(
                              "lib/images/cup.png",
                              width: 58,
                              height: 58,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 55),

              const Text(
                "BREW & GO",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 18),

              Container(width: 180, height: 2, color: const Color(0xFF9C6A33)),

              const SizedBox(height: 18),

              const Text(
                "BREWING YOUR EXPERIENCE",
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 12,
                  letterSpacing: 3,
                ),
              ),

              const Spacer(),

              Container(width: 320, height: 3, color: const Color(0xFF9C6A33)),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
