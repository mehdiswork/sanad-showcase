import 'package:flutter/material.dart';

/// Sanad Provider app color palette.
///
/// Built on the same system as the customer app with the addition of
/// [vibrantTeal] (`#17CFB0`) used for badges, toggles, and highlights.
class AppColors {
  AppColors._();

  // ─── Primary Colors ────────────────────────────────────────
  static const Color primary = Color(0xFF1F7A6B);
  static const Color primaryDark = Color(0xFF0D3B34);
  static const Color primaryLight = Color(0xFF6BC1B3);

  // ─── Vibrant Teal (Provider-specific) ──────────────────────
  /// Used for active toggles, badges, and highlight accents.
  static const Color vibrantTeal = Color(0xFF17CFB0);

  // ─── Accent / CTA ─────────────────────────────────────────
  static const Color accent = Color(0xFFF4A261);
  static const Color accentLight = Color(0xFFFFF3E0);

  // ─── Neutrals ─────────────────────────────────────────────
  static const Color white = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF5F5F5);
  static const Color backgroundAlt = Color(0xFFF0F4F3);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF333333);
  static const Color textSecondary = Color(0xFF757575);
  static const Color textHint = Color(0xFF9E9E9E);
  static const Color divider = Color(0xFFE0E0E0);
  static const Color border = Color(0xFFE8E8E8);

  // ─── Status Colors ────────────────────────────────────────
  static const Color success = Color(0xFF4CAF50);
  static const Color successLight = Color(0xFFE8F5E9);
  static const Color warning = Color(0xFFFFC107);
  static const Color warningLight = Color(0xFFFFF8E1);
  static const Color error = Color(0xFFE11D48);
  static const Color errorLight = Color(0xFFFFEBEE);
  static const Color info = Color(0xFF2196F3);
  static const Color infoLight = Color(0xFFE3F2FD);

  // ─── Rating ───────────────────────────────────────────────
  static const Color starFilled = Color(0xFFF4A261);
  static const Color starEmpty = Color(0xFFE0E0E0);

  // ─── Shimmer ──────────────────────────────────────────────
  static const Color shimmerBase = Color(0xFFE0E0E0);
  static const Color shimmerHighlight = Color(0xFFF5F5F5);

  // ─── Gradients ────────────────────────────────────────────
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [primary, primaryDark],
  );

  static const LinearGradient profileGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, primaryLight],
  );

  static const LinearGradient tealGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [vibrantTeal, primary],
  );

  static const LinearGradient walletGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primaryDark, primary, vibrantTeal],
  );
}
