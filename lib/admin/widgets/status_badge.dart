import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// ──────────────────────────────────────────────────────────────
/// Status Badge
/// ──────────────────────────────────────────────────────────────
/// A rounded pill widget that visualises a record's status with
/// colour-coded background tint + text.
///
/// Supported [StatusType] values:
///  • active / completed   → green
///  • blocked / cancelled / failed → red
///  • pending / underReview → amber
///  • inProgress / assigning → blue
///  • suspended → gray
///
/// Usage:
/// ```dart
/// StatusBadge(label: 'نشط', type: StatusType.active)
/// StatusBadge(label: 'موقوف', type: StatusType.suspended)
/// ```
/// ──────────────────────────────────────────────────────────────

/// Enumeration of supported status visual types.
enum StatusType {
  active,
  completed,
  blocked,
  cancelled,
  failed,
  pending,
  underReview,
  inProgress,
  assigning,
  suspended,
  waitingAssignment,
  waitingAcceptance,
  autoAssignmentFailed,
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.label,
    required this.type,
    this.fontSize = 12,
    this.horizontalPadding = 12,
    this.verticalPadding = 5,
  });

  /// Text displayed inside the badge.
  final String label;

  /// Determines the colour scheme.
  final StatusType type;

  /// Font size of the label.
  final double fontSize;

  /// Horizontal padding inside the pill.
  final double horizontalPadding;

  /// Vertical padding inside the pill.
  final double verticalPadding;

  /// Convenience factory to resolve a [StatusType] from a raw string key.
  factory StatusBadge.fromKey({
    required String key,
    required String label,
  }) {
    final typeMap = <String, StatusType>{
      'active': StatusType.active,
      'completed': StatusType.completed,
      'blocked': StatusType.blocked,
      'cancelled': StatusType.cancelled,
      'failed': StatusType.failed,
      'pending': StatusType.pending,
      'under_review': StatusType.underReview,
      'waiting_assignment': StatusType.waitingAssignment,
      'waiting_acceptance': StatusType.waitingAcceptance,
      'auto_assignment_failed': StatusType.autoAssignmentFailed,
      'in_progress': StatusType.inProgress,
      'assigning': StatusType.assigning,
      'suspended': StatusType.suspended,
    };

    return StatusBadge(
      label: label,
      type: typeMap[key] ?? StatusType.pending,
    );
  }

  // ── Colour Resolution ─────────────────────────────────────

  Color get _bgColor {
    switch (type) {
      case StatusType.active:
      case StatusType.completed:
        return AppColors.statusActiveLight;
      case StatusType.blocked:
      case StatusType.cancelled:
      case StatusType.failed:
      case StatusType.autoAssignmentFailed:
        return AppColors.statusCancelledLight;
      case StatusType.pending:
      case StatusType.underReview:
        return AppColors.statusPendingLight;
      case StatusType.waitingAssignment:
      case StatusType.waitingAcceptance:
      case StatusType.inProgress:
      case StatusType.assigning:
        return AppColors.statusInProgressLight;
      case StatusType.suspended:
        return AppColors.statusSuspendedLight;
    }
  }

  Color get _textColor {
    switch (type) {
      case StatusType.active:
      case StatusType.completed:
        return AppColors.statusActive;
      case StatusType.blocked:
      case StatusType.cancelled:
      case StatusType.failed:
      case StatusType.autoAssignmentFailed:
        return AppColors.statusCancelled;
      case StatusType.pending:
      case StatusType.underReview:
        return AppColors.statusPending;
      case StatusType.waitingAssignment:
      case StatusType.waitingAcceptance:
      case StatusType.inProgress:
      case StatusType.assigning:
        return AppColors.statusInProgress;
      case StatusType.suspended:
        return AppColors.statusSuspended;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      decoration: BoxDecoration(
        color: _bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: _textColor,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          height: 1.2,
        ),
      ),
    );
  }
}
