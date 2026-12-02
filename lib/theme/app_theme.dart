import 'package:flutter/material.dart';

/// Colores de la marca. Úsalos en vez de escribir `Color(0xFF...)` a mano.
class AppColors {
  AppColors._();

  static const Color morado = Color(0xFF4B0082);
  static const Color azulOscuro = Color(0xFF1E1E58);
  static const Color textoSecundario = Color(0xFF6B6890);
  static const Color gris = Color(0xFF928EB9);
  static const Color borde = Color(0xFFE6E4F5);
  static const Color fondo = Color(0xFFF4F6FB);
  static const Color fondoClaro = Color(0xFFF8F7FC);
  static const Color error = Color(0xFFD64545);
  static const Color rojoAccion = Color(0xFF9B1C1C);
}

/// Tema único de toda la app (colores, tipografía y estilos de componentes).
class AppTheme {
  AppTheme._();

  static const double _radio = 10;

  static OutlineInputBorder _borde(Color color) => OutlineInputBorder(
    borderRadius: BorderRadius.circular(_radio),
    borderSide: BorderSide(color: color),
  );

  static ThemeData get claro {
    final esquema = ColorScheme.fromSeed(
      seedColor: AppColors.morado,
      primary: AppColors.morado,
      error: AppColors.error,
      surface: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: esquema,
      scaffoldBackgroundColor: AppColors.fondo,
      textTheme: ThemeData.light().textTheme.apply(
        bodyColor: AppColors.azulOscuro,
        displayColor: AppColors.azulOscuro,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.fondo,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColors.azulOscuro),
        titleTextStyle: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.azulOscuro,
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.morado,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_radio),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(_radio),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        hintStyle: const TextStyle(fontSize: 14, color: AppColors.gris),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        border: _borde(AppColors.borde),
        enabledBorder: _borde(AppColors.borde),
        focusedBorder: _borde(AppColors.morado),
        errorBorder: _borde(AppColors.error),
        focusedErrorBorder: _borde(AppColors.error),
        errorStyle: const TextStyle(fontSize: 12, color: AppColors.error),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.azulOscuro,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(_radio),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.morado,
      ),
    );
  }
}
