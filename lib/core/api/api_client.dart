import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiException implements Exception {
  final String message;
  final int? statusCode;
  ApiException(this.message, {this.statusCode});

  @override
  String toString() => message;
}

class ApiClient {
  static const String _host = '143.198.118.203';
  static const int _port = 8100;
  static const String _user = 'test';
  static const String _pass = 'test2023';

  static const Duration _timeout = Duration(seconds: 20);

  String get _basicAuth =>
      'Basic ${base64Encode(utf8.encode('$_user:$_pass'))}';

  Map<String, String> get _headers => {
        'Authorization': _basicAuth,
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      };

  Uri _uri(String path) => Uri(
        scheme: 'http',
        host: _host,
        port: _port,
        path: path,
      );

  Future<dynamic> get(String path) async {
    try {
      final response =
          await http.get(_uri(path), headers: _headers).timeout(_timeout);
      return _decode(response);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Error de conexión: $e');
    }
  }

  Future<dynamic> post(String path, Map<String, dynamic> body) async {
    try {
      final response = await http
          .post(_uri(path), headers: _headers, body: jsonEncode(body))
          .timeout(_timeout);
      return _decode(response);
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Error de conexión: $e');
    }
  }

  dynamic _decode(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ApiException(
        'Error ${response.statusCode}: ${response.reasonPhrase ?? "petición fallida"}',
        statusCode: response.statusCode,
      );
    }
    if (response.body.isEmpty) return null;
    try {
      return jsonDecode(response.body);
    } catch (_) {
      throw ApiException('Respuesta inválida del servidor');
    }
  }
}
