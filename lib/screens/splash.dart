import 'package:flutter/material.dart';
import '../core/app_state.dart';
import '../core/l10n.dart';
import '../core/theme.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashState();
}

class _SplashState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    // TODO(auth): check the saved token and go to login if missing.
    await Future.wait([
      appState.loadFavorites().catchError((_) {}),
      Future.delayed(const Duration(seconds: 1)),
    ]);
   final prefs = await SharedPreferences.getInstance();
final loggedIn = prefs.getBool('loggedIn') ?? false;
if (mounted) {
  Navigator.pushReplacementNamed(context, loggedIn ? '/home' : '/login');
}
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: AppColors.primary,
        body: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Icon(Icons.menu_book, size: 88, color: AppColors.accent),
            const SizedBox(height: 16),
            Text(context.tr('app'), style: const TextStyle(fontSize: 30, color: Colors.white)),
          ]),
        ),
      );
}
