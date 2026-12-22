import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_school_app/core/constan.dart';
import 'package:flutter_school_app/core/routes/app_routes.dart';
import 'package:flutter_school_app/core/widgets/custom_buttons.dart';
import 'package:flutter_school_app/features/auth/presentation/pages/welcome_screen.dart';
import 'package:flutter_school_app/features/home/presentation/pages/home.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart';
import '../../../../core/utlis/size_config.dart';
import 'custom_indicator.dart';
import 'custom_page_view.dart';

class OnBoardingBody extends StatefulWidget {
  const OnBoardingBody({super.key});

  @override
  State<OnBoardingBody> createState() => _OnBoardingBodyState();
}

class _OnBoardingBodyState extends State<OnBoardingBody> {
  PageController? pageController;

  @override
  void initState() {
    pageController = PageController(initialPage: 0)
      ..addListener(() {
        setState(() {});
      });
    super.initState();
  }
  void nextPage() {
    if (pageController!.page! < 2) {
      pageController!.nextPage(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      Get.offNamed(AppRoutes.welcomeScreen);
    }
  }

  Widget build(BuildContext context) {
    return Stack(
      children: [
        CustomPageView(pageController: pageController),
        Positioned(
          bottom: SizeConfig.defaultSize! * 12,
          left: 0,
          right: 0,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: SizeConfig.defaultSize! * 3),
            child: CustomGeneralButton(
              buttonText: pageController!.hasClients && pageController!.page! >= 1.5 ? 'Get started' : 'Next',
              onPressed: nextPage,
            ),
          ),
        ),
        Positioned(
          bottom: SizeConfig.defaultSize! * 25,
          left: 0,
          right: 0,
          child: CustomIndicator(
            dotIndex: pageController!.hasClients ? pageController!.page : 0,
          ),
        ),
        Positioned(
          top: SizeConfig.defaultSize! * 6.3,
          right: SizeConfig.defaultSize! * 2.9,
          child: TextButton(
            onPressed: () {
              Get.offNamed(AppRoutes.welcomeScreen);
            },
            child: Text(
              'Skip',
              style: TextStyle(
                color: kmain,
                fontSize: SizeConfig.defaultSize! * 1.8,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
