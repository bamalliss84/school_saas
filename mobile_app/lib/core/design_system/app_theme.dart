import 'package:flutter/material.dart';
import '../preferences/font_preferences.dart';
import 'role_visual_tokens.dart';
import 'tokens.dart';

ThemeData buildAppTheme(AppFont font, {AppVisualRole? role}) {
  final accent =
      role == null ? AppColors.primary : RoleVisualTokens.accent(role);
  final scheme = ColorScheme.fromSeed(
    seedColor: accent,
    brightness: Brightness.light,
    surface: AppColors.surface,
    error: AppColors.error,
  ).copyWith(primary: accent, onPrimary: Colors.white);
  final base = ThemeData(colorScheme: scheme, useMaterial3: true);
  final textTheme = base.textTheme.apply(
    fontFamily: font.family,
    bodyColor: AppColors.textPrimary,
    displayColor: AppColors.textPrimary,
  );
  return base.copyWith(
    scaffoldBackgroundColor: AppColors.background,
    textTheme: textTheme.copyWith(
      headlineLarge: textTheme.headlineLarge
          ?.copyWith(fontSize: 28, fontWeight: FontWeight.w600, height: 1.35),
      headlineMedium: textTheme.headlineMedium
          ?.copyWith(fontSize: 22, fontWeight: FontWeight.w600, height: 1.4),
      titleLarge: textTheme.titleLarge
          ?.copyWith(fontSize: 18, fontWeight: FontWeight.w600),
      titleMedium: textTheme.titleMedium
          ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
      bodyLarge: textTheme.bodyLarge?.copyWith(fontSize: 16, height: 1.6),
      bodyMedium: textTheme.bodyMedium?.copyWith(fontSize: 15, height: 1.6),
      labelLarge: textTheme.labelLarge
          ?.copyWith(fontSize: 15, fontWeight: FontWeight.w600),
      bodySmall: textTheme.bodySmall
          ?.copyWith(fontSize: 13, color: AppColors.textSecondary),
    ),
    cardTheme: const CardTheme(
        color: AppColors.surface, elevation: 0, margin: EdgeInsets.zero),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.surface,
      border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.chip)),
    ),
  );
}
