import 'package:flutter/material.dart';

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
        onPressed: onPressed,
        child: Text(
          buttonText,
        ),
      ),
    );
  }
}
