import 'package:flutter/material.dart';

/// Utils 层：纯常量与纯函数，不依赖任何业务对象。
/// 颜色、间距、格式化都放这里，避免同一个色值散落在各个 Page 里。
class AppTheme {
  const AppTheme._();

  static const Color ink = Color(0xFF2B2B2B);
  static const Color muted = Color(0xFF6B6B6B);
  static const Color accent = Color(0xFFE8833A);
  static const Color pass = Color(0xFF2E9E5B);
  static const Color fail = Color(0xFFD9534F);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFFDF6F0);
  static const Color border = Color(0xFFEDE3DA);

  static const double radius = 14;

  static ThemeData get light => ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: accent,
          surface: background,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: background,
          foregroundColor: ink,
          elevation: 0,
          centerTitle: false,
        ),
      );
}
