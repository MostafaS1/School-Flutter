import 'package:flutter/material.dart';
import 'package:flutter_school_app/features/on_boarding/presentation/widgets/on_boarding_body.dart';

import '../../../core/constan.dart';
class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: Colors.white, body: OnBoardingBody());
  }
}
