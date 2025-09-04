import 'package:flutter/material.dart';
import '../features/auth/presentation/screens/login_screen.dart';
import '../features/auth/presentation/screens/register_screen.dart';
import '../features/auth/presentation/screens/splash_screen.dart';
import '../features/home/presentation/screens/home_screen.dart';

class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';

 static Route<dynamic> generateRoute(RouteSettings settings) {
  Widget page;

  switch (settings.name) {
    case splash:
      page = const SplashScreen();
      break;
    case login:
      page = const LoginScreen();
      break;
    case register:
      page = const RegisterScreen();
      break;
    case home:
      page = const HomeScreen();
      break;
    default:
      page = const Scaffold(
        body: Center(child: Text('No route defined')),
      );
  }

  return PageRouteBuilder(
    pageBuilder: (_, __, ___) => page,
    transitionsBuilder: (_, animation, secondaryAnimation, child) {
      final tween = Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero);
      final curve = CurvedAnimation(parent: animation, curve: Curves.easeInOut);
      return SlideTransition(
        position: tween.animate(curve),
        child: child,
      );
    },
  );
}

}
