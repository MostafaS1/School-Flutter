import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final MobileScannerController controller = MobileScannerController();

  bool isScanned = false;
  bool isCapturing = false;

  void onDetect(BarcodeCapture capture) async {
    if (!isCapturing || isScanned) return;

    for (final barcode in capture.barcodes) {
      final String? code = barcode.rawValue;

      if (code != null) {
        setState(() {
          isScanned = true;
          isCapturing = false;
        });

        debugPrint("======================");
        debugPrint("QR CODE: $code");
        debugPrint("======================");

        await controller.stop();
        break;
      }
    }
  }

  Future<void> startNewScan() async {
    setState(() {
      isScanned = false;
      isCapturing = false;
    });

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
                    onPressed: () => Navigator.pop(context),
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
                      "Point your camera at the QR code",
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

          // Bottom Section
          Positioned(
            bottom: 35,
            left: 20,
            right: 20,
            child: Column(
              children: [
                Text(
                  isScanned
                      ? "QR Code scanned successfully"
                      : isCapturing
                      ? "Scanning..."
                      : "Hold steady inside the frame",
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
                        onPressed: () {
                          controller.toggleTorch();
                        },
                        icon: const Icon(Icons.flash_on, color: Colors.black),
                      ),
                      GestureDetector(
                        onTap: () {
                          if (isScanned || isCapturing) return;

                          setState(() {
                            isCapturing = true;
                          });

                          debugPrint("Waiting for QR Code...");
                        },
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
                        onPressed: startNewScan,
                        icon: const Icon(
                          Icons.qr_code_scanner,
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
            top:
                alignment == Alignment.topLeft ||
                    alignment == Alignment.topRight
                ? const BorderSide(color: Color(0xFF44396B), width: 3)
                : BorderSide.none,
            bottom:
                alignment == Alignment.bottomLeft ||
                    alignment == Alignment.bottomRight
                ? const BorderSide(color: Color(0xFF44396B), width: 3)
                : BorderSide.none,
            left:
                alignment == Alignment.topLeft ||
                    alignment == Alignment.bottomLeft
                ? const BorderSide(color: Color(0xFF44396B), width: 3)
                : BorderSide.none,
            right:
                alignment == Alignment.topRight ||
                    alignment == Alignment.bottomRight
                ? const BorderSide(color: Color(0xFF44396B), width: 3)
                : BorderSide.none,
          ),
        ),
      ),
    );
  }
}
