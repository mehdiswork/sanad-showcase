import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:sanad_showcase/provider/theme/app_colors.dart';

/// A statistics card used on the dashboard and wallet screens.
///
/// Displays an [icon], [title], large [value], and an optional [subtitle]
/// with a trend indicator (percentage change with up/down arrow).
///
/// ```dart
/// StatCard(
///   icon: Icons.assignment_rounded,
///   title: 'الطلبات المكتملة',
///   value: '128',
///   subtitle: '+12%',
///   trend: TrendDirection.up,
/// )
/// ```
class StatCard extends StatelessWidget {
  /// Icon shown at the top-start of the card.
  final IconData icon;

  /// Background color of the icon circle. Defaults to [AppColors.primaryLight]
  /// at 15% opacity.
  final Color? iconBackgroundColor;

  /// Icon tint color. Defaults to [AppColors.primary].
  final Color? iconColor;

  /// Card title text (e.g. "الطلبات المكتملة").
  final String title;

  /// The main numeric value displayed large (e.g. "128").
  final String value;

  /// Optional subtitle text shown below the value (e.g. "+12%" or "هذا الشهر").
  final String? subtitle;

  /// Trend direction for the subtitle arrow. If null, no arrow is shown.
  final TrendDirection? trend;

  /// Optional callback when the card is tapped.
  final VoidCallback? onTap;

  const StatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    this.iconBackgroundColor,
    this.iconColor,
    this.subtitle,
    this.trend,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color effectiveIconBg =
        iconBackgroundColor ?? AppColors.primaryLight.withValues(alpha: 0.15);
    final Color effectiveIconColor = iconColor ?? AppColors.primary;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.r),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Icon ──────────────────────────────────────────
            Container(
              width: 40.w,
              height: 40.h,
              decoration: BoxDecoration(
                color: effectiveIconBg,
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(icon, size: 22, color: effectiveIconColor),
            ),

            SizedBox(height: 12.h),

            // ─── Title ─────────────────────────────────────────
            Text(
              title,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w500,
                color: AppColors.textSecondary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),

            SizedBox(height: 4.h),

            // ─── Value ─────────────────────────────────────────
            Text(
              value,
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),

            // ─── Subtitle / Trend ──────────────────────────────
            if (subtitle != null) ...[
              SizedBox(height: 4.h),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (trend != null) ...[
                    Icon(
                      trend == TrendDirection.up
                          ? Icons.arrow_upward_rounded
                          : Icons.arrow_downward_rounded,
                      size: 14,
                      color: trend == TrendDirection.up
                          ? AppColors.success
                          : AppColors.error,
                    ),
                    SizedBox(width: 2.w),
                  ],
                  Text(
                    subtitle!,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                      color: _subtitleColor,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color get _subtitleColor {
    if (trend == TrendDirection.up) return AppColors.success;
    if (trend == TrendDirection.down) return AppColors.error;
    return AppColors.textHint;
  }
}

/// Direction of a trend indicator shown in a [StatCard].
enum TrendDirection {
  /// Positive trend — shown in green with an upward arrow.
  up,

  /// Negative trend — shown in red with a downward arrow.
  down,
}
