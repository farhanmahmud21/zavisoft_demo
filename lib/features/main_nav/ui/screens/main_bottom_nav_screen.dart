import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../home/ui/screens/home_screen.dart';
import '../../../profile/ui/screens/profile_screen.dart';
import '../controllers/main_nav_controller.dart';

/// Main screen with bottom navigation bar.
/// Contains Home (product listing) and Profile tabs.
/// Uses [IndexedStack] to keep both screens alive when switching tabs.
class MainBottomNavScreen extends StatelessWidget {
  static const String name = '/main';
  const MainBottomNavScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final navController = Get.find<MainNavController>();

    // Both screens are kept alive in the IndexedStack.
    final List<Widget> screens = const [
      HomeScreen(),
      ProfileScreen(),
    ];

    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: navController.currentIndex.value,
          children: screens,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navController.currentIndex.value,
          onTap: navController.changeIndex,
          selectedItemColor: Colors.deepOrange,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
