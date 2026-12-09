import 'package:flutter/material.dart';

/// App-wide constants for the Sanad Provider (سَنَد - نسخة المزود) application.
class AppConstants {
  AppConstants._();

  // ─── App Info ───────────────────────────────────────────────
  static const String appName = 'سَنَد';
  static const String appNameFull = 'سَنَد - نسخة المزود';
  static const String appNameEn = 'Sanad Provider';
  static const String tagline = 'شريكك في تقديم الخدمة';
  static const String appVersion = '1.0.0';

  // ─── Locale & Region ───────────────────────────────────────
  static const String phonePrefix = '+970';
  static const String countryCode = 'PS';
  static const String currencySymbol = '₪';
  static const String currencyCode = 'ILS';
  static const String locale = 'ar';

  // ─── Commission ────────────────────────────────────────────
  /// Platform commission rate deducted from each completed service.
  static const double commissionRate = 0.15;
  static const String commissionLabel = '15%';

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

  // ─── Service Types ─────────────────────────────────────────
  static const List<ServiceType> serviceTypes = [
    ServiceType(
      id: 'plumbing',
      name: 'سباكة',
      icon: Icons.plumbing_rounded,
      color: Color(0xFF2196F3),
    ),
    ServiceType(
      id: 'electrical',
      name: 'كهرباء',
      icon: Icons.electrical_services_rounded,
      color: Color(0xFFFFC107),
    ),
    ServiceType(
      id: 'cleaning',
      name: 'تنظيف',
      icon: Icons.cleaning_services_rounded,
      color: Color(0xFF4CAF50),
    ),
    ServiceType(
      id: 'carpentry',
      name: 'نجارة',
      icon: Icons.carpenter_rounded,
      color: Color(0xFF795548),
    ),
    ServiceType(
      id: 'ac',
      name: 'تكييف',
      icon: Icons.ac_unit_rounded,
      color: Color(0xFF00BCD4),
    ),
    ServiceType(
      id: 'painting',
      name: 'دهان',
      icon: Icons.format_paint_rounded,
      color: Color(0xFF9C27B0),
    ),
    ServiceType(
      id: 'pest_control',
      name: 'مبيدات',
      icon: Icons.pest_control_rounded,
      color: Color(0xFFFF5722),
    ),
    ServiceType(
      id: 'gardening',
      name: 'حدائق',
      icon: Icons.yard_rounded,
      color: Color(0xFF8BC34A),
    ),
  ];

  // ─── Bank Options ──────────────────────────────────────────
  static const List<String> bankOptions = [
    'بنك فلسطين',
    'البنك العربي',
    'بنك القدس',
    'البنك الوطني',
    'البنك الإسلامي العربي',
    'البنك الإسلامي الفلسطيني',
    'بنك الأردن',
  ];

  // ─── Pagination ────────────────────────────────────────────
  static const int defaultPageSize = 20;
  static const int requestsPageSize = 15;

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
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}

/// A service type the provider can offer, with display metadata.
class ServiceType {
  final String id;
  final String name;
  final IconData icon;
  final Color color;

  const ServiceType({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });
}

/// Status of a service request from the provider's perspective.
enum RequestStatus {
  /// Newly received, awaiting provider action.
  pending('قيد الانتظار'),

  /// Provider accepted; work is underway.
  inProgress('قيد التنفيذ'),

  /// Service delivered and confirmed.
  completed('مكتمل'),

  /// Provider declined the request.
  rejected('مرفوض'),

  /// Request timed out without a response.
  expired('منتهي');

  final String label;
  const RequestStatus(this.label);
}
