
import 'package:flutter_school_app/features/auth/presentation/pages/welcome_screen.dart';
import 'package:get/get.dart';

import 'package:flutter_school_app/features/on_boarding/presentation/on_boarding.dart';
import 'package:flutter_school_app/features/home/presentation/pages/home.dart';
import 'package:flutter_school_app/features/home/presentation/pages/history_page.dart';
import 'package:flutter_school_app/features/home/presentation/pages/scanner_page.dart';
import 'package:flutter_school_app/features/home/presentation/pages/allergies_page.dart';
import 'package:flutter_school_app/features/home/presentation/pages/profile_page.dart';
import 'package:flutter_school_app/features/auth/presentation/pages/signup_page.dart';
import 'package:flutter_school_app/features/auth/presentation/pages/login_page.dart';
class AppRoutes {
  static const String onBoarding = '/';
  static const String home = '/home';
  static const String history = '/history';
  static const String scanner = '/scanner';
  static const String allergies = '/allergies';
  static const String profile = '/profile';
  static const String welcomeScreen ='/WelcomeScreen';
  static const String signup = '/signup';
  static const String login = '/login';

  static final List<GetPage> routes = [
    GetPage(
      name: onBoarding,
      page: () => const OnBoarding(),
    ),
    GetPage(
      name: home,
      page: () => Home(),
    ),
    GetPage(
      name: history,
      page: () => historyPage(),
    ),
    GetPage(
      name: scanner,
      page: () => const ScannerPage(),
    ),
    GetPage(
      name: allergies,
      page: () => AllergiesPage(),
    ),
    GetPage(
      name: profile,
      page: () => profilePage(),
    ),
    GetPage(
      name: welcomeScreen,
      page: () => WelcomeScreen(),
    ),
    GetPage(
      name: signup,
      page: () => const SignupPage(),
    ),
    GetPage(
      name: login,
      page: () => const LoginPage(),
    ),
  ];
}
