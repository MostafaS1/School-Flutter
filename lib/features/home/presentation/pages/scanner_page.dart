import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:flutter_school_app/core/routes/app_routes.dart';
import 'package:flutter_school_app/features/home/data/repositories/home_repository.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final MobileScannerController controller = MobileScannerController();
  final HomeRepository _repo = HomeRepository();
  final ImagePicker _picker = ImagePicker();

  bool isScanned = false;

  // الكاميرا لقت باركود (أوتوماتيك)
  void onDetect(BarcodeCapture capture) {
    if (isScanned) return;

    for (final barcode in capture.barcodes) {
      final String? code = barcode.rawValue;
      if (code != null) {
        _handleCode(code);
        break;
      }
    }
  }

  // نفس الدالة بتستخدمها الكاميرا والمعرض
  Future<void> _handleCode(String code) async {
    if (isScanned) return;
    setState(() => isScanned = true);

    debugPrint('BARCODE: $code');
    await controller.stop();
    await _searchProduct(code);
  }

  Future<void> _searchProduct(String code) async {
    try {
      final product = await _repo.getProduct(code);
      Get.snackbar('Found', product.name ?? product.barcode);
      Get.offAllNamed(AppRoutes.home);
    } on DioException catch (e) {
      if (e.response?.statusCode == 404) {
        Get.snackbar('Not found', 'No product with this barcode');
      } else {
        Get.snackbar('Error', 'Something went wrong');
      }
      await startNewScan();
    }
  }

  // اختيار صورة من المعرض
  Future<void> pickFromGallery() async {
    if (isScanned) return;

    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) return; // لغى الاختيار

    final capture = await controller.analyzeImage(image.path);
    final barcodes = capture?.barcodes ?? [];

    if (barcodes.isEmpty || barcodes.first.rawValue == null) {
      Get.snackbar('No barcode', 'Could not find a barcode in this image');
      return;
    }

    await _handleCode(barcodes.first.rawValue!);
  }

  Future<void> startNewScan() async {
    setState(() => isScanned = false);
    await controller.start();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: MobileScanner(controller: controller, onDetect: onDetect),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => Get.offAllNamed(AppRoutes.home),
                    icon: const Icon(Icons.close, color: Colors.black),
                    style: IconButton.styleFrom(backgroundColor: Colors.white),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: const Text(
                      "Point your camera at the barcode",
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Center(
            child: SizedBox(
              width: 280,
              height: 280,
              child: Stack(
                children: [
                  _corner(Alignment.topLeft),
                  _corner(Alignment.topRight),
                  _corner(Alignment.bottomLeft),
                  _corner(Alignment.bottomRight),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 35,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Text(
                  isScanned ? "Searching..." : "Hold steady inside the frame",
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
                const SizedBox(height: 30),
                Container(
                  height: 75,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(35),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        onPressed: () => controller.toggleTorch(),
                        icon: const Icon(Icons.flash_on, color: Colors.black),
                      ),
                      GestureDetector(
                        onTap: startNewScan, // مسح من جديد
                        child: Container(
                          width: 55,
                          height: 55,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFF44396B),
                              width: 3,
                            ),
                          ),
                          child: const Icon(
                            Icons.circle,
                            color: Color(0xFF44396B),
                            size: 38,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: pickFromGallery,
                        icon: const Icon(
                          Icons.photo_library_outlined,
                          color: Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _corner(Alignment alignment) {
    return Align(
      alignment: alignment,
      child: Container(
        width: 35,
        height: 35,
        decoration: BoxDecoration(
          border: Border(
            top: alignment == Alignment.topLeft ||
                alignment == Alignment.topRight
                ? const BorderSide(color: Color(0xFF44396B), width: 3)
                : BorderSide.none,
            bottom: alignment == Alignment.bottomLeft ||
                alignment == Alignment.bottomRight
                ? const BorderSide(color: Color(0xFF44396B), width: 3)
                : BorderSide.none,
            left: alignment == Alignment.topLeft ||
                alignment == Alignment.bottomLeft
                ? const BorderSide(color: Color(0xFF44396B), width: 3)
                : BorderSide.none,
            right: alignment == Alignment.topRight ||
                alignment == Alignment.bottomRight
                ? const BorderSide(color: Color(0xFF44396B), width: 3)
                : BorderSide.none,
          ),
        ),
      ),
    );
  }
}