import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'core/app_state.dart';
import 'core/theme.dart';
import 'screens/auth/login_screen.dart';
import 'screens/shell.dart';
import 'screens/splash.dart';

void main() => runApp(const LibraryApp());

class LibraryApp extends StatelessWidget {
  const LibraryApp({super.key});
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: appState,
    builder: (context, _) => MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      locale: appState.locale, // RTL/LTR follows the locale automatically
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      routes: {
        '/': (_) => const SplashScreen(),
        '/login': (context) => LoginScreen(),
        '/home': (_) => const Shell(),
      },
    ),
  );
}
