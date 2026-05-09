class ProductModel {
  final int id;
  final String name;
  final double price;
  final String image;
  final String state;

  ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.state,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: _parseInt(json['product_id']),
      name: (json['product_name'] ?? '').toString(),
      price: _parseDouble(json['product_price']),
      image: (json['product_image'] ?? '').toString(),
      state: (json['product_state'] ?? 'Activo').toString(),
    );
  }

  Map<String, dynamic> toCreateJson() => {
        'product_name': name,
        'product_price': price,
        'product_image': image,
      };

  Map<String, dynamic> toUpdateJson() => {
        'product_id': id,
        'product_name': name,
        'product_price': price,
        'product_image': image,
        'product_state': state,
      };

  static int _parseInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  static double _parseDouble(dynamic value) {
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0;
    return 0;
  }
}
