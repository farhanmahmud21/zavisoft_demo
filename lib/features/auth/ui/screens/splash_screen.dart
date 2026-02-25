import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../../../main_nav/ui/screens/main_bottom_nav_screen.dart';
import 'login_screen.dart';

/// Splash screen shown on app start.
/// Checks if user is logged in and navigates accordingly.
class SplashScreen extends StatefulWidget {
  static const String name = '/splash';
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 2));

    final authController = Get.find<AuthController>();

    if (authController.isLoggedIn) {
      // User has a saved token, fetch profile and go to main screen.
      await authController.fetchUserProfile();
      Get.offAllNamed(MainBottomNavScreen.name);
    } else {
      // No token, go to login screen.
      Get.offAllNamed(LoginScreen.name);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.store, size: 80, color: Colors.white),
            const SizedBox(height: 16),
            const Text(
              'Zavi Store',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
