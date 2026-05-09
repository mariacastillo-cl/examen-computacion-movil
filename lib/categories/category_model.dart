class CategoryModel {
  final int id;
  final String name;
  final String state;

  CategoryModel({
    required this.id,
    required this.name,
    required this.state,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: _parseInt(json['category_id']),
      name: (json['category_name'] ?? '').toString(),
      state: (json['category_state'] ?? 'Activa').toString(),
    );
  }

  Map<String, dynamic> toCreateJson() => {
        'category_name': name,
      };

  Map<String, dynamic> toUpdateJson() => {
        'category_id': id,
        'category_name': name,
        'category_state': state,
      };

  static int _parseInt(dynamic value) {
    if (value is int) return value;
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }
}
