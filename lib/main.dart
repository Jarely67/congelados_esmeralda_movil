import 'package:flutter/material.dart';
import 'package:congelados_esmeralda_movil/screens/splash_screen.dart';
import 'package:congelados_esmeralda_movil/theme/app_theme.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Congelados Esmeralda',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.claro,
      home: const SplashScreen(),
    );
  }
}
