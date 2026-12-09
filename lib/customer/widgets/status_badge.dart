import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:sanad_showcase/customer/theme/app_colors.dart';
import 'package:sanad_showcase/customer/constants/app_strings.dart';

/// Order status types used throughout the app.
enum OrderStatus {
  underReview,
  waitingAssignment,
  waitingAcceptance,
  accepted,
  inProgress,
  completed,
  cancelled,
}

/// A rounded pill-shaped badge that displays an order status with icon and text.
///
/// ```dart
/// StatusBadge(status: OrderStatus.underReview)
/// StatusBadge(status: OrderStatus.completed)
/// ```
class StatusBadge extends StatelessWidget {
  final OrderStatus status;
  final double? fontSize;

  const StatusBadge({
    super.key,
    required this.status,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final config = _statusConfig;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: config.backgroundColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            config.icon,
            size: (fontSize ?? 12) + 2,
            color: config.foregroundColor,
          ),
          SizedBox(width: 6.w),
          Text(
            config.label,
            style: TextStyle(
              fontSize: fontSize ?? 12,
              fontWeight: FontWeight.w600,
              color: config.foregroundColor,
            ),
          ),
        ],
      ),
    );
  }

  _StatusConfig get _statusConfig {
    switch (status) {
      case OrderStatus.underReview:
        return _StatusConfig(
          label: AppStrings.statusUnderReview,
          icon: Icons.hourglass_top_rounded,
          foregroundColor: AppColors.warning,
          backgroundColor: AppColors.warningLight,
        );
      case OrderStatus.waitingAssignment:
        return _StatusConfig(
          label: AppStrings.statusWaitingAssignment,
          icon: Icons.person_search_rounded,
          foregroundColor: AppColors.info,
          backgroundColor: AppColors.infoLight,
        );
      case OrderStatus.waitingAcceptance:
        return _StatusConfig(
          label: AppStrings.statusWaitingAcceptance,
          icon: Icons.schedule_send_rounded,
          foregroundColor: const Color(0xFF8B5CF6),
          backgroundColor: const Color(0xFFEDE9FE),
        );
      case OrderStatus.accepted:
        return _StatusConfig(
          label: AppStrings.statusAccepted,
          icon: Icons.thumb_up_rounded,
          foregroundColor: AppColors.primary,
          backgroundColor: AppColors.primaryLight.withValues(alpha: 0.2),
        );
      case OrderStatus.inProgress:
        return _StatusConfig(
          label: AppStrings.statusInProgress,
          icon: Icons.autorenew_rounded,
          foregroundColor: const Color(0xFFF59E0B),
          backgroundColor: AppColors.warningLight,
        );
      case OrderStatus.completed:
        return _StatusConfig(
          label: AppStrings.statusCompleted,
          icon: Icons.check_circle_outline_rounded,
          foregroundColor: AppColors.success,
          backgroundColor: AppColors.successLight,
        );
      case OrderStatus.cancelled:
        return _StatusConfig(
          label: AppStrings.statusCancelled,
          icon: Icons.cancel_outlined,
          foregroundColor: AppColors.error,
          backgroundColor: AppColors.errorLight,
        );
    }
  }
}

/// Internal configuration holder for status styling.
class _StatusConfig {
  final String label;
  final IconData icon;
  final Color foregroundColor;
  final Color backgroundColor;

  const _StatusConfig({
    required this.label,
    required this.icon,
    required this.foregroundColor,
    required this.backgroundColor,
  });
}
