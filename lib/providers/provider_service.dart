import '../core/api/api_client.dart';
import 'provider_model.dart';

class ProviderService {
  final ApiClient _api;

  ProviderService([ApiClient? api]) : _api = api ?? ApiClient();

  Future<List<ProviderModel>> list() async {
    final data = await _api.get('ejemplos/provider_list_rest/');
    final List<dynamic> items = _extractList(data);
    return items
        .whereType<Map<String, dynamic>>()
        .map(ProviderModel.fromJson)
        .toList();
  }

  Future<void> add(ProviderModel provider) async {
    await _api.post('ejemplos/provider_add_rest/', provider.toCreateJson());
  }

  Future<void> update(ProviderModel provider) async {
    await _api.post('ejemplos/provider_edit_rest/', provider.toUpdateJson());
  }

  Future<void> delete(int id) async {
    await _api.post('ejemplos/provider_del_rest/', {'provider_id': id});
  }

  List<dynamic> _extractList(dynamic data) {
    if (data is List) return data;
    if (data is Map) {
      for (final key in ['data', 'results', 'providers', 'items']) {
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
