import 'dart:convert';

import 'package:http/http.dart' as http;

import 'auth_api.dart'; // baseUrl و storage

class ApiException implements Exception {
  final int status;
  final String message;
  ApiException(this.status, this.message);

  @override
  String toString() => 'HTTP $status: $message';
}

Future<dynamic> _send(String method, String path,
    [Map<String, dynamic>? body]) async {
  final token = await storage.read(key: 'token');
  final request = http.Request(method, Uri.parse('$baseUrl$path'));

  request.headers['Accept'] = 'application/json';
  if (token != null) request.headers['Authorization'] = 'Bearer $token';
  if (body != null) {
    request.headers['Content-Type'] = 'application/json';
    request.body = jsonEncode(body);
  }

  final res = await http.Response.fromStream(
    await request.send().timeout(const Duration(seconds: 10)),
  );

  if (res.statusCode >= 200 && res.statusCode < 300) {
    return res.body.isEmpty ? null : jsonDecode(res.body);
  }

  if (res.statusCode == 401) await storage.delete(key: 'token');

  String message = res.body;
  try {
    message = jsonDecode(res.body)['message'] ?? res.body;
  } catch (_) {}
  throw ApiException(res.statusCode, message);
}

Future<dynamic> apiGet(String path) => _send('GET', path);
Future<dynamic> apiPost(String path, Map<String, dynamic> body) =>
    _send('POST', path, body);
Future<dynamic> apiPatch(String path, Map<String, dynamic> body) =>
    _send('PATCH', path, body);