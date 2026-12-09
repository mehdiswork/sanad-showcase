import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:sanad_showcase/provider/theme/app_colors.dart';
import 'package:sanad_showcase/provider/constants/app_constants.dart';

/// A pill-shaped badge that displays a [RequestStatus] with icon and text.
///
/// ```dart
/// StatusBadge(status: RequestStatus.pending)
/// StatusBadge(status: RequestStatus.inProgress)
/// ```
class StatusBadge extends StatelessWidget {
  final RequestStatus status;
  final double? fontSize;

  const StatusBadge({
    super.key,
    required this.status,
    this.fontSize,
  });

  @override
  Widget build(BuildContext context) {
    final config = _configFor(status);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: config.backgroundColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Spinning icon for in-progress status
          if (status == RequestStatus.inProgress)
            _SpinningIcon(
              icon: config.icon,
              size: (fontSize ?? 12) + 2,
              color: config.foregroundColor,
            )
          else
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

  _StatusConfig _configFor(RequestStatus status) {
    switch (status) {
      case RequestStatus.pending:
        return const _StatusConfig(
          label: 'قيد الانتظار',
          icon: Icons.schedule_rounded,
          foregroundColor: AppColors.info,
          backgroundColor: AppColors.infoLight,
        );
      case RequestStatus.inProgress:
        return _StatusConfig(
          label: 'قيد التنفيذ',
          icon: Icons.autorenew_rounded,
          foregroundColor: const Color(0xFFF59E0B), // Amber 500
          backgroundColor: AppColors.warningLight,
        );
      case RequestStatus.completed:
        return const _StatusConfig(
          label: 'مكتمل',
          icon: Icons.check_circle_outline_rounded,
          foregroundColor: AppColors.success,
          backgroundColor: AppColors.successLight,
        );
      case RequestStatus.rejected:
        return const _StatusConfig(
          label: 'مرفوض',
          icon: Icons.cancel_outlined,
          foregroundColor: AppColors.error,
          backgroundColor: AppColors.errorLight,
        );
      case RequestStatus.expired:
        return _StatusConfig(
          label: 'منتهي',
          icon: Icons.timer_off_outlined,
          foregroundColor: AppColors.textHint,
          backgroundColor: AppColors.divider.withValues(alpha: 0.4),
        );
    }
  }
}

/// Internal config holder for status styling.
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

/// A continuously spinning icon used for the "in-progress" status.
class _SpinningIcon extends StatefulWidget {
  final IconData icon;
  final double size;
  final Color color;

  const _SpinningIcon({
    required this.icon,
    required this.size,
    required this.color,
  });

  @override
  State<_SpinningIcon> createState() => _SpinningIconState();
}

class _SpinningIconState extends State<_SpinningIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: Icon(widget.icon, size: widget.size, color: widget.color),
    );
  }
}
