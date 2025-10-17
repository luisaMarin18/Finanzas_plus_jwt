import 'dart:convert';
import 'package:finanzas_plus_jwt/config.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  final String baseUrl;
  ApiClient({this.baseUrl = Config.apiUrl});

  Uri _uri(String path) {
    final p = path.startsWith('/') ? path : '/$path';
    return Uri.parse('$baseUrl$p');
  }

  Future<http.Response> post(
    String path, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) {
    return http.post(
      _uri(path),
      headers: {
        'Content-Type': 'application/json',
        if (headers != null) ...headers,
      },
      body: body != null ? jsonEncode(body) : null,
    );
  }

  Future<http.Response> get(String path, {Map<String, String>? headers}) {
    return http.get(_uri(path), headers: headers);
  }

  Future<http.Response> put(
    String path, {
    Map<String, dynamic>? body,
    Map<String, String>? headers,
  }) {
    return http.put(
      _uri(path),
      headers: {
        'Content-Type': 'application/json',
        if (headers != null) ...headers,
      },
      body: body != null ? jsonEncode(body) : null,
    );
  }
}
