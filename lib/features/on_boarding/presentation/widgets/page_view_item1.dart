import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../../../core/constan.dart';
import '../../../../core/utlis/size_config.dart';
import '../../../../core/widgets/space_widget.dart';

class PageViewItem1 extends StatelessWidget {
  const PageViewItem1({
    super.key,
    this.title,
    this.subTitle,
    this.image,
    this.image2
  });

  final String? title;
  final String? subTitle;
  final String? image;
  final String? image2;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          Column(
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
          Positioned(
            top: SizeConfig.defaultSize! * 32.9,
              right: -1,
              child: SizedBox(
                width: SizeConfig.defaultSize! * 14,
                  height: SizeConfig.defaultSize! * 21,
                  child: Image.asset(image2!, fit: BoxFit.fill)
              )
          ),
        ],
      ),
    );
  }
}
