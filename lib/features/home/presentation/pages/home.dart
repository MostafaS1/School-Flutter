import 'package:flutter/material.dart';
import 'package:flutter_school_app/features/home/presentation/pages/scanner_page.dart';
import 'package:flutter_school_app/features/home/presentation/widgets/home_header.dart';
import '../../../../core/constan.dart';
import '../../../../core/utlis/size_config.dart';


class Home extends StatelessWidget {
  Home({super.key});

  @override
  Widget build(BuildContext context) {
    // uploadTasks();
    SizeConfig.init(context);

    return Scaffold(
      backgroundColor: Color(0xFFDEDEDE),
      body: Column(
        children: [
          HomeHeader(userName: 'Mostafa', userImg: 'm',),
          ScannerPage(),
          Text("dataaaaaa")
        ],
      ),

    );
  }
}
