import 'package:flutter/material.dart';

/// Authentic, flat GimBooks color palette with zero gradients or M3 seed tints.
abstract final class AppColors {
  // Brand Gold
  static const Color primaryGold = Color(0xFFEBC737);
  static const Color primaryGoldDark = Color(0xFFD6B229);
  static const Color softGoldFill = Color(0xFFFDF5D3);
  static const Color softGoldTint = Color(0xFFF6ECC4);

  // Brand Indigo Accent (active tabs, filter pills, links, focused outlines)
  static const Color indigo = Color(0xFF2F36A8);
  static const Color indigoSoft = Color(0xFFECEEFD);

  // Neutrals & Surfaces
  static const Color scaffoldBg = Color(0xFFF3F4F6);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color surfaceMuted = Color(0xFFF8F9FA);
  static const Color chipBg = Color(0xFFE3E5E8);
  static const Color border = Color(0xFFE3E6EC);
  static const Color divider = Color(0xFFECEEF2);

  // Typography
  static const Color textPrimary = Color(0xFF1A1D23);
  static const Color textSecondary = Color(0xFF5D6573);
  static const Color textMuted = Color(0xFF8A92A0);

  // Semantic Flat Accents
  static const Color badgeRed = Color(0xFFD9383A);
  static const Color successGreen = Color(0xFF1B8A4B);
  static const Color successGreenBg = Color(0xFFE6F4EC);
  static const Color warningAmber = Color(0xFFD98218);
  static const Color warningAmberBg = Color(0xFFFEF3E2);
  static const Color infoBlue = Color(0xFF1E6CE0);
  static const Color infoBlueBg = Color(0xFFE9F1FD);
  static const Color teal = Color(0xFF0E8A8D);
  static const Color tealBg = Color(0xFFE4F4F4);
  static const Color purple = Color(0xFF6B46C1);
  static const Color purpleBg = Color(0xFFF2EEFC);
  static const Color brown = Color(0xFF6D4C41);
  static const Color brownBg = Color(0xFFEFEBE9);
  static const Color pink = Color(0xFFD83B6D);
  static const Color pinkBg = Color(0xFFFCEBF0);
  static const Color slate = Color(0xFF2B4C65);
  static const Color slateBg = Color(0xFFE9EFF4);
}

abstract final class AppTheme {
  static ThemeData light() {
    const colorScheme = ColorScheme.light(
      primary: AppColors.primaryGold,
      onPrimary: AppColors.textPrimary,
      secondary: AppColors.indigo,
      onSecondary: Colors.white,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
      error: AppColors.badgeRed,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.scaffoldBg,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primaryGold,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        titleTextStyle: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        iconTheme: IconThemeData(color: AppColors.textPrimary),
      ),
      cardTheme: CardThemeData(
        color: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
          side: const BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: AppColors.divider,
        thickness: 1,
        space: 1,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 15),
        labelStyle: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
        floatingLabelStyle: const TextStyle(
          color: AppColors.indigo,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.indigo, width: 1.5),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: AppColors.border, width: 1),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryGold,
          foregroundColor: AppColors.textPrimary,
          elevation: 0,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: AppColors.surface,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
