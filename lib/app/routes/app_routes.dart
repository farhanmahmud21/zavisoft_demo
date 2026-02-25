import 'package:flutter/material.dart';

import '../../features/auth/ui/screens/splash_screen.dart';
import '../../features/auth/ui/screens/login_screen.dart';
import '../../features/main_nav/ui/screens/main_bottom_nav_screen.dart';

class AppRoutes {
  static Route<dynamic> getAppRoute(RouteSettings settings) {
    late final Widget screenWidget;

    if (settings.name == SplashScreen.name) {
      screenWidget = const SplashScreen();
    } else if (settings.name == LoginScreen.name) {
      screenWidget = const LoginScreen();
    } else if (settings.name == MainBottomNavScreen.name) {
      screenWidget = const MainBottomNavScreen();
    } else {
      screenWidget = const Scaffold(
        body: Center(child: Text('Page not found')),
      );
    }

    return MaterialPageRoute(builder: (context) => screenWidget);
  }
}
