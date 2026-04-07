import 'package:flutter/material.dart';
import 'package:wanderly/features/auth/ui/register_screen.dart';
import 'package:wanderly/features/auth/ui/sign_in_screen.dart';
import 'package:wanderly/features/book/ui/book_screen.dart';
import 'package:wanderly/features/book/ui/booking_list_screen.dart';
import 'package:wanderly/features/detail/ui/detail_screen.dart';
import 'package:wanderly/features/home/ui/home_screen.dart';
import 'package:wanderly/features/profiles/ui/profile_screen.dart';
import 'package:wanderly/features/splash/ui/splash.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
          settings: settings,
        );

      case '/signin':
        return MaterialPageRoute(
          builder: (_) => const SignInScreen(),
          settings: settings,
        );

      case '/register':
        return MaterialPageRoute(
          builder: (_) => const RegisterScreen(),
          settings: settings,
        );

      case '/home':
        return MaterialPageRoute(
          builder: (_) => const HomeScreen(),
          settings: settings,
        );

      case '/detail':
        return MaterialPageRoute(
          builder: (_) => const DetailScreen(),
          settings: settings,
        );

      case '/book':
        return MaterialPageRoute(
          builder: (_) => const BookScreen(),
          settings: settings,
        );

      case '/bookings':
        return MaterialPageRoute(
          builder: (_) => const BookingListScreen(),
          settings: settings,
        );

      case '/profile':
        return MaterialPageRoute(
          builder: (_) => const ProfileScreen(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
          settings: settings,
        );
    }
  }
}
