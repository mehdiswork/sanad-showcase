import 'package:flutter/material.dart';

/// App-wide constants for the Sanad (سَنَد) customer application.
class AppConstants {
  AppConstants._();

  // ─── App Info ───────────────────────────────────────────────
  static const String appName = 'سَنَد';
  static const String appNameEn = 'Sanad';
  static const String tagline = 'حلك للأبد';
  static const String appVersion = '1.0.0';

  // ─── Locale & Region ───────────────────────────────────────
  static const String phonePrefix = '+970';
  static const String countryCode = 'PS';
  static const String currencySymbol = '₪';
  static const String currencyCode = 'ILS';
  static const String locale = 'ar';

  // ─── Palestinian Cities ────────────────────────────────────
  static const List<String> cities = [
    'القدس',
    'رام الله',
    'نابلس',
    'الخليل',
    'غزة',
    'جنين',
    'أريحا',
    'بيت لحم',
    'طولكرم',
    'قلقيلية',
    'سلفيت',
    'طوباس',
  ];

  // ─── Service Categories ────────────────────────────────────
  static const List<ServiceCategory> serviceCategories = [
    ServiceCategory(
      id: 'cleaning',
      name: 'تنظيف',
      icon: Icons.cleaning_services_rounded,
    ),
    ServiceCategory(
      id: 'plumbing',
      name: 'سباكة',
      icon: Icons.plumbing_rounded,
    ),
    ServiceCategory(
      id: 'electrical',
      name: 'كهرباء',
      icon: Icons.electrical_services_rounded,
    ),
    ServiceCategory(
      id: 'painting',
      name: 'دهان',
      icon: Icons.format_paint_rounded,
    ),
    ServiceCategory(
      id: 'ac',
      name: 'تكييف',
      icon: Icons.ac_unit_rounded,
    ),
    ServiceCategory(
      id: 'carpentry',
      name: 'نجارة',
      icon: Icons.carpenter_rounded,
    ),
    ServiceCategory(
      id: 'moving',
      name: 'نقل أثاث',
      icon: Icons.local_shipping_rounded,
    ),
    ServiceCategory(
      id: 'gardening',
      name: 'بستنة',
      icon: Icons.yard_rounded,
    ),
    ServiceCategory(
      id: 'appliance_repair',
      name: 'صيانة أجهزة',
      icon: Icons.build_rounded,
    ),
    ServiceCategory(
      id: 'pest_control',
      name: 'مكافحة حشرات',
      icon: Icons.pest_control_rounded,
    ),
  ];

  // ─── Pagination ────────────────────────────────────────────
  static const int defaultPageSize = 20;
  static const int ordersPageSize = 15;
  static const int searchPageSize = 20;

  // ─── OTP ───────────────────────────────────────────────────
  static const int otpLength = 6;
  static const int otpResendSeconds = 60;
  static const int otpMaxAttempts = 5;

  // ─── Validation ────────────────────────────────────────────
  static const int phoneNumberLength = 9;
  static const int minPasswordLength = 6;
  static const int maxPasswordLength = 32;
  static const int minNameLength = 4;
  static const int maxNameLength = 50;

  // ─── Animations ────────────────────────────────────────────
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  static const Duration splashDuration = Duration(seconds: 3);

  // ─── Layout ────────────────────────────────────────────────
  static const double horizontalPadding = 16.0;
  static const double verticalPadding = 16.0;
  static const double cardRadius = 12.0;
  static const double buttonRadius = 12.0;
  static const double inputRadius = 12.0;
  static const double bottomNavHeight = 70.0;

  // ─── API / Network ────────────────────────────────────────
  // API URL is now configured via AppConfig (lib/core/config/app_config.dart)
  // Use: AppConfig.apiBaseUrl
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}

/// Represents a service category with an id, Arabic name, and icon.
class ServiceCategory {
  final String id;
  final String name;
  final IconData icon;

  const ServiceCategory({
    required this.id,
    required this.name,
    required this.icon,
  });
}
