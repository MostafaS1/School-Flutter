import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_school_app/features/on_boarding/presentation/widgets/page_view_item.dart';
import 'package:flutter_school_app/features/on_boarding/presentation/widgets/page_view_item1.dart';


class CustomPageView extends StatelessWidget {
  const CustomPageView({super.key, @required this.pageController});

  final PageController? pageController;

  @override
  Widget build(BuildContext context) {
    return PageView(
      controller: pageController,
      children: [
        PageViewItem1(
          image: 'assets/images/on_boarding1.png',
          image2: 'assets/images/on_boarding1_2.png',
          title: 'Scan any barcode',
          subTitle:
              'Point your camera at a food product barcode\nto start a check.',
        ),
        PageViewItem(
          image: 'assets/images/on_boarding2.png',
          title: 'See what’s inside',
          subTitle:
              'We read the ingredients and flag anything\nthat matches your allergy file.',
        ),
        PageViewItem(
          image: 'assets/images/on_boarding3.png',
          title: 'Set up your allergy file',
          subTitle: 'Tell us what you react to once, and every\nscanis checked for you.',
        ),
      ],
    );
  }
}
