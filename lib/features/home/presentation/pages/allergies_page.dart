import 'package:flutter/material.dart';
class allergies extends StatefulWidget {
  const allergies({super.key});

  @override
  State<allergies> createState() => _allergiesState();
}

class _allergiesState extends State<allergies> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        title: Text("allergies Page"),
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back)),
      ),
    );
  }
}
