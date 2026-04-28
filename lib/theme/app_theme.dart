import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color yellow = Color(0xFFDFFF00);
  static const Color yellowDim = Color(0xFFB8D400);
  static const Color bg = Color(0xFF111111);
  static const Color bg2 = Color(0xFF1A1A1A);
  static const Color bg3 = Color(0xFF222222);
  static const Color surface = Color(0xFF2A2A2A);
  static const Color border = Color(0x14FFFFFF);
  static const Color muted = Color(0xFF888888);
  static const Color paywallBg = Color(0xFF0E0E00);
}

class AppTheme {
  static ThemeData get darkTheme {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: AppColors.bg,
      primaryColor: AppColors.yellow,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.yellow,
        surface: AppColors.surface,
      ),
      textTheme: GoogleFonts.dmSansTextTheme(ThemeData.dark().textTheme),
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: CupertinoPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
        },
      ),
    );
  }
}
