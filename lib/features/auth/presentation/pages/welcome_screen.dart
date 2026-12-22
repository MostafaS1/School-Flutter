import 'package:flutter/material.dart';
import 'package:flutter_school_app/core/routes/app_routes.dart';
import 'package:flutter_school_app/features/home/presentation/pages/home.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F2),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/background.jpeg",
              fit: BoxFit.cover,
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const Spacer(flex: 3),

                  Image.asset(
                    "assets/images/welcome_screen.png",
                    width: 290,
                    fit: BoxFit.contain,
                  ),

                  const Spacer(flex: 4),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: FilledButton(
                      onPressed: () {Get.offNamed(AppRoutes.signup);},
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF49366F),
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                      ),
                      child: const Text(
                        'Create account',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: OutlinedButton(
                      onPressed: () {Get.offNamed(AppRoutes.login);},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF49366F),
                        side: const BorderSide(
                          color: Color(0xFF49366F),
                          width: 1.5,
                        ),
                        shape: const StadiumBorder(),
                      ),
                      child: const Text(
                        'Log in',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),
                  TextButton(
                    onPressed: () {
                      Get.to(
                          () => Home() /*Home()*/,
                      transition: Transition.fade,
                    );
                      },
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF7B5EA7),
                    ),
                    child: const Text(
                      'Continue as guest',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const Spacer(flex: 3),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}