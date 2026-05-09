import '../core/api/api_client.dart';
import 'product_model.dart';

class ProductService {
  final ApiClient _api;

  ProductService([ApiClient? api]) : _api = api ?? ApiClient();

  Future<List<ProductModel>> list() async {
    final data = await _api.get('ejemplos/product_list_rest/');
    final List<dynamic> items = _extractList(data);
    return items
        .whereType<Map<String, dynamic>>()
        .map(ProductModel.fromJson)
        .toList();
  }

  Future<void> add(ProductModel product) async {
    await _api.post('ejemplos/product_add_rest/', product.toCreateJson());
  }

  Future<void> update(ProductModel product) async {
    await _api.post('ejemplos/product_edit_rest/', product.toUpdateJson());
  }

  Future<void> delete(int id) async {
    await _api.post('ejemplos/product_del_rest/', {'product_id': id});
  }

  List<dynamic> _extractList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      for (final key in ['data', 'results', 'products', 'items']) {
        if (data[key] is List) return data[key] as List;
      }
      final firstList = data.values.firstWhere(
        (v) => v is List,
        orElse: () => const [],
      );
      if (firstList is List) return firstList;
    }
    return const [];
  }
}
