import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:sanad_showcase/provider/theme/app_colors.dart';

/// A custom iOS-style toggle switch that uses the provider's [vibrantTeal]
/// color when active and a neutral gray when inactive.
///
/// Used for availability settings, notification preferences, etc.
///
/// ```dart
/// SanadToggleSwitch(
///   value: isAvailable,
///   onChanged: (v) => setState(() => isAvailable = v),
/// )
/// ```
class SanadToggleSwitch extends StatefulWidget {
  /// Current toggle state.
  final bool value;

  /// Called when the user toggles the switch. If `null`, the switch is
  /// considered disabled.
  final ValueChanged<bool>? onChanged;

  /// Width of the track. Defaults to 52.
  final double width;

  /// Height of the track. Defaults to 30.
  final double height;

  /// Color when the switch is ON. Defaults to [AppColors.vibrantTeal].
  final Color? activeColor;

  /// Color when the switch is OFF. Defaults to a neutral gray.
  final Color? inactiveColor;

  /// An optional label displayed next to the switch.
  final String? label;

  const SanadToggleSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.width = 52,
    this.height = 30,
    this.activeColor,
    this.inactiveColor,
    this.label,
  });

  @override
  State<SanadToggleSwitch> createState() => _SanadToggleSwitchState();
}

class _SanadToggleSwitchState extends State<SanadToggleSwitch>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Alignment> _alignment;
  late final Animation<Color?> _trackColor;

  bool get _isEnabled => widget.onChanged != null;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
      value: widget.value ? 1.0 : 0.0,
    );
    _alignment = AlignmentTween(
      begin: Alignment.centerRight, // RTL: right = off
      end: Alignment.centerLeft, // RTL: left = on
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _trackColor = ColorTween(
      begin: widget.inactiveColor ?? const Color(0xFFD1D5DB),
      end: widget.activeColor ?? AppColors.vibrantTeal,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void didUpdateWidget(covariant SanadToggleSwitch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      widget.value ? _controller.forward() : _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    if (!_isEnabled) return;
    widget.onChanged!(!widget.value);
  }

  @override
  Widget build(BuildContext context) {
    final switchWidget = GestureDetector(
      onTap: _toggle,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final thumbDiameter = widget.height - 6;
          return Opacity(
            opacity: _isEnabled ? 1.0 : 0.5,
            child: Container(
              width: widget.width,
              height: widget.height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(widget.height / 2),
                color: _trackColor.value,
              ),
              child: Align(
                alignment: _alignment.value,
                child: Container(
                  width: thumbDiameter,
                  height: thumbDiameter,
                  margin: EdgeInsets.symmetric(horizontal: 3.w),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );

    if (widget.label == null) return switchWidget;

    // With label — render as a row.
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        switchWidget,
        SizedBox(width: 10.w),
        Text(
          widget.label!,
          style: TextStyle(
            fontFamily: 'Cairo',
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
            color: _isEnabled ? AppColors.textPrimary : AppColors.textHint,
          ),
        ),
      ],
    );
  }
}
