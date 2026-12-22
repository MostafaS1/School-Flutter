import 'package:flutter/material.dart';
import 'package:flutter_school_app/core/constan.dart';
import 'package:flutter_school_app/core/routes/app_routes.dart';
import 'package:flutter_school_app/core/utlis/size_config.dart';
import 'package:flutter_school_app/features/home/data/models/scan_history_model.dart';
import 'package:flutter_school_app/features/home/presentation/widgets/product_card.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class RecentChecks extends StatelessWidget {
  final List<ScanHistoryModel> items;
  const RecentChecks({super.key, required this.items});

  void _onViewAllPressed() {
    Get.toNamed(AppRoutes.history);
  }

  ({String label, Color bg, Color fg}) _statusStyle(String status) {
    switch (status) {
      case 'MATCH_FOUND':
        return (label: 'Not Safe', bg: const Color(0xFFF8DDDF), fg: const Color(0xFF9B4248));
      case 'NO_MATCH':
        return (label: 'Safe', bg: const Color(0xFFE0EDDF), fg: const Color(0xFF456B49));
      default:
        return (label: 'Unknown', bg: const Color(0xFFFFE9CB), fg: const Color(0xFF98662E));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Recent checks',
              style: TextStyle(
                fontSize: SizeConfig.defaultSize! * 2.3,
                fontWeight: FontWeight.w600,
                color: kmainDark,
              ),
            ),
            TextButton(
              onPressed: _onViewAllPressed,
              child: Text(
                'View all',
                style: TextStyle(
                  fontSize: SizeConfig.defaultSize! * 1.7,
                  color: kmain,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: SizeConfig.defaultSize! * 1),
        Expanded(
          child: ListView.separated(
            padding: EdgeInsets.zero,
            itemCount: items.length,
            separatorBuilder: (_, __) =>
                SizedBox(height: SizeConfig.defaultSize! * 1.2),
            itemBuilder: (context, i) {
              final item = items[i];
              final s = _statusStyle(item.safetyStatus);
              return ProductCard(
                image: item.product.imageUrl ?? '',
                name: item.product.name ?? item.product.barcode,
                description: item.product.brand ?? '',
                status: s.label,
                statusColor: s.bg,
                statusTextColor: s.fg,
                onTap: () {/* TODO */},
              );
            },
          ),
        ),
      ],
    );
  }
}
