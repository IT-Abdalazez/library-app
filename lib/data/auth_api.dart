import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/http.dart' as http;

const baseUrl = 'http://127.0.0.1:8000/api';
const storage = FlutterSecureStorage();

Future<bool> apiLogin(String phone, String password) async {
  final res = await http
      .post(
        Uri.parse('$baseUrl/login'),
        headers: {'Accept': 'application/json'},
        body: {'phone': phone, 'password': password},
      )
      .timeout(const Duration(seconds: 10));

  if (res.statusCode == 401) return false;
  if (res.statusCode != 201) throw Exception('HTTP ${res.statusCode}');

  final data = jsonDecode(res.body);
  await storage.write(key: 'token', value: data['Token']);
  return true;
}
