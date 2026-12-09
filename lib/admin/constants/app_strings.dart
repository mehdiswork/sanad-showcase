/// ──────────────────────────────────────────────────────────────
/// Sanad Admin – Arabic UI Strings
/// ──────────────────────────────────────────────────────────────
/// Centralised string table for the admin dashboard.  Keeping
/// all user-facing text here makes future localisation and QA
/// much easier.
/// ──────────────────────────────────────────────────────────────
class AppStrings {
  AppStrings._();

  // ─── App / Brand ────────────────────────────────────────────
  static const String appName = 'سَنَد';
  static const String adminPanel = 'لوحة الإدارة';
  static const String appTagline = 'منصة الخدمات المنزلية';
  static const String copyright = '© 2026 سَنَد – جميع الحقوق محفوظة';
  static const String fontFamily = 'Cairo';

  // ─── Navigation / Sidebar ───────────────────────────────────
  static const String navDashboard = 'لوحة التحكم';
  static const String navOrders = 'الطلبات';
  static const String navProviders = 'المزودين';
  static const String navUsers = 'المستخدمين';
  static const String navPayments = 'المدفوعات';
  static const String navReports = 'التقارير';
  static const String navSettings = 'الإعدادات';
  static const String navActivityLog = 'سجل النشاطات';
  static const String navServices = 'إدارة الخدمات';
  static const String navNotifications = 'إدارة الإشعارات';
  static const String navContent = 'إدارة المحتوى';
  static const String navAdmins = 'إدارة المديرين';

  // ─── Auth ───────────────────────────────────────────────────
  static const String login = 'تسجيل الدخول';
  static const String logout = 'تسجيل الخروج';
  static const String username = 'رقم الهاتف';
  static const String password = 'كلمة المرور';
  static const String rememberMe = 'تذكرني';
  static const String forgotPassword = 'نسيت كلمة المرور';
  static const String resetPassword = 'إعادة تعيين كلمة المرور';
  static const String newPassword = 'كلمة المرور الجديدة';
  static const String confirmPassword = 'تأكيد كلمة المرور';
  static const String loginWelcome = 'مرحباً بك في لوحة إدارة سَنَد';
  static const String loginSubtitle = 'قم بتسجيل الدخول للمتابعة';
  static const String invalidCredentials = 'اسم المستخدم أو كلمة المرور غير صحيحة';
  static const String sessionExpired = 'انتهت صلاحية الجلسة، يرجى تسجيل الدخول مجدداً';
  static const String email = 'البريد الإلكتروني';

  // ─── Dashboard KPIs ─────────────────────────────────────────
  static const String totalOrders = 'إجمالي الطلبات';
  static const String delayedOrders = 'الطلبات المتأخرة';
  static const String averageAssignment = 'متوسط التعيين';
  static const String activeUsers = 'المستخدمين النشطين';
  static const String serviceProviders = 'مزودي الخدمة';
  static const String underReviewCount = 'قيد المراجعة';
  static const String ongoingOrders = 'طلبات جارية';
  static const String completedOrders = 'طلبات مكتملة';
  static const String totalRevenue = 'إجمالي الإيرادات';
  static const String providerReturns = 'عوائد المزودين';
  static const String todayOrders = 'طلبات اليوم';
  static const String monthlyOrders = 'الطلبات الشهرية';
  static const String averageOrderValue = 'متوسط قيمة الطلب';
  static const String growthRate = 'نسبة النمو';
  static const String dashboardOverview = 'نظرة عامة';
  static const String recentOrders = 'أحدث الطلبات';
  static const String topProviders = 'أفضل المزودين';
  static const String revenueChart = 'مخطط الإيرادات';
  static const String ordersByService = 'الطلبات حسب الخدمة';
  static const String ordersByCity = 'الطلبات حسب المدينة';

  // ─── Orders ─────────────────────────────────────────────────
  static const String ordersManagement = 'إدارة الطلبات';
  static const String orderDetails = 'تفاصيل الطلب';
  static const String orderNumber = 'رقم الطلب';
  static const String customer = 'العميل';
  static const String service = 'الخدمة';
  static const String provider = 'المزود';
  static const String location = 'الموقع';
  static const String dateTime = 'التاريخ والوقت';
  static const String price = 'السعر';
  static const String status = 'الحالة';
  static const String actions = 'إجراءات';
  static const String pending = 'قيد الانتظار';
  static const String assigning = 'جاري التعيين';
  static const String inProgress = 'قيد التنفيذ';
  static const String completed = 'تم الانتهاء';
  static const String cancelled = 'الملغاة';
  static const String orderTimeline = 'الجدول الزمني';
  static const String assignProvider = 'تعيين مزود';
  static const String cancelOrder = 'إلغاء الطلب';
  static const String cancellationReason = 'سبب الإلغاء';
  static const String orderNotes = 'ملاحظات الطلب';
  static const String paymentMethod = 'طريقة الدفع';
  static const String cash = 'نقداً';
  static const String online = 'إلكتروني';
  static const String totalAmount = 'المبلغ الإجمالي';
  static const String commission = 'العمولة';
  static const String providerShare = 'حصة المزود';
  static const String orderCreated = 'تم إنشاء الطلب';
  static const String providerAssigned = 'تم تعيين المزود';
  static const String serviceStarted = 'بدأت الخدمة';
  static const String serviceCompleted = 'اكتملت الخدمة';
  static const String orderCancelled = 'تم إلغاء الطلب';
  static const String allOrders = 'جميع الطلبات';

  // ─── Providers ──────────────────────────────────────────────
  static const String providersManagement = 'إدارة المزودين';
  static const String addProvider = 'إضافة مزود';
  static const String editProvider = 'تعديل بيانات المزود';
  static const String providerDetails = 'تفاصيل المزود';
  static const String name = 'الاسم';
  static const String fullName = 'الاسم الكامل';
  static const String phoneNumber = 'رقم الهاتف';
  static const String services = 'الخدمات';
  static const String experience = 'الخبرة';
  static const String commissionRate = 'العمولة';
  static const String performance = 'الأداء';
  static const String active = 'نشط';
  static const String suspended = 'موقوف';
  static const String underReview = 'تحت المراجعة';
  static const String manualAssignment = 'تعيين يدوي';
  static const String manualAssignmentReason = 'سبب التعيين اليدوي';
  static const String rating = 'التقييم';
  static const String completedOrdersCount = 'عدد الطلبات المكتملة';
  static const String suspendProvider = 'إيقاف المزود';
  static const String activateProvider = 'تفعيل المزود';
  static const String suspensionReason = 'سبب الإيقاف';
  static const String idNumber = 'رقم الهوية';
  static const String city = 'المدينة';
  static const String address = 'العنوان';
  static const String joinDate = 'تاريخ الانضمام';
  static const String documents = 'المستندات';
  static const String approveProvider = 'اعتماد المزود';
  static const String rejectProvider = 'رفض المزود';
  static const String yearsExperience = 'سنوات الخبرة';
  static const String availableAreas = 'مناطق التغطية';

  // ─── Users ──────────────────────────────────────────────────
  static const String usersManagement = 'إدارة المستخدمين';
  static const String userDetails = 'تفاصيل المستخدم';
  static const String blocked = 'محظور';
  static const String block = 'حظر';
  static const String unblock = 'إلغاء الحظر';
  static const String contactInfo = 'معلومات الاتصال';
  static const String registrationDate = 'تاريخ التسجيل';
  static const String ordersCount = 'عدد الطلبات';
  static const String blockReason = 'سبب الحظر';
  static const String userOrders = 'طلبات المستخدم';
  static const String lastActive = 'آخر نشاط';

  // ─── Services ───────────────────────────────────────────────
  static const String servicesManagement = 'إدارة الخدمات';
  static const String mainServices = 'الخدمات الرئيسية';
  static const String subServices = 'الخدمات الفرعية';
  static const String addService = 'إضافة خدمة';
  static const String editService = 'تعديل خدمة';
  static const String displayOrder = 'ترتيب العرض';
  static const String showOnHome = 'عرض في الرئيسية';
  static const String icon = 'الأيقونة';
  static const String basePrice = 'السعر الأساسي';
  static const String expectedDuration = 'المدة المتوقعة';
  static const String serviceDescription = 'وصف الخدمة';
  static const String serviceImage = 'صورة الخدمة';
  static const String isActive = 'مفعّل';
  static const String minutes = 'دقيقة';
  static const String hours = 'ساعة';

  // ─── Financial / Reports ────────────────────────────────────
  static const String financialReports = 'التقارير المالية';
  static const String totalCommissions = 'إجمالي العمولات';
  static const String averageOrderAmount = 'متوسط قيمة الطلب';
  static const String netProfit = 'صافي الربح';
  static const String closeCycle = 'إغلاق الدورة';
  static const String accountingSettlement = 'تسوية محاسبية';
  static const String additions = 'إضافات';
  static const String deductions = 'خصومات';
  static const String settlementDetails = 'تفاصيل التسوية';
  static const String providerName = 'اسم المزود';
  static const String totalEarnings = 'إجمالي الأرباح';
  static const String deductedCommission = 'العمولة المخصومة';
  static const String netAmount = 'المبلغ الصافي';
  static const String paymentStatus = 'حالة الدفع';
  static const String paid = 'مدفوع';
  static const String unpaid = 'غير مدفوع';
  static const String partiallyPaid = 'مدفوع جزئياً';
  static const String cycleStartDate = 'بداية الدورة';
  static const String cycleEndDate = 'نهاية الدورة';
  static const String exportReport = 'تصدير التقرير';
  static const String revenueOverTime = 'الإيرادات عبر الزمن';
  static const String ordersOverTime = 'الطلبات عبر الزمن';

  // ─── Settings ───────────────────────────────────────────────
  static const String systemSettings = 'إعدادات النظام';
  static const String notifications = 'الإشعارات';
  static const String general = 'عام';
  static const String cities = 'المدن';
  static const String commissions = 'العمولات';
  static const String saveChanges = 'حفظ التغييرات';
  static const String changesSaved = 'تم حفظ التغييرات بنجاح';
  static const String notificationTemplates = 'قوالب الإشعارات';
  static const String notificationTitle = 'عنوان الإشعار';
  static const String notificationBody = 'نص الإشعار';
  static const String sendNotification = 'إرسال إشعار';
  static const String sendToAll = 'إرسال للجميع';
  static const String targetAudience = 'الفئة المستهدفة';
  static const String allUsers = 'جميع المستخدمين';
  static const String allProviders = 'جميع المزودين';

  // ─── Activity Log ───────────────────────────────────────────
  static const String activityLog = 'سجل النشاطات';
  static const String export = 'تصدير';
  static const String timeRange = 'النطاق الزمني';
  static const String responsibleAdmin = 'المدير المسؤول';
  static const String actionType = 'نوع الإجراء';
  static const String ipAddress = 'عنوان IP';
  static const String successful = 'ناجح';
  static const String failed = 'فشل';
  static const String timestamp = 'الوقت';
  static const String description = 'الوصف';
  static const String allActions = 'جميع الإجراءات';
  static const String loginAction = 'تسجيل دخول';
  static const String updateAction = 'تحديث';
  static const String createAction = 'إنشاء';
  static const String deleteAction = 'حذف';
  static const String statusChangeAction = 'تغيير حالة';

  // ─── Questionnaire Builder ──────────────────────────────────
  static const String questionnaireBuilder = 'بناء الاستبيان';
  static const String questionText = 'نص السؤال';
  static const String responseType = 'نوع الاستجابة';
  static const String options = 'خيارات';
  static const String additionalPrice = 'سعر إضافي';
  static const String mandatory = 'إلزامي';
  static const String addQuestion = 'إضافة سؤال';
  static const String editQuestion = 'تعديل السؤال';
  static const String deleteQuestion = 'حذف السؤال';
  static const String textResponse = 'نص حر';
  static const String singleChoice = 'اختيار واحد';
  static const String multipleChoice = 'اختيار متعدد';
  static const String numericResponse = 'رقمي';
  static const String yesNo = 'نعم / لا';
  static const String imageUpload = 'رفع صورة';
  static const String questionOrder = 'ترتيب السؤال';
  static const String addOption = 'إضافة خيار';
  static const String optionText = 'نص الخيار';

  // ─── Common / Shared ────────────────────────────────────────
  static const String search = 'بحث';
  static const String filter = 'تصفية';
  static const String show = 'عرض';
  static const String edit = 'تعديل';
  static const String delete = 'حذف';
  static const String cancel = 'إلغاء';
  static const String save = 'حفظ';
  static const String confirm = 'تأكيد';
  static const String add = 'إضافة';
  static const String upload = 'تحميل';
  static const String preview = 'معاينة';
  static const String close = 'إغلاق';
  static const String yes = 'نعم';
  static const String no = 'لا';
  static const String ok = 'حسناً';
  static const String next = 'التالي';
  static const String previous = 'السابق';
  static const String back = 'رجوع';
  static const String refresh = 'تحديث';
  static const String loading = 'جاري التحميل...';
  static const String noData = 'لا توجد بيانات';
  static const String noResults = 'لا توجد نتائج';
  static const String error = 'خطأ';
  static const String success = 'تم بنجاح';
  static const String warning = 'تحذير';
  static const String info = 'معلومة';
  static const String required = 'مطلوب';
  static const String optional = 'اختياري';
  static const String all = 'الكل';
  static const String from = 'من';
  static const String to = 'إلى';
  static const String date = 'التاريخ';
  static const String time = 'الوقت';
  static const String today = 'اليوم';
  static const String yesterday = 'أمس';
  static const String lastWeek = 'الأسبوع الماضي';
  static const String lastMonth = 'الشهر الماضي';
  static const String lastYear = 'السنة الماضية';
  static const String custom = 'مخصص';
  static const String selectDate = 'اختر التاريخ';
  static const String selectTime = 'اختر الوقت';
  static const String rowsPerPage = 'عدد الصفوف لكل صفحة';
  static const String of_ = 'من';
  static const String page = 'صفحة';
  static const String total = 'الإجمالي';
  static const String details = 'التفاصيل';
  static const String more = 'المزيد';
  static const String less = 'أقل';
  static const String apply = 'تطبيق';
  static const String reset = 'إعادة ضبط';
  static const String clearAll = 'مسح الكل';
  static const String selectAll = 'تحديد الكل';
  static const String selected = 'محدد';
  static const String downloadPdf = 'تحميل PDF';
  static const String downloadExcel = 'تحميل Excel';
  static const String print_ = 'طباعة';
  static const String copy = 'نسخ';
  static const String copied = 'تم النسخ';
  static const String share = 'مشاركة';
  static const String sortBy = 'ترتيب حسب';
  static const String ascending = 'تصاعدي';
  static const String descending = 'تنازلي';

  // ─── Confirmation Dialogs ───────────────────────────────────
  static const String confirmDelete = 'هل أنت متأكد من الحذف؟';
  static const String confirmCancel = 'هل أنت متأكد من الإلغاء؟';
  static const String confirmBlock = 'هل أنت متأكد من حظر هذا المستخدم؟';
  static const String confirmUnblock = 'هل أنت متأكد من إلغاء حظر هذا المستخدم؟';
  static const String confirmSuspend = 'هل أنت متأكد من إيقاف هذا المزود؟';
  static const String confirmActivate = 'هل أنت متأكد من تفعيل هذا المزود؟';
  static const String confirmLogout = 'هل أنت متأكد من تسجيل الخروج؟';
  static const String confirmCloseCycle = 'هل أنت متأكد من إغلاق الدورة المالية؟';
  static const String actionCannotBeUndone = 'لا يمكن التراجع عن هذا الإجراء';

  // ─── Validation Messages ────────────────────────────────────
  static const String fieldRequired = 'هذا الحقل مطلوب';
  static const String invalidPhone = 'رقم الهاتف غير صالح';
  static const String invalidEmail = 'البريد الإلكتروني غير صالح';
  static const String passwordTooShort = 'كلمة المرور قصيرة جداً';
  static const String passwordsDoNotMatch = 'كلمات المرور غير متطابقة';
  static const String invalidValue = 'قيمة غير صالحة';
  static const String maxLengthExceeded = 'تم تجاوز الحد الأقصى للطول';

  // ─── Misc ───────────────────────────────────────────────────
  static const String welcomeBack = 'مرحباً بعودتك';
  static const String admin = 'مدير';
  static const String superAdmin = 'مدير عام';
  static const String profile = 'الملف الشخصي';
  static const String noNotifications = 'لا توجد إشعارات جديدة';
  static const String markAllRead = 'تعليم الكل كمقروء';
  static const String viewAll = 'عرض الكل';
  static const String version = 'الإصدار';
}
