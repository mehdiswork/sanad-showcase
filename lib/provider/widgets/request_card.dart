import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sanad_showcase/provider/theme/app_colors.dart';
import 'package:sanad_showcase/provider/constants/app_constants.dart';

/// Data model for a single service request shown in a [RequestCard].
class ServiceRequest {
  final String id;
  final String serviceTypeId;
  final String serviceTypeName;
  final Color serviceTypeColor;
  final String location;
  final double distanceKm;
  final DateTime scheduledAt;
  final double expectedCost;
  final DateTime expiresAt;

  const ServiceRequest({
    required this.id,
    required this.serviceTypeId,
    required this.serviceTypeName,
    required this.serviceTypeColor,
    required this.location,
    required this.distanceKm,
    required this.scheduledAt,
    required this.expectedCost,
    required this.expiresAt,
  });
}

/// Card widget for an incoming service request displayed in the requests list.
///
/// Shows the service type tag, request ID, countdown timer (color-coded),
/// location + distance, scheduled date/time, expected cost, and a details
/// button.
class RequestCard extends StatefulWidget {
  final ServiceRequest request;
  final VoidCallback? onDetailsTap;
  final VoidCallback? onAcceptTap;
  final VoidCallback? onRejectTap;

  const RequestCard({
    super.key,
    required this.request,
    this.onDetailsTap,
    this.onAcceptTap,
    this.onRejectTap,
  });

  @override
  State<RequestCard> createState() => _RequestCardState();
}

class _RequestCardState extends State<RequestCard> {
  late Timer _timer;
  late Duration _remaining;

  @override
  void initState() {
    super.initState();
    _remaining = widget.request.expiresAt.difference(DateTime.now());
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final diff = widget.request.expiresAt.difference(DateTime.now());
      if (!mounted) return;
      setState(() {
        _remaining = diff.isNegative ? Duration.zero : diff;
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  /// Returns the countdown color based on time remaining.
  Color get _timerColor {
    if (_remaining.inMinutes < 30) return AppColors.error;
    if (_remaining.inMinutes < 60) return AppColors.accent;
    return AppColors.success;
  }

  String get _formattedTime {
    final h = _remaining.inHours;
    final m = _remaining.inMinutes.remainder(60);
    final s = _remaining.inSeconds.remainder(60);
    if (h > 0) return '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final req = widget.request;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ─── Header: Service tag + countdown ────────────────
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 0.h),
            child: Wrap(
              spacing: 12,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                // Service type tag
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: req.serviceTypeColor.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _iconForService(req.serviceTypeId),
                        size: 14,
                        color: req.serviceTypeColor,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        req.serviceTypeName,
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w600,
                          color: req.serviceTypeColor,
                        ),
                      ),
                    ],
                  ),
                ),

                // Countdown timer
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                  decoration: BoxDecoration(
                    color: _timerColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.timer_outlined, size: 14, color: _timerColor),
                      SizedBox(width: 4.w),
                      Text(
                        _formattedTime,
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w700,
                          color: _timerColor,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 10.h),

          // ─── Request ID ────────────────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Text(
              'طلب #${req.id}',
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),

          SizedBox(height: 8.h),

          // ─── Location + Distance ───────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              children: [
                Icon(Icons.location_on_outlined,
                    size: 16, color: AppColors.textSecondary),
                SizedBox(width: 4.w),
                Expanded(
                  child: Text(
                    req.location,
                    style: TextStyle(
                      fontSize: 13.sp,
                      color: AppColors.textSecondary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  decoration: BoxDecoration(
                    color: AppColors.backgroundAlt,
                    borderRadius: BorderRadius.circular(6.r),
                  ),
                  child: Text(
                    '${req.distanceKm.toStringAsFixed(1)} كم',
                    style: TextStyle(
                      fontSize: 11.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
          ),

          SizedBox(height: 6.h),

          // ─── Scheduled date/time ───────────────────────────
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              children: [
                Icon(Icons.calendar_today_outlined,
                    size: 16, color: AppColors.textSecondary),
                SizedBox(width: 4.w),
                Flexible(child: Text(
                  _formatDate(req.scheduledAt),
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1, overflow: TextOverflow.ellipsis,
                )),
                SizedBox(width: 12.w),
                Icon(Icons.access_time_outlined,
                    size: 16, color: AppColors.textSecondary),
                SizedBox(width: 4.w),
                Flexible(child: Text(
                  _formatTime(req.scheduledAt),
                  style: TextStyle(
                    fontSize: 13.sp,
                    color: AppColors.textSecondary,
                  ),
                  maxLines: 1, overflow: TextOverflow.ellipsis,
                )),
              ],
            ),
          ),

          SizedBox(height: 10.h),

          // ─── Divider ───────────────────────────────────────
          Divider(height: 1, color: AppColors.divider),

          // ─── Footer: Cost + Details button ─────────────────
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 10.h, 16.w, 12.h),
            child: Wrap(
              spacing: 12,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                // Expected cost
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'التكلفة المتوقعة',
                      style: TextStyle(
                        fontSize: 11.sp,
                        color: AppColors.textHint,
                      ),
                    ),
                    Text(
                      '${AppConstants.currencySymbol} ${req.expectedCost.toStringAsFixed(0)}',
                      style: TextStyle(
                        fontSize: 18.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),

                // Details button
                TextButton.icon(
                  onPressed: widget.onDetailsTap,
                  icon: Icon(Icons.arrow_back_ios_new_rounded, size: 14),
                  label: Text(
                    'تفاصيل أكثر',
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.primary,
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Maps a service type ID to a Material icon.
  IconData _iconForService(String id) {
    for (final s in AppConstants.serviceTypes) {
      if (s.id == id) return s.icon;
    }
    return Icons.handyman_rounded;
  }

  /// Formats a [DateTime] as a short Arabic-friendly date string.
  String _formatDate(DateTime dt) {
    return '${dt.year}/${dt.month.toString().padLeft(2, '0')}/${dt.day.toString().padLeft(2, '0')}';
  }

  /// Formats a [DateTime] as HH:MM.
  String _formatTime(DateTime dt) {
    final hour = dt.hour > 12 ? dt.hour - 12 : dt.hour;
    final period = dt.hour >= 12 ? 'م' : 'ص';
    return '${hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')} $period';
  }
}
