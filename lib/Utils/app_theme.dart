import 'package:flutter/material.dart';

/// 全局主题配色（Session 4 指定）。
class AppTheme {
  const AppTheme._();

  static const Color primary = Color(0xFF025928);
  static const Color secondary = Color(0xFFF25D27);
  static const Color tertiary = Color(0xFFD9653B);
  static const Color surface = Color(0xFFF2B29B);
  static const Color scaffoldBackground = Color(0xFFF2F2F2);

  // 兼容旧遗留文件（lib/Component/student_card.dart 等）仍引用的颜色常量。
  static const Color ink = Color(0xFF2B2B2B);
  static const Color muted = Color(0xFF6B6B6B);
  static const Color accent = Color(0xFFE8833A);
  static const Color pass = Color(0xFF2E9E5B);
  static const Color fail = Color(0xFFD9534F);
  static const Color border = Color(0xFFEDE3DA);

  static const double radius = 14;

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: primary,
          primary: primary,
          secondary: secondary,
          tertiary: tertiary,
          surface: surface,
        ),
        scaffoldBackgroundColor: scaffoldBackground,
        appBarTheme: const AppBarTheme(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: surface,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radius),
          ),
        ),
        filledButtonTheme: FilledButtonThemeData(
          style: FilledButton.styleFrom(
            backgroundColor: primary,
            foregroundColor: Colors.white,
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: primary,
            side: const BorderSide(color: primary),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(foregroundColor: primary),
        ),
      );
}
