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
Future<String?> apiRegister(
    String name, String phone, String password, String confirm) async {
  final res = await http.post(
    Uri.parse('$baseUrl/register'),
    headers: {'Accept': 'application/json'},
    body: {
      'name': name,
      'phone': phone,
      'password': password,
      'password_confirmation': confirm,
    },
  ).timeout(const Duration(seconds: 10));

  if (res.statusCode == 201) return null;
  if (res.statusCode == 422) {
    final errors = jsonDecode(res.body)['errors'];
    if (errors['phone'] != null) return 'رقم الموبايل مستخدم أو غير صحيح';
    return 'تأكد من البيانات';
  }
  throw Exception('HTTP ${res.statusCode}');
}

Future<void> apiLogout() async {
  final token = await storage.read(key: 'token');
  try {
    if (token != null) {
      await http.post(
        Uri.parse('$baseUrl/logout'),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      ).timeout(const Duration(seconds: 10));
    }
  } finally {
    await storage.delete(key: 'token');
  }
}