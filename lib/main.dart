
import 'package:flutter/material.dart';
import 'package:flutter_school_app/core/routes/app_routes.dart';
import 'package:flutter_school_app/core/utlis/size_config.dart';
import 'package:get/get.dart';
import 'package:flutter_school_app/features/on_boarding/presentation/on_boarding.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.onBoarding,
      getPages: AppRoutes.routes,
    );
  }
}
