import 'package:flutter/material.dart';
import 'package:bharat_eservices/features/auth/presentation/screens/login_screen.dart';
import 'package:bharat_eservices/features/auth/presentation/screens/signup_screen.dart';
import 'package:bharat_eservices/features/services/presentation/screens/services_home_screen.dart';
import 'package:bharat_eservices/features/services/presentation/screens/service_detail_screen.dart';

class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String services = '/services';
  static const String serviceDetail = '/service-detail';
  static const String profile = '/profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignupScreen());
      case services:
        return MaterialPageRoute(builder: (_) => const ServicesHomeScreen());
      case serviceDetail:
        final serviceId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => ServiceDetailScreen(serviceId: serviceId),
        );
      // TODO: Add home and other screens
      // case home:
      //   return MaterialPageRoute(builder: (_) => const HomeScreen());
      // case profile:
      //   return MaterialPageRoute(builder: (_) => const ProfileScreen());
      default:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
    }
  }
}
