import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../core/constan.dart';
import '../../../../core/utlis/size_config.dart';
import '../../../../core/widgets/space_widget.dart';

class PageViewItem extends StatelessWidget {
  const PageViewItem({
    super.key,
    this.title,
    this.subTitle,
    this.image,
  });

  final String? title;
  final String? subTitle;
  final String? image;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: SizeConfig.defaultSize! * 13),
          SizedBox(
            width: SizeConfig.defaultSize! * 35,
            height: SizeConfig.defaultSize! * 35,
            child: Image.asset(image!, fit: BoxFit.fill),
          ),
          SizedBox(height: SizeConfig.defaultSize! * 3),
          SizedBox(
            width: SizeConfig.defaultSize! * 50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const HorizintalSpace(4),
                Column(
                  children: [
                      Text(
                        textAlign: TextAlign.center,
                        title!,
                        style: TextStyle(
                          color: kmain,
                          fontSize: SizeConfig.defaultSize! * 2.7,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    SizedBox(height: SizeConfig.defaultSize! * 1),
                    Text(
                      textAlign: TextAlign.center,
                      subTitle!,
                      style: TextStyle(
                        color: kmain2,
                        fontSize: SizeConfig.defaultSize! * 1.6,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
