import 'package:flutter/material.dart';
import 'package:flutter_school_app/core/widgets/custom_bottom_nav_bar.dart';

import 'package:flutter_school_app/features/home/presentation/pages/history_page.dart';
import 'package:flutter_school_app/features/home/presentation/pages/home.dart';
import 'package:flutter_school_app/features/home/presentation/pages/allergies_page.dart';
import 'package:flutter_school_app/features/home/presentation/pages/profile_page.dart';
import 'package:flutter_school_app/features/home/presentation/pages/scanner_page.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int selectedIndex = 0;

  final List<Widget> pages = [
    Home(),
    historyPage(),
    ScannerPage(),
    allergies(),
    profilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),

      bottomNavigationBar: CustomBottomNavBar(
        selectedIndex: selectedIndex,
        onItemSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
    );
  }
}