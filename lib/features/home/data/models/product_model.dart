class ProductModel {
  final String barcode;
  final String? name;
  final String? brand;
  final String? imageUrl;
  final String? ingredientsText;
  final String? allergensText;
  final double? energyKcal;

  ProductModel({
    required this.barcode,
    this.name,
    this.brand,
    this.imageUrl,
    this.ingredientsText,
    this.allergensText,
    this.energyKcal,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      barcode: json['barcode'] ?? '',
      name: json['name'],
      brand: json['brand'],
      imageUrl: json['imageUrl'],
      ingredientsText: json['ingredientsText'],
      allergensText: json['allergensText'],
      energyKcal: (json['energyKcal'] as num?)?.toDouble(),
    );
  }
}