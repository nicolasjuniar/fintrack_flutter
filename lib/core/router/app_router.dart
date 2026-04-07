import 'package:fintrack_flutter/features/splash/splash_page.dart';
import 'package:flutter/material.dart';
import '../../features/auth/login_page.dart';
import '../../features/auth/register_page.dart';
import '../../features/dashboard/dashboard_page.dart';

class AppRouter {
  static Map<String, WidgetBuilder> routes = {
    '/splash': (context) => const SplashPage(),
    '/login': (context) => const LoginPage(),
    '/register': (context) => const RegisterPage(),
    '/dashboard': (context) => const DashboardPage(),
  };
}
