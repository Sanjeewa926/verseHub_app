import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'package:versehub_new/auth/auth_wrapper.dart';
import 'package:versehub_new/theme/theme_provider.dart';
import 'package:versehub_new/screens/home_screen.dart';
import 'package:versehub_new/screens/login_screen.dart';
import 'dart:developer';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
    }
  } catch (e) {
    log("Firebase already initialized: $e");
  }

  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeNotifier(),
      child: const VerseHubApp(),
    ),
  );
}



class VerseHubApp extends StatelessWidget {
  const VerseHubApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeNotifier = Provider.of<ThemeNotifier>(context);

    return ThemeSwitcher(
      themeNotifier: themeNotifier,
      child: MaterialApp(
        title: 'VerseHub',
        debugShowCheckedModeBanner: false,
        theme: themeNotifier.isDark ? ThemeData.dark() : ThemeData.light(),
        home: const AuthWrapper(),
        routes: {
          '/home': (_) => const HomeScreen(),
          '/login': (_) => const LoginScreen(),
        },
      ),
    );
  }
}
