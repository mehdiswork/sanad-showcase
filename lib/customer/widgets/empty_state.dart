import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:sanad_showcase/customer/theme/app_colors.dart';
import 'package:sanad_showcase/customer/widgets/custom_button.dart';

/// A reusable empty-state placeholder widget.
///
/// Shows a large icon, title, description, and an optional call-to-action button.
/// Used for empty orders, notifications, search results, favorites, etc.
///
/// ```dart
/// EmptyStateWidget(
///   icon: Icons.receipt_long_outlined,
///   title: 'لا توجد طلبات',
///   description: 'لم تقم بأي طلبات بعد.',
///   actionText: 'استعرض الخدمات',
///   onAction: () => navigateToServices(),
/// )
/// ```
class EmptyStateWidget extends StatelessWidget {
  /// Large icon displayed at the top.
  final IconData icon;

  /// Primary title text.
  final String title;

  /// Secondary description text.
  final String description;

  /// Optional CTA button label. If null, no button is shown.
  final String? actionText;

  /// Called when the CTA button is tapped.
  final VoidCallback? onAction;

  /// Icon size (default: 80).
  final double iconSize;

  /// Icon color override.
  final Color? iconColor;

  /// Whether to use accent (orange) button style for the CTA.
  final bool useAccentButton;

  const EmptyStateWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.actionText,
    this.onAction,
    this.iconSize = 80,
    this.iconColor,
    this.useAccentButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 48.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // ── Icon ─────────────────────────────────────────
            Container(
              width: iconSize + 40,
              height: iconSize + 40,
              decoration: BoxDecoration(
                color: AppColors.background,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: iconSize,
                color: iconColor ?? AppColors.primaryLight,
              ),
            ),

            SizedBox(height: 24.h),

            // ── Title ────────────────────────────────────────
            Text(
              title,
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 8.h),

            // ── Description ──────────────────────────────────
            Text(
              description,
              style: TextStyle(
                fontSize: 14.sp,
                fontWeight: FontWeight.w400,
                color: AppColors.textSecondary,
                height: 1.6,
              ),
              textAlign: TextAlign.center,
            ),

            // ── CTA Button ──────────────────────────────────
            if (actionText != null && onAction != null) ...[
              SizedBox(height: 28.h),
              SizedBox(
                width: 220.w,
                child: useAccentButton
                    ? SanadAccentButton(
                        text: actionText!,
                        onPressed: onAction,
                        fullWidth: true,
                      )
                    : SanadButton(
                        text: actionText!,
                        onPressed: onAction,
                        fullWidth: true,
                      ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
