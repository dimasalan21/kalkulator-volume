import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/kubus_screen.dart';
import '../screens/tabung_screen.dart';
import '../screens/kerucut_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String kubus = '/kubus';
  static const String tabung = '/tabung';
  static const String kerucut = '/kerucut';

  static Map<String, WidgetBuilder> get routes => {
        home: (context) => const HomeScreen(),
        kubus: (context) => const KubusScreen(),
        tabung: (context) => const TabungScreen(),
        kerucut: (context) => const KerucutScreen(),
      };

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return _buildRoute(const HomeScreen(), settings);
      case kubus:
        return _buildRoute(const KubusScreen(), settings);
      case tabung:
        return _buildRoute(const TabungScreen(), settings);
      case kerucut:
        return _buildRoute(const KerucutScreen(), settings);
      default:
        return _buildRoute(const HomeScreen(), settings);
    }
  }

  static PageRoute _buildRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;
        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );
        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 350),
    );
  }
}
