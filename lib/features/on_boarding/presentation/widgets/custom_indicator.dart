import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../../core/constan.dart';

class CustomIndicator extends StatelessWidget {
  const CustomIndicator({super.key, required this.dotIndex});

  final double? dotIndex;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedSmoothIndicator(
        activeIndex: dotIndex!.toInt(),
        count: 3,
        effect: ExpandingDotsEffect(
          dotHeight: 8,
          dotWidth: 8,
          activeDotColor: kmain,
          dotColor: kLightGray,
          expansionFactor: 3,
          radius: 10,
          strokeWidth: 1,
          paintStyle: PaintingStyle.fill,
        ),
      ),
    );
  }
}

