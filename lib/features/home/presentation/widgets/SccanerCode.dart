
import 'package:flutter/material.dart';
import 'package:flutter_school_app/core/constan.dart';
import 'package:flutter_school_app/core/utlis/size_config.dart';
import 'package:flutter_school_app/features/home/presentation/pages/scanner_page.dart';

class ProductScanner extends StatelessWidget {
  const ProductScanner({super.key});

  @override
  Widget build(BuildContext context) {
    final d = SizeConfig.defaultSize!;

    return Container(
      height: d * 17,
      width: double.infinity,
      padding: EdgeInsets.all(d * 2),
      decoration: BoxDecoration(
        color: kmain,
        borderRadius: BorderRadius.circular(d * 2.8),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Product Scanner",
                  style: TextStyle(
                    color: white,
                    fontSize: d * 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: d * 0.8),

                Text(
                  "Scan a barcode to check it\nagainst your allergy list.",
                  style: TextStyle(
                    color: kWhite70,
                    fontSize: d * 1.3,
                  ),
                ),

                const Spacer(),

                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ScannerPage(),
                      ),
                    );
                  },
                  icon: Icon(
                    Icons.qr_code_scanner,
                    size: d * 2,
                  ),
                  label: Text(
                    "Scan Barcode",
                    style: TextStyle(fontSize: d * 1.3),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFD1A9),
                    foregroundColor: kmain,
                    padding: EdgeInsets.symmetric(
                      horizontal: d * 1.5,
                      vertical: d * 0.8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(d * 3),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            flex: 4,
            child: Image.asset(
              'assets/images/Kawaii Cookie Magnifying Glass Sticker.png',
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }
}
