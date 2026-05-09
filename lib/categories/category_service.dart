import '../core/api/api_client.dart';
import 'category_model.dart';

class CategoryService {
  final ApiClient _api;

  CategoryService([ApiClient? api]) : _api = api ?? ApiClient();

  Future<List<CategoryModel>> list() async {
    final data = await _api.get('ejemplos/category_list_rest/');
    final List<dynamic> items = _extractList(data);
    return items
        .whereType<Map<String, dynamic>>()
        .map(CategoryModel.fromJson)
        .toList();
  }

  Future<void> add(CategoryModel category) async {
    await _api.post('ejemplos/category_add_rest/', category.toCreateJson());
  }

  Future<void> update(CategoryModel category) async {
    await _api.post('ejemplos/category_edit_rest/', category.toUpdateJson());
  }

  Future<void> delete(int id) async {
    await _api.post('ejemplos/category_del_rest/', {'category_id': id});
  }

  List<dynamic> _extractList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      for (final key in ['data', 'results', 'categories', 'items']) {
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
