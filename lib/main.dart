import 'package:flutter/material.dart';
import 'package:truthforge/screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  print('🚀 TruthForge App Starting...');
  runApp(const TruthForgeApp());
}

class TruthForgeApp extends StatelessWidget {
  const TruthForgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TruthForge',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00FF88), // Truth green
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
        textTheme: const TextTheme(
          headlineSmall: TextStyle(fontWeight: FontWeight.w600),
          titleLarge: TextStyle(fontWeight: FontWeight.w500),
          bodyLarge: TextStyle(fontSize: 16, height: 1.5),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}
