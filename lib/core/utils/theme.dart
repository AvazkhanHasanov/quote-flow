import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'colors.dart';

abstract class AppTheme {
  static TextTheme _textTheme(Color baseColor) => TextTheme(
    // Fraunces — display/headings
    displayLarge: GoogleFonts.fraunces(
      fontSize: 48,
      fontWeight: FontWeight.w700,
      color: baseColor,
      height: 1.1,
    ),
    displayMedium: GoogleFonts.fraunces(
      fontSize: 36,
      fontWeight: FontWeight.w600,
      color: baseColor,
      height: 1.2,
    ),
    headlineLarge: GoogleFonts.fraunces(
      fontSize: 28,
      fontWeight: FontWeight.w600,
      color: baseColor,
      height: 1.25,
    ),
    headlineMedium: GoogleFonts.fraunces(
      fontSize: 22,
      fontWeight: FontWeight.w500,
      color: baseColor,
      height: 1.3,
    ),

    // Inter — body/UI
    titleLarge: GoogleFonts.inter(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      color: baseColor,
    ),
    titleMedium: GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      color: baseColor,
    ),
    bodyLarge: GoogleFonts.inter(
      fontSize: 16,
      fontWeight: FontWeight.w400,
      color: baseColor,
      height: 1.6,
    ),
    bodyMedium: GoogleFonts.inter(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: baseColor,
      height: 1.5,
    ),
    labelLarge: GoogleFonts.inter(
      fontSize: 13,
      fontWeight: FontWeight.w600,
      color: baseColor,
      letterSpacing: 0.5,
    ),
    labelSmall: GoogleFonts.inter(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      color: baseColor,
      letterSpacing: 0.8,
    ),
  );

  static ThemeData get lightTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.backgroundLight,
    textTheme: _textTheme(AppColors.foregroundLight),
    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryLight,
      onPrimary: AppColors.primaryForegroundLight,
      secondary: AppColors.secondaryLight,
      onSecondary: AppColors.secondaryForegroundLight,
      surface: AppColors.cardLight,
      onSurface: AppColors.foregroundLight,
      error: AppColors.destructiveLight,
      outline: AppColors.borderLight,
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardLight,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusLg),
      ),
    ),
    dividerColor: AppColors.borderLight,
    iconTheme: const IconThemeData(color: AppColors.mutedForegroundLight),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.cardLight,
      indicatorColor: AppColors.accentLight.withValues(alpha: 0.15),
      labelTextStyle: WidgetStateProperty.all(
        GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500),
      ),
    ),
  );

  static ThemeData get darkTheme => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.backgroundDark,
    textTheme: _textTheme(AppColors.foregroundDark),
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primaryDark,
      onPrimary: AppColors.primaryForegroundDark,
      secondary: AppColors.secondaryDark,
      onSecondary: AppColors.secondaryForegroundDark,
      surface: AppColors.cardDark,
      onSurface: AppColors.foregroundDark,
      outline: AppColors.borderDark,
    ),
    cardTheme: CardThemeData(
      color: AppColors.cardDark,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppColors.radiusLg),
      ),
    ),
    dividerColor: AppColors.borderDark,
    iconTheme: const IconThemeData(color: AppColors.mutedForegroundDark),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.cardDark,
      indicatorColor: AppColors.accentDark.withValues(alpha: 0.2),
      labelTextStyle: WidgetStateProperty.all(
        GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500),
      ),
    ),
  );
}