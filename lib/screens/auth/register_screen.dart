import 'package:flutter/material.dart';

import '../../widgets/auth_widgets.dart';
import '../../data/auth_api.dart';
import '../../core/l10n.dart';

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

  bool loading = false;

  void register() async {
    if (loading || !formKey.currentState!.validate()) return;
    setState(() => loading = true);
    String? error;
    try {
      error = await apiRegister(
        name.text.trim(),
        phone.text.trim(),
        password.text,
        confirm.text,
      );
    } catch (e) {
      debugPrint('register error: $e');
      error = 'noServer';
    }
    if (!mounted) return;
    setState(() => loading = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.tr(error ?? 'accountCreated'))),
    );
    if (error == null) Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return authBackground(
      context,
      Form(
        key: formKey,
        child: Column(
          children: [
            Text(
              context.tr('newAccount'),
              style: TextStyle(color: paper, fontSize: 30),
            ),
            SizedBox(height: 24),
            TextFormField(
              controller: name,
              style: TextStyle(color: paper),
              decoration: authField(context.tr('name'), Icons.person),
              validator: (value) {
                if (value!.trim().length < 3) return context.tr('enterName');
                return null;
              },
            ),
            SizedBox(height: 14),
            TextFormField(
              controller: phone,
              keyboardType: TextInputType.phone,
              style: TextStyle(color: paper),
              decoration: authField(context.tr('phone'), Icons.phone),
              validator: (value) {
                if (value!.length != 10 ||
                    !value.startsWith('09') ||
                    int.tryParse(value) == null) {
                  return context.tr('badPhone');
                }
                return null;
              },
            ),
            SizedBox(height: 14),
            TextFormField(
              controller: password,
              obscureText: true,
              style: TextStyle(color: paper),
              decoration: authField(context.tr('password'), Icons.lock),
              validator: (value) {
                if (value!.length < 8) return context.tr('min8');
                return null;
              },
            ),
            SizedBox(height: 14),
            TextFormField(
              controller: confirm,
              obscureText: true,
              style: TextStyle(color: paper),
              decoration: authField(context.tr('confirmPassword'), Icons.lock),
              validator: (value) {
                if (value != password.text) {
                  return context.tr('passwordMismatch');
                }
                return null;
              },
            ),
            SizedBox(height: 24),
            authButton(context.tr('createAccount'), loading, register),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                context.tr('haveAccount'),
                style: TextStyle(color: paper),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
