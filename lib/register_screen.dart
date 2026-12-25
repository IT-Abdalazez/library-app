import 'package:flutter/material.dart';

import 'auth_widgets.dart';
import 'verify_screen.dart';

class RegisterScreen extends StatefulWidget {
  RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => RegisterScreenState();
}

class RegisterScreenState extends State<RegisterScreen> {
  final formKey = GlobalKey<FormState>();
  final name = TextEditingController();
  final phone = TextEditingController();
  final password = TextEditingController();
  final confirm = TextEditingController();

  void register() {
    if (!formKey.currentState!.validate()) return;
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => VerifyScreen(phone: phone.text)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return authBackground(
      context,
      Form(
        key: formKey,
        child: Column(
          children: [
            Text('حساب جديد', style: TextStyle(color: paper, fontSize: 30)),
            SizedBox(height: 24),
            TextFormField(
              controller: name,
              style: TextStyle(color: paper),
              decoration: authField('الاسم', Icons.person),
              validator: (value) {
                if (value!.trim().length < 3) return 'اكتب اسمك';
              },
            ),
            SizedBox(height: 14),
            TextFormField(
              controller: phone,
              keyboardType: TextInputType.phone,
              style: TextStyle(color: paper),
              decoration: authField('رقم الموبايل', Icons.phone),
              validator: (value) {
                if (value!.length != 10 || !value.startsWith('09')) {
                  return 'رقم الموبايل غير صحيح';
                }
              },
            ),
            SizedBox(height: 14),
            TextFormField(
              controller: password,
              obscureText: true,
              style: TextStyle(color: paper),
              decoration: authField('كلمة السر', Icons.lock),
              validator: (value) {
                if (value!.length < 8) return '8 محارف على الأقل';
              },
            ),
            SizedBox(height: 14),
            TextFormField(
              controller: confirm,
              obscureText: true,
              style: TextStyle(color: paper),
              decoration: authField('تأكيد كلمة السر', Icons.lock),
              validator: (value) {
                if (value != password) return 'كلمتا السر غير متطابقتين';
              },
            ),
            SizedBox(height: 24),
            authButton('إنشاء حساب', false, register),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                'عندك حساب؟ سجّل دخولك',
                style: TextStyle(color: paper),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
