import 'package:flutter/material.dart';
import 'package:flutter_school_app/core/utlis/size_config.dart';
import 'package:flutter_school_app/features/home/presentation/pages/main_page.dart';
import 'package:flutter_school_app/features/on_boarding/presentation/on_boarding.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

import 'features/home/presentation/pages/home.dart';

void main() {
  runApp(const MyApp());
}

const Color primaryColor = Color(0xFF49336F);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return const GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnBoarding(),
    );
  }
}