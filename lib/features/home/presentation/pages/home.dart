import 'package:flutter/material.dart';
import 'package:flutter_school_app/core/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter_school_app/core/widgets/custom_buttons.dart';
import 'package:flutter_school_app/core/widgets/space_widget.dart';
import 'package:flutter_school_app/features/home/presentation/controllers/home_controller.dart';
import 'package:flutter_school_app/features/home/presentation/pages/scanner_page.dart';
import 'package:flutter_school_app/features/home/presentation/widgets/SccanerCode.dart';
import 'package:flutter_school_app/features/home/presentation/widgets/home_header.dart';
import 'package:flutter_school_app/features/home/presentation/widgets/product_search.dart';
import 'package:flutter_school_app/features/home/presentation/widgets/recent_checks.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../../../../core/constan.dart';
import '../../../../core/utlis/size_config.dart';

class Home extends StatelessWidget {
  Home({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(HomeController());
    SizeConfig.init(context);

    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFDEDEDE),
      bottomNavigationBar: CustomBottomNavBar(selectedIndex: 0),
      body: Padding(
        padding: EdgeInsets.all(SizeConfig.defaultSize! * 2),
        child: Column(
          children: [
            VerticalSpace(3),
            Obx(() => HomeHeader(userName: c.userName.value, userImg: 'm')),
            VerticalSpace(2),
            ProductScanner(),
            VerticalSpace(2),
            BarcodeSearchField(onSearch: c.searchByBarcode),
            VerticalSpace(2),
            Expanded(
              child: Obx(() => c.isLoading.value
                  ? const Center(child: CircularProgressIndicator())
                  : RecentChecks(items: c.history.take(3).toList())),
            ),
          ],
        ),
      ),
    );
  }
}