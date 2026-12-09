import 'package:flutter/material.dart';

/// ──────────────────────────────────────────────────────────────
/// Sanad Admin – Color System
/// ──────────────────────────────────────────────────────────────
/// Brand palette + semantic tokens used across the entire admin
/// dashboard.  All colours are defined as static constants so
/// they can be tree-shaken and referenced without instantiation.
/// ──────────────────────────────────────────────────────────────
class AppColors {
  AppColors._(); // prevent instantiation

  // ───── Brand Palette ─────────────────────────────────────────
  static const Color primary = Color(0xFF1F7A6B);
  static const Color primaryLight = Color(0xFF6BC1B3);
  static const Color primaryDark = Color(0xFF0D3B34);

  static const Color secondary = Color(0xFF6BC1B3);
  static const Color secondaryLight = Color(0xFF9AD8CE);
  static const Color secondaryDark = Color(0xFF4A9A8D);

  static const Color accent = Color(0xFFF4A261);
  static const Color accentLight = Color(0xFFF7BF8E);
  static const Color accentDark = Color(0xFFD8863C);

  static const Color brightTeal = Color(0xFF13ECC8);

  static const Color darkTeal = Color(0xFF0D3B34);

  static const Color white = Color(0xFFFFFFFF);
  static const Color purple = Color(0xFF8B5CF6);
  static const Color amberDark = Color(0xFFD97706);
  static const Color exportGreen = Color(0xFF217346);

  // ───── Semantic / Feedback ───────────────────────────────────
  static const Color success = Color(0xFF27AE60);
  static const Color successLight = Color(0xFFD4EFDF);

  static const Color error = Color(0xFFE74C3C);
  static const Color errorLight = Color(0xFFFADBD8);

  static const Color warning = Color(0xFFF39C12);
  static const Color warningLight = Color(0xFFFDEBD0);

  static const Color info = Color(0xFF2980B9);
  static const Color infoLight = Color(0xFFD4E6F1);

  // ───── Backgrounds ──────────────────────────────────────────
  static const Color scaffoldBg = Color(0xFFF5F5F5);
  static const Color backgroundAlt = scaffoldBg;
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color sidebarBg = Color(0xFF0D3B34);
  static const Color dialogBarrier = Color(0x80000000);
  static const Color hoverBg = Color(0xFFF0F5F3);
  static const Color divider = Color(0xFFE0E6E3);
  static const Color border = divider;
  static const Color inputFill = Color(0xFFF2F5F4);

  // ───── Text ─────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFF333333);
  static const Color textDark = textPrimary;
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color textMuted = textSecondary;
  static const Color textLight = Color(0xFF9CA3AF);
  static const Color textOnPrimary = Color(0xFFFFFFFF);
  static const Color textOnDark = Color(0xFFFFFFFF);
  static const Color textLink = Color(0xFF1F7A6B);

  // ───── Status Colors (orders / providers / users) ───────────
  static const Color statusActive = Color(0xFF27AE60);
  static const Color statusActiveLight = Color(0xFFD4EFDF);

  static const Color statusSuspended = Color(0xFF95A5A6);
  static const Color statusSuspendedLight = Color(0xFFEAEDED);

  static const Color statusPending = Color(0xFFF39C12);
  static const Color statusPendingLight = Color(0xFFFDEBD0);

  static const Color statusCancelled = Color(0xFFE74C3C);
  static const Color statusCancelledLight = Color(0xFFFADBD8);

  static const Color statusInProgress = Color(0xFF2980B9);
  static const Color statusInProgressLight = Color(0xFFD4E6F1);

  static const Color statusCompleted = Color(0xFF27AE60);
  static const Color statusCompletedLight = Color(0xFFD4EFDF);

  static const Color statusBlocked = Color(0xFFE74C3C);
  static const Color statusBlockedLight = Color(0xFFFADBD8);

  static const Color statusUnderReview = Color(0xFFF39C12);
  static const Color statusUnderReviewLight = Color(0xFFFDEBD0);

  // ───── Gradients ────────────────────────────────────────────
  /// Dark teal gradient used for the sidebar background.
  static const LinearGradient darkTealGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF0D3B34),
      Color(0xFF0A2E28),
      Color(0xFF07221D),
    ],
  );

  /// Accent gradient used for highlight cards / CTAs.
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF1F7A6B),
      Color(0xFF13ECC8),
    ],
  );

  // ───── Shadows ──────────────────────────────────────────────
  static List<BoxShadow> get cardShadow => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.04),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ];

  static List<BoxShadow> get elevatedShadow => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.08),
          blurRadius: 16,
          offset: const Offset(0, 4),
        ),
      ];
}
