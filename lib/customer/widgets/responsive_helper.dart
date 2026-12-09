import 'package:flutter/material.dart';

/// ──────────────────────────────────────────────────────────────
/// Responsive Helper for Sanad Customer App
/// ──────────────────────────────────────────────────────────────
/// Utility class providing responsive sizing helpers for mobile
/// screens of varying sizes (small phones, normal, large phones,
/// tablets).
///
/// Design reference: 375 × 812 (iPhone X / 13 mini)
///
/// Usage:
/// ```dart
/// final r = Responsive(context);
/// SizedBox(width: r.w(100));   // 100 on reference, scales on other sizes
/// Text('Hello', style: TextStyle(fontSize: r.sp(16)));
/// Padding(padding: r.pagePadding);
/// ```
/// ──────────────────────────────────────────────────────────────
class Responsive {
  Responsive(this.context);

  final BuildContext context;

  /// Reference design width (iPhone X / 13 mini).
  static const double _designWidth = 375.0;

  /// Reference design height.
  static const double _designHeight = 812.0;

  /// Breakpoints
  static const double smallPhoneWidth = 320.0;
  static const double normalPhoneWidth = 375.0;
  static const double largePhoneWidth = 428.0;
  static const double tabletWidth = 768.0;

  Size get _size => MediaQuery.sizeOf(context);
  double get screenWidth => _size.width;
  double get screenHeight => _size.height;

  /// Whether current device is a small phone (e.g. iPhone SE).
  bool get isSmallPhone => screenWidth < 360;

  /// Whether current device is a normal phone.
  bool get isNormalPhone => screenWidth >= 360 && screenWidth < 414;

  /// Whether current device is a large phone.
  bool get isLargePhone => screenWidth >= 414 && screenWidth < tabletWidth;

  /// Whether current device is a tablet.
  bool get isTablet => screenWidth >= tabletWidth;

  /// Scale a width value proportionally to the design width.
  double w(double size) => size * screenWidth / _designWidth;

  /// Scale a height value proportionally to the design height.
  double h(double size) => size * screenHeight / _designHeight;

  /// Scale a font size proportionally (clamped for readability).
  double sp(double size) {
    final scale = screenWidth / _designWidth;
    final clampedScale = scale.clamp(0.8, 1.3);
    return size * clampedScale;
  }

  /// Responsive icon size.
  double iconSize(double size) {
    final scale = screenWidth / _designWidth;
    final clampedScale = scale.clamp(0.85, 1.2);
    return size * clampedScale;
  }

  /// Responsive radius.
  double radius(double size) {
    final scale = screenWidth / _designWidth;
    return size * scale.clamp(0.85, 1.2);
  }

  /// Page-level horizontal padding that scales with screen width.
  EdgeInsets get pagePadding => EdgeInsets.symmetric(
        horizontal: screenWidth < 360 ? 12 : (screenWidth < 414 ? 16 : 20),
      );

  /// Symmetric padding that scales.
  EdgeInsets symmetricPadding({double horizontal = 16, double vertical = 0}) =>
      EdgeInsets.symmetric(
        horizontal: w(horizontal).clamp(8.0, horizontal * 1.5),
        vertical: h(vertical).clamp(0.0, vertical * 1.5),
      );

  /// Value picker based on screen size.
  T value<T>({
    required T small,
    required T normal,
    T? large,
    T? tablet,
  }) {
    if (isTablet) return tablet ?? large ?? normal;
    if (isLargePhone) return large ?? normal;
    if (isSmallPhone) return small;
    return normal;
  }

  /// Static shortcut methods
  static bool isSmall(BuildContext context) =>
      MediaQuery.sizeOf(context).width < 360;

  static bool isLarge(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 414;

  static double screenW(BuildContext context) =>
      MediaQuery.sizeOf(context).width;

  static double screenH(BuildContext context) =>
      MediaQuery.sizeOf(context).height;
}
