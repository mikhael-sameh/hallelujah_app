import 'package:flutter/material.dart';

/// Hallelujah app color palette derived from the design system.
///
/// Primary: #09BF5D  —  vibrant green
/// Secondary: #498455  —  muted forest green
/// Tertiary: #FFAB7F  —  warm peach/coral
/// Neutral: #717970  —  grey-green
abstract final class AppColors {
  // ─── Primary ───────────────────────────────────────────────
  static const Color primary = Color(0xFF09BF5D);
  static const Color primaryDark = Color(0xFF006D32);
  static const Color primaryLight = Color(0xFF3DD973);
  static const Color primaryContainer = Color(0xFF3DD973);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color onPrimaryContainer = Color(0xFF005A28);

  // ─── Secondary ─────────────────────────────────────────────
  static const Color secondary = Color(0xFF498455);
  static const Color secondaryDark = Color(0xFF2F6A3E);
  static const Color secondaryLight = Color(0xFF97D59F);
  static const Color secondaryContainer = Color(0xFFAFEFB7);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color onSecondaryContainer = Color(0xFF346E42);

  // ─── Tertiary ──────────────────────────────────────────────
  static const Color tertiary = Color(0xFFFFAB7F);
  static const Color tertiaryDark = Color(0xFF655D58);
  static const Color tertiaryContainer = Color(0xFFC8BDB8);
  static const Color onTertiary = Color(0xFFFFFFFF);

  // ─── Neutral ───────────────────────────────────────────────
  static const Color neutral = Color(0xFF717970);
  static const Color neutralLight = Color(0xFFBBCBBA);

  // ─── Surfaces ──────────────────────────────────────────────
  static const Color surface = Color(0xFFF9F9F9);
  static const Color surfaceVariant = Color(0xFFE2E2E2);
  static const Color surfaceContainerLow = Color(0xFFF3F3F3);
  static const Color surfaceContainer = Color(0xFFEEEEEE);
  static const Color surfaceContainerHigh = Color(0xFFE8E8E8);
  static const Color onSurface = Color(0xFF1A1C1C);
  static const Color onSurfaceVariant = Color(0xFF3D4A3D);
  static const Color outline = Color(0xFF6C7B6C);
  static const Color outlineVariant = Color(0xFFBBCBBA);

  // ─── Error ─────────────────────────────────────────────────
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color onErrorContainer = Color(0xFF93000A);

  // ─── Inverse ───────────────────────────────────────────────
  static const Color inverseSurface = Color(0xFF2F3131);
  static const Color inverseOnSurface = Color(0xFFF1F1F1);
  static const Color inversePrimary = Color(0xFF47E17A);

  // ─── Misc ──────────────────────────────────────────────────
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);

  /// Soft green gradient used in headers / progress cards.
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF09BF5D), Color(0xFF498455)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Very light green-to-white gradient used on Sign-In header.
  static const LinearGradient headerGradient = LinearGradient(
    colors: [Color(0xFFD0F5DC), Color(0xFFF9F9F9)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
