import 'package:flutter/material.dart';
import 'features/home/presentation/widgets/product_search.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFF7F5F0),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: BarcodeSearchField(
              onSearch: (value) {
                debugPrint('Searching for: $value');
              },
            ),
          ),
        ),
      ),
    );
  }
}