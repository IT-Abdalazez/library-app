import 'package:flutter/material.dart';

import '../../data/auth_api.dart';
import '../../widgets/auth_widgets.dart';
import 'register_screen.dart';
import '../../core/l10n.dart';
import '../../core/app_state.dart';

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
      if (!ok) error = 'wrongLogin';
    } catch (e) {
      debugPrint('login error: $e');
      error = 'noServer';
    }
    if (!mounted) return;
    setState(() => loading = false);
    if (error != null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(context.tr(error))));
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('loggedIn', true);
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = appState.locale.languageCode == 'ar';
    return Stack(
      children: [
        buildForm(context),
        Positioned(
          top: MediaQuery.of(context).padding.top + 8,
          right: 16,
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              foregroundColor: paper,
              side: BorderSide(color: paper),
            ),
            onPressed: () => appState.setLanguage(isArabic ? 'en' : 'ar'),
            child: Text(isArabic ? 'English' : 'عربي'),
          ),
        ),
      ],
    );
  }

  Widget buildForm(BuildContext context) {
    return authBackground(
      context,
      Form(
        key: formKey,
        child: Column(
          children: [
            Text(
              context.tr('welcomeBack'),
              style: TextStyle(color: paper, fontSize: 30),
            ),
            SizedBox(height: 24),
            TextFormField(
              controller: phone,
              keyboardType: TextInputType.phone,
              style: TextStyle(color: paper),
              decoration: authField(context.tr('phone'), Icons.phone),
              validator: (value) {
                if (value!.length != 10 ||
                    !value.startsWith('09') ||
                    int.tryParse(value) == null) {
                  return context.tr('phoneStart09');
                }
                return null;
              },
            ),
            SizedBox(height: 15),
            TextFormField(
              controller: password,
              obscureText: hidden,
              style: TextStyle(color: paper),
              decoration: authField(context.tr('password'), Icons.lock)
                  .copyWith(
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
                if (value!.length < 8) return context.tr('min8');
                return null;
              },
            ),
            SizedBox(height: 24),
            authButton(context.tr('login'), loading, login),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => RegisterScreen()),
                );
              },
              child: Text(
                context.tr('noAccount'),
                style: TextStyle(color: paper),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
