import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_school_app/core/utlis/size_config.dart';

import '../../../../core/constan.dart';
import '../../../../core/widgets/space_widget.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.userName, required this.userImg});
  final String userName;
  final String userImg;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeConfig.defaultSize! *5,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 23,
                backgroundColor: Color(0xffA7B8D6),
                child: Icon(Icons.person_outlined),
              )
            ],
          ),
          HorizintalSpace(.5),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("Good morning,",style: TextStyle(color: Color(0xff6B6585),fontSize: SizeConfig.defaultSize! *1.2,fontWeight: FontWeight.w600),),
              Text(userName,style: TextStyle(color: Color(0xff2D2640),fontSize: SizeConfig.defaultSize! *1.6,fontWeight: FontWeight.w600))
            ],
          ),
          Spacer(flex: 1,),
        ],
      ),
    );
  }
}
