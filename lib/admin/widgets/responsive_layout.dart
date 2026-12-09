import 'package:flutter/material.dart';

import '../constants/app_constants.dart';

/// ──────────────────────────────────────────────────────────────
/// Responsive Layout Builder
/// ──────────────────────────────────────────────────────────────
/// Utility widget + static helpers that simplify building
/// responsive UIs across mobile / tablet / desktop breakpoints.
///
/// Breakpoints:
///  • **Mobile**  — width < 768 px
///  • **Tablet**  — 768 px ≤ width ≤ 1024 px
///  • **Desktop** — width > 1024 px
///
/// Usage (widget):
/// ```dart
/// ResponsiveLayout(
///   mobile:  MobileView(),
///   tablet:  TabletView(),
///   desktop: DesktopView(),
/// )
/// ```
///
/// Usage (static helpers):
/// ```dart
/// if (ResponsiveLayout.isMobile(context)) { … }
/// final cols = ResponsiveLayout.value(context, mobile: 1, tablet: 2, desktop: 4);
/// ```
/// ──────────────────────────────────────────────────────────────
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  /// Widget rendered on mobile screens (< 768 px).
  final Widget mobile;

  /// Widget rendered on tablet screens (768 – 1024 px).
  /// Falls back to [mobile] if null.
  final Widget? tablet;

  /// Widget rendered on desktop screens (> 1024 px).
  final Widget desktop;

  // ───── Static Breakpoint Helpers ────────────────────────────

  /// Returns `true` when the current screen width is below the
  /// mobile breakpoint.
  static bool isMobile(BuildContext context) =>
      MediaQuery.sizeOf(context).width < AppConstants.mobileBreakpoint;

  /// Returns `true` when the current screen width falls within
  /// the tablet range.
  static bool isTablet(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    return w >= AppConstants.mobileBreakpoint &&
        w <= AppConstants.tabletBreakpoint;
  }

  /// Returns `true` when the current screen width exceeds the
  /// desktop breakpoint.
  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width > AppConstants.tabletBreakpoint;

  /// Returns one of three values depending on the current breakpoint.
  ///
  /// ```dart
  /// final columns = ResponsiveLayout.value<int>(
  ///   context,
  ///   mobile: 1,
  ///   tablet: 2,
  ///   desktop: 4,
  /// );
  /// ```
  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    required T desktop,
  }) {
    if (isDesktop(context)) return desktop;
    if (isTablet(context)) return tablet ?? mobile;
    return mobile;
  }

  /// Returns the current screen-width category as a
  /// [ScreenSize] enum value.
  static ScreenSize screenSize(BuildContext context) {
    if (isDesktop(context)) return ScreenSize.desktop;
    if (isTablet(context)) return ScreenSize.tablet;
    return ScreenSize.mobile;
  }

  /// Symmetric horizontal padding that scales with breakpoint.
  /// Useful for consistent page-level padding.
  static EdgeInsets pagePadding(BuildContext context) {
    return EdgeInsets.symmetric(
      horizontal: value<double>(
        context,
        mobile: 16,
        tablet: 24,
        desktop: 32,
      ),
      vertical: 16,
    );
  }

  // ───── Build ────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > AppConstants.tabletBreakpoint) {
          return desktop;
        }
        if (constraints.maxWidth >= AppConstants.mobileBreakpoint) {
          return tablet ?? mobile;
        }
        return mobile;
      },
    );
  }
}

/// Simple enum representing the three responsive tiers.
enum ScreenSize { mobile, tablet, desktop }
