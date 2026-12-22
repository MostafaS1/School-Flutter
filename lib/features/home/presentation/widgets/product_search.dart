
import 'package:flutter/material.dart';
import 'package:flutter_school_app/core/constan.dart';
import 'package:flutter_school_app/core/utlis/size_config.dart';


class BarcodeSearchField extends StatefulWidget {
  final ValueChanged<String>? onSearch;

  const BarcodeSearchField({
    super.key,
    this.onSearch,
  });

  @override
  State<BarcodeSearchField> createState() => _BarcodeSearchFieldState();
}

class _BarcodeSearchFieldState extends State<BarcodeSearchField> {
  late final TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller = TextEditingController();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _submit(String value) {
    widget.onSearch?.call(value);   // ابعت الباركود
    controller.clear();             // امسح الحقل
    FocusScope.of(context).unfocus(); // اقفل الكيبورد
  }

  @override
  Widget build(BuildContext context) {
    final d = SizeConfig.defaultSize!;

    return Container(
      height: d * 6.4,
      padding: EdgeInsets.only(
        left: d * 1.8,
        right: d * 0.8,
      ),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(d * 2),
        border: Border.all(
          color: kLightGray,
          width: d * 0.16,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: d * 1.2,
            offset: Offset(0, d * 0.4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            Icons.qr_code_scanner,
            color: kBlack87,
            size: d * 2.6,
          ),

          SizedBox(width: d * 1.4),

          Expanded(
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              textInputAction: TextInputAction.search,
              onSubmitted: _submit,
              style: TextStyle(
                fontSize: d * 1.6,
                color: kBlack87,
              ),
              decoration: InputDecoration(
                hintText: 'Search by barcode number',
                hintStyle: TextStyle(
                  fontSize: d * 1.6,
                  color: kmain2,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),

          SizedBox(width: d * 0.8),

          GestureDetector(
            onTap: () => _submit(controller.text),
            child: Container(
              width: d * 4.7,
              height: d * 4.7,
              decoration: BoxDecoration(
                color: kmain,
                borderRadius: BorderRadius.circular(d * 1.6),
              ),
              child: Icon(
                Icons.search,
                color: white,
                size: d * 2.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
