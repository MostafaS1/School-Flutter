import 'package:flutter/material.dart';
import 'package:flutter_school_app/core/widgets/custom_bottom_nav_bar.dart';
class AllergiesPage extends StatelessWidget {
  const AllergiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CustomBottomNavBar(selectedIndex: 3),
      appBar: AppBar(
        title: Text("allergies Page"),
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
      ),
    );
  }
}
