import 'package:flutter/material.dart';

class BarcodeSearchField extends StatelessWidget {
  final ValueChanged<String>? onSearch;

  const BarcodeSearchField({super.key, this.onSearch});

  @override
  Widget build(BuildContext context) {
    final controller = TextEditingController();

    return Container(
      height: 64,
      padding: const EdgeInsets.only(left: 18, right: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: const Color(0xFFE6E3F0), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(
            Icons.qr_code_scanner,
            color: Color(0xFF3D3A50),
            size: 26,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.search,
              onSubmitted: onSearch,
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFF3D3A50),
              ),
              decoration: const InputDecoration(
                hintText: 'Search by barcode number',
                hintStyle: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF6B6880),
                ),
                border: InputBorder.none,
                isDense: true,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => onSearch?.call(controller.text),
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF4B3B7C),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.search,
                color: Colors.white,
                size: 22,
              ),
            ),
          ),
        ],
      ),
    );
  }
}