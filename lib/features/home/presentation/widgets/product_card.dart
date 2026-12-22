
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_school_app/core/constan.dart';
import 'package:flutter_school_app/core/utlis/size_config.dart';

class ProductCard extends StatelessWidget {
  final String image;
  final String name;
  final String description;
  final String status;
  final Color statusColor;
  final Color statusTextColor;
  final VoidCallback onTap;

  const ProductCard({
    super.key,
    required this.image,
    required this.name,
    required this.description,
    required this.status,
    required this.statusColor,
    required this.statusTextColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(SizeConfig.defaultSize! * 2.7),
      child: Container(
        height: SizeConfig.defaultSize! * 10,
        padding: EdgeInsets.symmetric(
          horizontal: SizeConfig.defaultSize! * 1.4,
          vertical: SizeConfig.defaultSize! * 1.2,
        ),
        decoration: BoxDecoration(
          color: white,
          borderRadius: BorderRadius.circular(SizeConfig.defaultSize! * 2.7),
          border: Border.all(
            color: kLightGray,
            width: SizeConfig.defaultSize! * 0.15,
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: SizeConfig.defaultSize! * 5.5,
              height: SizeConfig.defaultSize! * 5,
              child: image.isEmpty
                  ? const Icon(Icons.fastfood_outlined)
                  : Image.network(
                image,
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) =>
                const Icon(Icons.fastfood_outlined),
              ),
            ),
            SizedBox(width: SizeConfig.defaultSize! * 0.8),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: SizeConfig.defaultSize! * 1.7,
                      fontWeight: FontWeight.w600,
                      color: kmainDark,
                    ),
                  ),
                  SizedBox(height: SizeConfig.defaultSize! * 0.7),
                  Text(
                    description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: SizeConfig.defaultSize! * 1.4,
                      color: kBlack87,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: SizeConfig.defaultSize! * 0.5),
            Container(
              constraints: BoxConstraints(maxWidth: SizeConfig.defaultSize! * 12),
              padding: EdgeInsets.symmetric(
                horizontal: SizeConfig.defaultSize! * 1.5,
                vertical: SizeConfig.defaultSize! * 1.2,
              ),
              decoration: BoxDecoration(
                color: statusColor,
                borderRadius: BorderRadius.circular(SizeConfig.defaultSize! * 3),
              ),
              child: Text(
                status,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: statusTextColor,
                  fontWeight: FontWeight.w600,
                  fontSize: SizeConfig.defaultSize! * 1.3,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}