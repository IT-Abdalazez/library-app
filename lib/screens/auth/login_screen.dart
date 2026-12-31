import 'package:flutter/material.dart';

import '../../data/auth_api.dart';
import '../../widgets/auth_widgets.dart';
import 'register_screen.dart';

import 'package:shared_preferences/shared_preferences.dart';

class LoginScreen extends StatefulWidget {
  LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final phone = TextEditingController();
  final password = TextEditingController();
  bool hidden = true;
  bool loading = false;

  void login() async {
    if (!formKey.currentState!.validate()) return;
    setState(() => loading = true);
    String? error;
    try {
      final ok = await apiLogin(phone.text.trim(), password.text);
      if (!ok) error = 'الرقم أو كلمة السر غلط';
    } catch (e) {
      debugPrint('login error: $e');
      error = 'ما قدرنا نتصل بالسيرفر';
    }
    if (!mounted) return;
    setState(() => loading = false);
    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(error)));
      return;
    }
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    return authBackground(
      context,
      Form(
        key: formKey,
        child: Column(
          children: [
            Text('أهلاً بعودتك', style: TextStyle(color: paper, fontSize: 30)),
            SizedBox(height: 24),
            TextFormField(
              controller: phone,
              keyboardType: TextInputType.phone,
              style: TextStyle(color: paper),
              decoration: authField('رقم الموبايل', Icons.phone),
              validator: (value) {
                if (value!.length != 10 ||
                    !value.startsWith('09') ||
                    int.tryParse(value) == null) {
                  return 'ادخل رقم موبايل يبدأ ب 09';
                }
                return null;
              },
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: password,
              obscureText: hidden,
              style: TextStyle(color: paper),
              decoration: authField('كلمة السر', Icons.lock).copyWith(
                suffixIcon: IconButton(
                  icon: Icon(
                    hidden ? Icons.visibility : Icons.visibility_off,
                    color: paper,
                  ),
                  onPressed: () {
                    setState(() {
                      hidden = !hidden;
                    });
                  },
                ),
              ),
              validator: (value) {
                if (value!.length < 8) return '8 محارف على الأقل';
                return null;
              },
            ),
            SizedBox(height: 24),
            authButton('تسجيل الدخول', loading, login),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RegisterScreen()),
                );
              },
              child: Text(
                'ما عندك حساب؟ أنشئ حساب',
                style: TextStyle(color: paper),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
