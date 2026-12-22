import 'product_model.dart';

class ScanHistoryModel {
  final ProductModel product;
  final String safetyStatus;

  ScanHistoryModel({required this.product, required this.safetyStatus});

  factory ScanHistoryModel.fromJson(Map<String, dynamic> json) {
    return ScanHistoryModel(
      product: ProductModel.fromJson(json['product']),
      safetyStatus: json['safetyStatus'] ?? 'UNKNOWN',
    );
  }
}