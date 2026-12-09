import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// ──────────────────────────────────────────────────────────────
/// Dashboard KPI Stat Card
/// ──────────────────────────────────────────────────────────────
/// Displays a single KPI metric with:
///  • Leading icon (tinted background)
///  • Title  (label)
///  • Value  (large number / text)
///  • Optional percentage change with ▲ / ▼ indicator
///
/// Usage:
/// ```dart
/// StatCard(
///   icon: Icons.receipt_long_rounded,
///   title: 'إجمالي الطلبات',
///   value: '1,245',
///   changePercent: 12.5,
///   iconBgColor: AppColors.primary,
/// )
/// ```
/// ──────────────────────────────────────────────────────────────
class StatCard extends StatelessWidget {
  const StatCard({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
    this.changePercent,
    this.iconBgColor,
    this.iconColor,
    this.suffix,
    this.onTap,
  });

  /// Material icon displayed in the tinted circle.
  final IconData icon;

  /// KPI label (e.g. "إجمالي الطلبات").
  final String title;

  /// Formatted value string (e.g. "1,245" or "₪ 32,000").
  final String value;

  /// Percentage change from the previous period. Positive = up (green),
  /// negative = down (red), null = hidden.
  final double? changePercent;

  /// Background tint for the icon circle.  Defaults to [AppColors.primary].
  final Color? iconBgColor;

  /// Icon colour override. Defaults to white.
  final Color? iconColor;

  /// Optional suffix shown after value (e.g. "دقيقة").
  final String? suffix;

  /// Called when the whole card is tapped.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final effectiveIconBg = iconBgColor ?? AppColors.primary;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.cardBg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.divider.withValues(alpha: 0.6),
          ),
          boxShadow: AppColors.cardShadow,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // ── Top Row: Icon + Change Badge ──────────────────
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Icon circle
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: effectiveIconBg.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    icon,
                    color: effectiveIconBg,
                    size: 22,
                  ),
                ),

                // Change badge
                if (changePercent != null) _ChangeBadge(value: changePercent!),
              ],
            ),

            const SizedBox(height: 16),

            // ── Value ─────────────────────────────────────────
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Flexible(
                  child: Text(
                    value,
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                      height: 1.1,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (suffix != null) ...[
                  const SizedBox(width: 4),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 3),
                    child: Text(
                      suffix!,
                      style: const TextStyle(
                        fontSize: 13,
                        color: AppColors.textSecondary,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ],
            ),

            const SizedBox(height: 6),

            // ── Title ─────────────────────────────────────────
            Text(
              title,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

/// Small pill showing a positive/negative percentage change.
class _ChangeBadge extends StatelessWidget {
  const _ChangeBadge({required this.value});
  final double value;

  @override
  Widget build(BuildContext context) {
    final isPositive = value >= 0;
    final color = isPositive ? AppColors.success : AppColors.error;
    final bgColor = isPositive ? AppColors.successLight : AppColors.errorLight;
    final arrow = isPositive ? '▲' : '▼';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            arrow,
            style: TextStyle(fontSize: 9, color: color),
          ),
          const SizedBox(width: 3),
          Text(
            '${value.abs().toStringAsFixed(1)}%',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
