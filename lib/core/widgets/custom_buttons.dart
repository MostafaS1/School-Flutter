import 'package:flutter/material.dart';
import 'package:flutter_school_app/core/utlis/size_config.dart';

import '../constan.dart';

class CustomGeneralButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback onPressed;

  const CustomGeneralButton({
    super.key,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: kmain,
          foregroundColor: white,
        ),
        onPressed: onPressed,
        child: Text(
          buttonText,
          style: TextStyle(fontSize: SizeConfig.defaultSize! * 1.7,fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
