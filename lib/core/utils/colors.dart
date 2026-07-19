import 'package:flutter/material.dart';

/// QuoteFlow AppColors
/// Lovable styles.css dan o'girilgan (OKLCH → HEX)
 class AppColors {
  // ─── Light Theme ───────────────────────────────────────────

  /// oklch(0.985 0.012 80) → warm white
  static const Color backgroundLight = Color(0xFFFAF8F3);

  /// oklch(0.18 0.02 50) → dark brown
  static const Color foregroundLight = Color(0xFF2A2218);

  /// oklch(1 0 0)
  static const Color cardLight = Color(0xFFFFFFFF);

  /// oklch(0.32 0.04 50) → deep warm brown
  static const Color primaryLight = Color(0xFF4A3728);

  /// oklch(0.98 0.01 80) → near white
  static const Color primaryForegroundLight = Color(0xFFFAF9F6);

  /// oklch(0.95 0.02 80) → light cream
  static const Color secondaryLight = Color(0xFFF2EDE4);

  /// oklch(0.25 0.03 50)
  static const Color secondaryForegroundLight = Color(0xFF3D2E22);

  /// oklch(0.94 0.015 80)
  static const Color mutedLight = Color(0xFFEDE8DF);

  /// oklch(0.48 0.02 60)
  static const Color mutedForegroundLight = Color(0xFF7A6E62);

  /// oklch(0.78 0.16 60) → warm amber/orange accent
  static const Color accentLight = Color(0xFFD4873A);

  /// oklch(0.2 0.04 50)
  static const Color accentForegroundLight = Color(0xFF2F2018);

  /// oklch(0.6 0.22 25) → red destructive
  static const Color destructiveLight = Color(0xFFBF3B2A);

  /// oklch(0.9 0.015 80)
  static const Color borderLight = Color(0xFFE5DFD6);

  // ─── Dark Theme ────────────────────────────────────────────

  /// oklch(0.16 0.02 60)
  static const Color backgroundDark = Color(0xFF1F1A14);

  /// oklch(0.96 0.01 80)
  static const Color foregroundDark = Color(0xFFF5F2ED);

  /// oklch(0.22 0.025 60)
  static const Color cardDark = Color(0xFF2B2419);

  /// oklch(0.85 0.14 70) → golden
  static const Color primaryDark = Color(0xFFE8B86D);

  /// oklch(0.18 0.03 50)
  static const Color primaryForegroundDark = Color(0xFF251C12);

  /// oklch(0.28 0.03 60)
  static const Color secondaryDark = Color(0xFF3A3025);

  /// oklch(0.96 0.01 80)
  static const Color secondaryForegroundDark = Color(0xFFF5F2ED);

  /// oklch(0.25 0.025 60)
  static const Color mutedDark = Color(0xFF322A1F);

  /// oklch(0.7 0.02 70)
  static const Color mutedForegroundDark = Color(0xFFAFA89F);

  /// oklch(0.78 0.16 60) → same accent both themes
  static const Color accentDark = Color(0xFFD4873A);

  /// oklch(0.3 0.03 60)
  static const Color borderDark = Color(0xFF3F3428);

  // ─── Gradients ─────────────────────────────────────────────

  /// gradient-sunset: oklch(0.78 0.16 60) → oklch(0.65 0.22 25)
  static const LinearGradient gradientSunset = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFD4873A), Color(0xFFB03A20)],
  );

  /// gradient-ocean: oklch(0.7 0.13 220) → oklch(0.45 0.15 280)
  static const LinearGradient gradientOcean = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF4A8FBF), Color(0xFF3A2E8F)],
  );

  /// gradient-forest: oklch(0.72 0.14 160) → oklch(0.4 0.1 200)
  static const LinearGradient gradientForest = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF3DAF7A), Color(0xFF1F5C6B)],
  );

  /// gradient-rose: oklch(0.82 0.11 20) → oklch(0.55 0.2 350)
  static const LinearGradient gradientRose = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE8896A), Color(0xFFA8277A)],
  );

  /// gradient-night: oklch(0.35 0.06 280) → oklch(0.2 0.04 260)
  static const LinearGradient gradientNight = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF3B2F6E), Color(0xFF1A1840)],
  );

  /// gradient-daily (light): oklch(0.32 0.04 50) → oklch(0.42 0.08 40) → oklch(0.55 0.14 50)
  static const LinearGradient gradientDailyLight = LinearGradient(
    begin: Alignment(-0.8, -1),
    end: Alignment(0.8, 1),
    colors: [Color(0xFF4A3728), Color(0xFF6B4A2E), Color(0xFF8B6035)],
    stops: [0.0, 0.6, 1.0],
  );

  /// gradient-daily (dark): slightly lighter version
  static const LinearGradient gradientDailyDark = LinearGradient(
    begin: Alignment(-0.8, -1),
    end: Alignment(0.8, 1),
    colors: [Color(0xFF3D2E1A), Color(0xFF5C4225), Color(0xFF7A5830)],
    stops: [0.0, 0.6, 1.0],
  );

  // ─── Quote card gradients (har bir card uchun) ─────────────

  /// Barcha quote card gradient'lari
  static const List<LinearGradient> quoteCardGradients = [
    gradientSunset,
    gradientOcean,
    gradientForest,
    gradientRose,
    gradientNight,
  ];

  // ─── Shadows ───────────────────────────────────────────────

  /// shadow-soft (light)
  static List<BoxShadow> shadowSoftLight = [
    BoxShadow(
      color: const Color(0xFF2F2018).withValues(alpha: 0.18),
      blurRadius: 30,
      spreadRadius: -12,
      offset: const Offset(0, 10),
    ),
  ];

  /// shadow-soft (dark)
  static List<BoxShadow> shadowSoftDark = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.5),
      blurRadius: 30,
      spreadRadius: -12,
      offset: const Offset(0, 10),
    ),
  ];

  /// shadow-card (light)
  static List<BoxShadow> shadowCardLight = [
    BoxShadow(
      color: const Color(0xFF2F2018).withValues(alpha: 0.12),
      blurRadius: 16,
      spreadRadius: -6,
      offset: const Offset(0, 4),
    ),
  ];

  /// shadow-card (dark)
  static List<BoxShadow> shadowCardDark = [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.4),
      blurRadius: 16,
      spreadRadius: -6,
      offset: const Offset(0, 4),
    ),
  ];

  // ─── Border Radius ─────────────────────────────────────────
  // --radius: 1rem = 16px

  /// radius-sm: 12px
  static const double radiusSm = 12;

  /// radius-md: 14px
  static const double radiusMd = 14;

  /// radius-lg: 16px (base)
  static const double radiusLg = 16;

  /// radius-xl: 20px
  static const double radiusXl = 20;

  /// radius-2xl: 24px
  static const double radius2xl = 24;

  /// radius-3xl: 28px
  static const double radius3xl = 28;
}