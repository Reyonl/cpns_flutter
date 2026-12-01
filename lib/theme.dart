import 'package:flutter/material.dart';

/// Tema aplikasi: biru navy (ASN) + aksen amber.
class AppTheme {
  AppTheme._();

  static const Color primary = Color(0xFF11407F);
  static const Color primaryLight = Color(0xFF2C63B8);
  static const Color accent = Color(0xFFF2A93B);
  static const Color success = Color(0xFF1B8A5A);
  static const Color danger = Color(0xFFC0392B);
  static const Color bg = Color(0xFFF6F7FB);

  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: primary,
      primary: primary,
      secondary: accent,
      surface: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: bg,
      fontFamily: 'Segoe UI',
      appBarTheme: const AppBarTheme(
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          color: Color(0xFF12203A),
          fontSize: 20,
          fontWeight: FontWeight.w700,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFE6EAF2)),
        ),
        margin: EdgeInsets.zero,
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: primary,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          foregroundColor: primary,
          side: const BorderSide(color: Color(0xFFCBD6E8)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// Warna per kategori tes.
  static Color categoryColor(String category) => switch (category) {
        'TIU' => const Color(0xFF2C63B8),
        'TWK' => const Color(0xFF7A3FC0),
        'TKP' => const Color(0xFF0E8F7E),
        _ => primary,
      };

  static String categoryName(String category) => switch (category) {
        'TIU' => 'Tes Intelegensia Umum',
        'TWK' => 'Tes Wawasan Kebangsaan',
        'TKP' => 'Tes Karakteristik Pribadi',
        _ => 'Campuran',
      };

  static String difficultyLabel(String difficulty) => switch (difficulty) {
        'mudah' => 'Mudah',
        'sulit' => 'Sulit',
        _ => 'Sedang',
      };

  static Color difficultyColor(String difficulty) => switch (difficulty) {
        'mudah' => success,
        'sulit' => danger,
        _ => accent,
      };
}
