/// ──────────────────────────────────────────────────────────────
/// Sanad Admin – Application Constants
/// ──────────────────────────────────────────────────────────────
/// Enums, static lists, and configuration values shared across
/// the admin dashboard.
/// ──────────────────────────────────────────────────────────────

// ─── Order Status ──────────────────────────────────────────────
enum OrderStatus {
  pending('pending', 'قيد الانتظار'),
  underReview('under_review', 'تحت المراجعة'),
  waitingAssignment('waiting_assignment', 'في انتظار التعيين'),
  waitingAcceptance('waiting_acceptance', 'في انتظار قبول المزود'),
  accepted('accepted', 'تم القبول'),
  assigning('assigning', 'جاري التعيين'),
  inProgress('in_progress', 'قيد التنفيذ'),
  completed('completed', 'تم الانتهاء'),
  cancelled('cancelled', 'الملغاة');

  const OrderStatus(this.key, this.label);

  /// Machine-readable key (used in API / DB).
  final String key;

  /// Arabic display label.
  final String label;

  /// Resolve an [OrderStatus] from its [key], or return [pending] as default.
  static OrderStatus fromKey(String key) =>
      OrderStatus.values.firstWhere((e) => e.key == key,
          orElse: () => OrderStatus.pending);
}

// ─── Provider Status ──────────────────────────────────────────
enum ProviderStatus {
  active('active', 'نشط'),
  suspended('suspended', 'موقوف'),
  underReview('under_review', 'تحت المراجعة');

  const ProviderStatus(this.key, this.label);
  final String key;
  final String label;

  static ProviderStatus fromKey(String key) =>
      ProviderStatus.values.firstWhere((e) => e.key == key,
          orElse: () => ProviderStatus.active);
}

// ─── User Status ──────────────────────────────────────────────
enum UserStatus {
  active('active', 'نشط'),
  blocked('blocked', 'محظور');

  const UserStatus(this.key, this.label);
  final String key;
  final String label;

  static UserStatus fromKey(String key) =>
      UserStatus.values.firstWhere((e) => e.key == key,
          orElse: () => UserStatus.active);
}

// ─── App-wide Constants ───────────────────────────────────────
class AppConstants {
  AppConstants._();

  // ── Commission ──────────────────────────────────────────────
  /// Default commission percentage taken from providers.
  static const double defaultCommissionRate = 15.0;

  // ── Currency ────────────────────────────────────────────────
  /// Israeli New Shekel symbol.
  static const String currencySymbol = '₪';

  /// Currency code.
  static const String currencyCode = 'ILS';

  // ── Pagination ──────────────────────────────────────────────
  static const int defaultPageSize = 20;
  static const List<int> pageSizeOptions = [10, 20, 50, 100];

  // ── Responsive Breakpoints (pixels) ─────────────────────────
  static const double mobileBreakpoint = 768;
  static const double tabletBreakpoint = 1024;

  // ── Sidebar ─────────────────────────────────────────────────
  static const double sidebarExpandedWidth = 260;
  static const double sidebarCollapsedWidth = 72;

  // ── Service Types (Arabic) ──────────────────────────────────
  /// Main service categories offered through the platform.
  static const List<String> serviceTypes = [
    'سباكة',
    'كهرباء',
    'تنظيف',
    'تكييف',
    'مكافحة حشرات',
    'نجارة',
    'دهان',
    'حدائق',
  ];

  /// Service type keys (English) for API mapping.
  static const List<String> serviceTypeKeys = [
    'plumbing',
    'electrical',
    'cleaning',
    'ac',
    'pest_control',
    'carpentry',
    'painting',
    'gardening',
  ];

  // ── Cities (Arabic – Palestinian cities) ────────────────────
  static const List<String> cities = [
    'القدس',
    'رام الله',
    'نابلس',
    'الخليل',
    'غزة',
    'جنين',
    'أريحا',
    'بيت لحم',
  ];

  /// City keys (English) for API mapping.
  static const List<String> cityKeys = [
    'jerusalem',
    'ramallah',
    'nablus',
    'hebron',
    'gaza',
    'jenin',
    'jericho',
    'bethlehem',
  ];

  // ── Date / Time Formats ─────────────────────────────────────
  static const String dateFormat = 'yyyy/MM/dd';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'yyyy/MM/dd  HH:mm';

  // ── Validation ──────────────────────────────────────────────
  static const int minPasswordLength = 8;
  static const int phoneNumberLength = 10;
  static const int otpLength = 6;

  // ── Animation Durations ─────────────────────────────────────
  static const Duration fastAnimation = Duration(milliseconds: 200);
  static const Duration normalAnimation = Duration(milliseconds: 350);
  static const Duration slowAnimation = Duration(milliseconds: 500);

  // ── Assets Paths ────────────────────────────────────────────
  static const String logoPath = 'assets/images/logo.png';
  static const String logoWhitePath = 'assets/images/logo_white.png';
  static const String placeholderAvatarPath = 'assets/images/avatar.png';
}
