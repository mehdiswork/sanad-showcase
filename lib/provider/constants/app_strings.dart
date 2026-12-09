/// Centralized Arabic UI strings for the Sanad Provider (سَنَد) application.
///
/// All user-facing text is defined here for consistency and
/// easy future localization.
class AppStrings {
  AppStrings._();

  // ═══════════════════════════════════════════════════════════
  // ─── General / Common ─────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String appName = 'سَنَد';
  static const String appNameProvider = 'سَنَد - نسخة المزود';
  static const String tagline = 'حلك للأبد';
  static const String providerLabel = 'مزود الخدمة';
  static const String confirm = 'تأكيد';
  static const String cancel = 'إلغاء';
  static const String save = 'حفظ';
  static const String edit = 'تعديل';
  static const String delete = 'حذف';
  static const String close = 'إغلاق';
  static const String done = 'تم';
  static const String ok = 'حسناً';
  static const String yes = 'نعم';
  static const String no = 'لا';
  static const String send = 'إرسال';
  static const String retry = 'إعادة المحاولة';
  static const String loading = 'جاري التحميل...';
  static const String filter = 'فلتر';
  static const String clearFilter = 'مسح الفلتر';
  static const String or = 'أو';
  static const String currency = '₪';
  static const String call = 'اتصال';

  // ═══════════════════════════════════════════════════════════
  // ─── Error / Status Messages ──────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String error = 'خطأ';
  static const String connectionError = 'خطأ في الاتصال بالخادم';
  static const String connectionFailed = 'فشل الاتصال بالخادم';
  static const String serverError = 'حدث خطأ';
  static const String saveFailed = 'فشل الحفظ';
  static const String tryAgainLater = 'يرجى المحاولة لاحقاً';

  // ═══════════════════════════════════════════════════════════
  // ─── Splash ───────────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String splashTagline = 'حلك للابد';

  // ═══════════════════════════════════════════════════════════
  // ─── Auth — Login ─────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String login = 'تسجيل الدخول';
  static const String phoneNumber = 'رقم الهاتف';
  static const String password = 'كلمة المرور';
  static const String enterPassword = 'أدخل كلمة المرور';
  static const String enterPhone = 'يرجى إدخال رقم الهاتف';
  static const String enterPasswordRequired = 'يرجى إدخال كلمة المرور';
  static const String loginFailed = 'فشل تسجيل الدخول';
  static const String forgotPassword = 'نسيت كلمة المرور؟';
  static const String iAmCustomer = 'أنا مستخدم (عميل)';
  static const String customerApp = 'تطبيق العملاء';
  static const String customerAppMsg = 'للدخول كعميل، يرجى تحميل تطبيق "سند - Sanad" من متجر التطبيقات';

  // ═══════════════════════════════════════════════════════════
  // ─── Auth — Forgot Password ───────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String resetPassword = 'استعادة كلمة المرور';
  static const String enterRegisteredPhone = 'أدخل رقم هاتفك المسجل';
  static const String sendVerificationCode = 'إرسال رمز التحقق';
  static const String verificationSentTo = 'تم إرسال رمز التحقق إلى';
  static const String enterVerificationCode = 'أدخل رمز التحقق';
  static const String enterFullCode = 'يرجى إدخال رمز التحقق كاملاً';
  static const String incorrectCode = 'رمز غير صحيح';
  static const String verify = 'تحقق';
  static const String newPassword = 'كلمة المرور الجديدة';
  static const String confirmNewPassword = 'تأكيد كلمة المرور الجديدة';
  static const String enterNewPassword = 'أدخل كلمة المرور الجديدة';
  static const String passwordsDoNotMatch = 'كلمتا المرور غير متطابقتين';
  static const String passwordChangedSuccess = 'تم تغيير كلمة المرور بنجاح';
  static const String sendCodeSubtitle = 'سنرسل لك رمز تحقق لاستعادة كلمة المرور';
  static const String connectionErrorShort = 'خطأ في الاتصال';

  // ═══════════════════════════════════════════════════════════
  // ─── Navigation ───────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String home = 'الرئيسية';
  static const String incoming = 'الواردة';
  static const String active = 'النشطة';
  static const String wallet = 'المحفظة';
  static const String myAccount = 'حسابي';

  // ═══════════════════════════════════════════════════════════
  // ─── Dashboard / Home ─────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String dailySummary = 'إليك ملخص أدائك اليوم';
  static const String incomingRequests = 'طلبات واردة';
  static const String inProgress = 'قيد التنفيذ';
  static const String completedToday = 'مكتملة اليوم';
  static const String todayEarnings = 'أرباح اليوم';
  static const String overallRating = 'تقييمك العام';
  static const String currentCommissionRate = 'نسبة العمولة الحالية';
  static const String available = 'متاح';
  static const String unavailable = 'متوقف';
  static const String exitApp = 'الخروج من التطبيق';
  static const String exitAppConfirm = 'هل تريد الخروج من التطبيق؟';

  // ═══════════════════════════════════════════════════════════
  // ─── Incoming Requests ────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String incomingRequestsTitle = 'الطلبات الواردة';
  static const String noIncomingRequests = 'لا توجد طلبات واردة';
  static const String willNotifyOnNew = 'سيتم إشعارك عند وصول طلبات جديدة';
  static const String requestAccepted = 'تم قبول الطلب بنجاح';
  static const String requestRejected = 'تم رفض الطلب';
  static const String rejectRequest = 'رفض الطلب';
  static const String enterRejectionReason = 'يرجى إدخال سبب الرفض';
  static const String rejectionReasonHint = 'سبب الرفض...';
  static const String cancelRejection = 'إلغاء الرفض';
  static const String confirmRejection = 'تأكيد الرفض';
  static const String rejection = 'الرفض';
  static const String timeExpired = 'انتهى الوقت';

  // ═══════════════════════════════════════════════════════════
  // ─── Request Details ──────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String requestDetails = 'تفاصيل الطلب';
  static const String requestDescription = 'وصف الطلب';
  static const String financialDetails = 'التفاصيل المالية';
  static const String servicePrice = 'سعر الخدمة';
  static const String platformCommission = 'عمولة المنصة';
  static const String netProfit = 'صافي الربح';
  static const String costAfterInspection = 'سيتم تحديد التكلفة بعد المعاينة';
  static const String reject = 'رفض';
  static const String acceptRequest = 'قبول الطلب';
  static const String waitingToStart = 'بانتظار البدء';
  static const String cost = 'التكلفة';
  static const String tapToShowMap = 'اضغط لعرض الموقع على الخريطة';
  static const String noAddress = 'لا يوجد عنوان';

  // ═══════════════════════════════════════════════════════════
  // ─── Request In Progress ──────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String serviceExecution = 'تنفيذ الخدمة';
  static const String executing = 'جارٍ التنفيذ';
  static const String serviceLocation = 'موقع الخدمة';
  static const String customerNotes = 'ملاحظات العميل';
  static const String endService = 'إنهاء الخدمة';
  static const String technicalSupport = 'الدعم الفني';
  static const String contactSupport = 'تواصل مع الدعم';

  // ═══════════════════════════════════════════════════════════
  // ─── Completion Modal ─────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String completionDetails = 'تفاصيل تكلفة الخدمة المنجزة';
  static const String sanadCommission = 'عمولة سَنَد';
  static const String netAmountForYou = 'صافي المبلغ لك';
  static const String notesOptional = 'ملاحظات (اختياري)';
  static const String addServiceNotes = 'أضف ملاحظات حول الخدمة...';
  static const String confirmCompletion = 'تأكيد الإنهاء';
  static const String serviceCompletedSuccess = 'تم إنهاء الخدمة بنجاح';

  // ═══════════════════════════════════════════════════════════
  // ─── Active Orders ────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String activeOrders = 'الطلبات النشطة';
  static const String noActiveOrders = 'لا توجد طلبات نشطة';
  static const String ordersAfterAccept = 'ستظهر هنا الطلبات بعد قبولها';
  static const String startExecution = 'بدء التنفيذ';
  static const String startExecutionFailed = 'فشل بدء التنفيذ';
  static const String startExecutionError = 'حدث خطأ أثناء بدء التنفيذ';

  // ═══════════════════════════════════════════════════════════
  // ─── Profile ──────────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String profile = 'الملف الشخصي';
  static const String logout = 'خروج';
  static const String personalInfo = 'المعلومات الشخصية';
  static const String name = 'الاسم';
  static const String idNumber = 'رقم الهوية';
  static const String locationAndCoverage = 'الموقع والتغطية';
  static const String city = 'المدينة';
  static const String neighborhood = 'الحي';
  static const String coveredAreas = 'المناطق المغطاة';
  static const String documentsTitle = 'المستندات والوثائق';
  static const String idPhoto = 'صورة الهوية';
  static const String idPhotoHint = 'ارفع صورة واضحة لهويتك الشخصية';
  static const String licenseCertificate = 'رخصة / مؤهل';
  static const String licenseCertificateHint = 'ارفع صورة الرخصة أو المؤهل المهني';
  static const String professionalDetails = 'التفاصيل المهنية';
  static const String serviceTypes = 'أنواع الخدمات';
  static const String yearsOfExperience = 'سنوات الخبرة';
  static const String internetAvailability = 'توفر الإنترنت';
  static const String homeAndWork = 'المنزل والعمل';
  static const String homeOnly = 'المنزل فقط';
  static const String commissionRate = 'نسبة العمولة';
  static const String editData = 'تعديل البيانات';
  static const String ratingsAndReviews = 'التقييمات والمراجعات';
  static const String serviceHistory = 'سجل الخدمات';
  static const String availabilitySettings = 'إعدادات التوافر';
  static const String bankAccountData = 'بيانات الحساب البنكي';
  static const String changePassword = 'تغيير كلمة المرور';
  static const String aboutApp = 'عن التطبيق';
  static const String photoUpdated = 'تم تحديث الصورة';
  static const String photoUploadFailed = 'فشل رفع الصورة';
  static const String documentUploaded = 'تم رفع المستند بنجاح';
  static const String documentUploadFailed = 'فشل رفع المستند';
  static const String logoutConfirm = 'هل تريد تسجيل الخروج؟';
  static const String logoutAction = 'تسجيل الخروج';

  // ── Document Status Labels ─────────────────────────────────
  static const String accepted = 'مقبول';
  static const String rejected = 'مرفوض';
  static const String underReview = 'قيد المراجعة';
  static const String notUploaded = 'لم يُرفع';

  // ═══════════════════════════════════════════════════════════
  // ─── Edit Profile ─────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String editProfile = 'تعديل الملف الشخصي';
  static const String savedSuccess = 'تم حفظ التعديلات بنجاح';
  static const String offersOutsideHome = 'أقدم الخدمة خارج المنزل أيضاً';
  static const String atHomeAndWork = 'في المنزل ومقر العمل';
  static const String atHomeOnly = 'في المنزل فقط';
  static const String addArea = 'إضافة منطقة';
  static const String serviceDetails = 'تفاصيل الخدمات';
  static const String addService = 'إضافة خدمة';
  static const String selectService = 'اختر خدمة';
  static const String allServicesAdded = 'تمت إضافة جميع الخدمات المتاحة';
  static const String allAreasAdded = 'تمت إضافة جميع المناطق المتاحة';
  static const String selectArea = 'اختر منطقة';

  // ═══════════════════════════════════════════════════════════
  // ─── Change Password ──────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String changePasswordSubtitle = 'يرجى إدخال كلمة المرور الحالية وكلمة المرور الجديدة';
  static const String currentPassword = 'كلمة المرور الحالية';
  static const String enterCurrentPassword = 'يرجى إدخال كلمة المرور الحالية';
  static const String enterNewPasswordRequired = 'يرجى إدخال كلمة المرور الجديدة';
  static const String confirmPasswordRequired = 'يرجى تأكيد كلمة المرور';

  // ═══════════════════════════════════════════════════════════
  // ─── Contact Support ──────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String howCanWeHelp = 'كيف يمكننا مساعدتك؟';
  static const String supportAvailable = 'فريق الدعم الفني متاح لمساعدتك';
  static const String chooseContactMethod = 'اختر طريقة التواصل المناسبة لك';
  static const String whatsapp = 'واتساب';
  static const String whatsappHint = 'تواصل معنا عبر الواتساب للحصول على رد سريع';
  static const String phoneCall = 'اتصال هاتفي';
  static const String emailLabel = 'البريد الإلكتروني';
  static const String supportTip = 'نصيحة';
  static const String supportTipMsg = 'للحصول على رد أسرع، تواصل عبر الواتساب مع ذكر رقم هاتفك المسجل في التطبيق';
  static const String whatsappGreeting = 'مرحباً، أنا مقدم خدمة في تطبيق سند وأحتاج مساعدة';
  static const String supportEmailSubject = 'دعم فني - مقدم خدمة';

  // ═══════════════════════════════════════════════════════════
  // ─── About App ────────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String aboutAppTitle = 'عن التطبيق';
  static const String forServiceProviders = 'لمقدمي الخدمات';
  static const String aboutSanad = 'عن سَنَد';
  static const String aboutSanadDesc = 'تطبيق سَنَد هو منصة متكاملة تربط بين العملاء ومقدمي خدمات الصيانة المنزلية في فلسطين';
  static const String aboutSanadDesc2 = 'نوفر لك فرصة العمل المرنة وكسب الدخل من خلال تقديم خدماتك المهنية';
  static const String howAppWorks = 'كيف يعمل التطبيق';
  static const String howStep1 = 'تصلك طلبات العملاء في منطقتك';
  static const String howStep2 = 'تقبل الطلبات المناسبة لك';
  static const String howStep3 = 'تقدم الخدمة وتكسب المال';
  static const String howStep4 = 'يتم تحويل أرباحك دوريًا بعد خصم العمولة';
  static const String appFeatures = 'مميزات التطبيق';
  static const String feature1 = 'استقبال طلبات العملاء تلقائياً';
  static const String feature2 = 'إدارة مواعيدك بمرونة';
  static const String feature3 = 'تتبع أرباحك ومستحقاتك';
  static const String feature4 = 'تقييمات العملاء لتحسين أدائك';
  static const String feature5 = 'دعم فني متواصل';
  static const String termsAndConditions = 'الشروط والأحكام';
  static const String privacyPolicy = 'سياسة الخصوصية';
  static const String allRightsReserved = 'جميع الحقوق محفوظة';

  // ═══════════════════════════════════════════════════════════
  // ─── Wallet ───────────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String walletTitle = 'المحفظة';
  static const String currentBalance = 'الرصيد الحالي';
  static const String withdrawRequest = 'طلب سحب';
  static const String recentTransactions = 'المعاملات الأخيرة';
  static const String noTransactions = 'لا توجد معاملات بعد';
  static const String totalCommissions = 'مجموع العمولات';
  static const String completed = 'مكتملة';
  static const String collected = 'المحصّل';
  static const String commission = 'العمولة';
  static const String netAmount = 'الصافي';
  static const String withdrawSuccess = 'تم إرسال طلب السحب بنجاح';
  static const String withdrawFailed = 'فشل طلب السحب';
  static const String amountExceedsBalance = 'المبلغ أكبر من الرصيد المتاح';

  // ═══════════════════════════════════════════════════════════
  // ─── Payment Methods ──────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String bankAccountTitle = 'بيانات الحساب البنكي';
  static const String bank = 'البنك';
  static const String selectBank = 'اختر البنك';
  static const String accountHolderName = 'اسم صاحب الحساب';
  static const String accountHolderHint = 'أدخل الاسم كما في الحساب البنكي';
  static const String ibanNumber = 'رقم الآيبان (IBAN)';
  static const String ibanHint = 'رقم الحساب الدولي المكون من 24 خانة';
  static const String dataSecure = 'بياناتك آمنة';
  static const String dataSecureMsg = 'نستخدم تشفير SSL لحماية بياناتك البنكية';
  static const String saveData = 'حفظ البيانات';
  static const String fillAllFields = 'يرجى ملء جميع الحقول';
  static const String bankDataSaved = 'تم حفظ البيانات البنكية بنجاح';

  // ═══════════════════════════════════════════════════════════
  // ─── Ratings ──────────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String ratingsTitle = 'التقييمات والمراجعات';
  static const String noRatingsYet = 'لا توجد تقييمات بعد';

  // ═══════════════════════════════════════════════════════════
  // ─── Service History ──────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String serviceHistoryTitle = 'سجل الخدمات';
  static const String noCompletedServices = 'لا توجد خدمات مكتملة بعد';
  static const String successDone = 'تم بنجاح';

  // ═══════════════════════════════════════════════════════════
  // ─── Notifications ────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String notifications = 'الإشعارات';
  static const String markAllRead = 'تعليم الكل كمقروء';
  static const String allMarkedRead = 'تم تعليم جميع الإشعارات كمقروءة';
  static const String noNotifications = 'لا توجد إشعارات';
  static const String notificationsWillAppear = 'ستظهر إشعاراتك هنا عند وصولها';
  static const String today = 'اليوم';
  static const String yesterday = 'أمس';
  static const String newLabel = 'جديد';
  static const String now = 'الآن';
  static const String minuteAgo = 'منذ دقيقة';
  static const String hourAgo = 'منذ ساعة';
  static const String daysAgo = 'منذ أيام';
  static const String other = 'أخرى';

  // ═══════════════════════════════════════════════════════════
  // ─── Availability Settings ────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String availabilitySettingsTitle = 'إعدادات التوافر';
  static const String onlineNow = 'متصل الآن';
  static const String clientsCanSeeYou = 'يمكن للعملاء رؤيتك';
  static const String youAreOffline = 'أنت غير متصل';
  static const String availableForRequests = 'متاح لاستقبال طلبات';
  static const String willReceiveRequests = 'سيتم إرسال طلبات جديدة إليك';
  static const String wontReceiveRequests = 'لن تتلقى طلبات جديدة';
  static const String workHours = 'ساعات العمل';
  static const String from = 'من';
  static const String to = 'إلى';
  static const String workDays = 'أيام العمل';
  static const String coverageAreas = 'مناطق التغطية';
  static const String saveSettings = 'حفظ الإعدادات';
  static const String settingsSaved = 'تم حفظ الإعدادات';

  // ── Day names ──────────────────────────────────────────────
  static const String sunday = 'الأحد';
  static const String monday = 'الاثنين';
  static const String tuesday = 'الثلاثاء';
  static const String wednesday = 'الأربعاء';
  static const String thursday = 'الخميس';
  static const String friday = 'الجمعة';
  static const String saturday = 'السبت';

  // ═══════════════════════════════════════════════════════════
  // ─── Order / Request Status Labels ────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String statusPending = 'قيد الانتظار';
  static const String statusInProgress = 'قيد التنفيذ';
  static const String statusCompleted = 'مكتمل';
  static const String statusRejected = 'مرفوض';
  static const String statusExpired = 'منتهي';
}
