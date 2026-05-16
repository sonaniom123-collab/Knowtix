import 'package:flutter/material.dart';
import 'secondscreen.dart';
class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF080E1A),
      body: SafeArea(
        child: Column(
          children: [
            const Spacer(),
            // Logo / Icon
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFF0D1A2E),
                border: Border.all(
                  color: const Color(0xFF00D4FF),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF00D4FF).withOpacity(0.3),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: const Icon(
                Icons.psychology,
                color: Color(0xFF00D4FF),
                size: 50,
              ),
            ),
            const SizedBox(height: 30),
            // Title
            const Text(
              "WELCOME TO KNOWTIX",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
                fontFamily: 'Times New Roman',
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              "Boost your intelligence with fun challenges",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Color(0xFF6A8FAF),
                fontSize: 14,
                fontFamily: 'Times New Roman',
              ),
            ),
            const Spacer(),
            // Continue Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const OnboardingScreen1(),
                    ),
                  );
                },
                child: Container(
                  height: 55,
                  decoration: BoxDecoration(
                    color: const Color(0xFF00D4FF),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Center(
                    child: Text(
                      "CONTINUE",
                      style: TextStyle(
                        color: Color(0xFF060D18),
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                        fontFamily: 'Times New Roman',
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}