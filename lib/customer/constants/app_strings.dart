/// Comprehensive Arabic UI strings for the Sanad (سَنَد) customer application.
///
/// All user-facing text is centralized here for consistency and
/// easy future localization.
class AppStrings {
  AppStrings._();

  // ═══════════════════════════════════════════════════════════
  // ─── General / Common ─────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String appName = 'سَنَد';
  static const String tagline = 'حلك للأبد';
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
  static const String next = 'التالي';
  static const String back = 'رجوع';
  static const String skip = 'تخطي';
  static const String retry = 'إعادة المحاولة';
  static const String search = 'بحث';
  static const String filter = 'تصفية';
  static const String sort = 'ترتيب';
  static const String all = 'الكل';
  static const String loading = 'جاري التحميل...';
  static const String pleaseWait = 'يرجى الانتظار...';
  static const String currency = '₪';
  static const String share = 'مشاركة';
  static const String apply = 'تطبيق';
  static const String reset = 'إعادة تعيين';
  static const String seeAll = 'عرض الكل';
  static const String more = 'المزيد';

  // ═══════════════════════════════════════════════════════════
  // ─── Splash Screen ────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String splashSubtitle = 'خدمات منزلية بين يديك';

  // ═══════════════════════════════════════════════════════════
  // ─── Auth — Login ─────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String loginTitle = 'تسجيل الدخول';
  static const String loginSubtitle = 'مرحباً بك مجدداً في سَنَد';
  static const String phoneNumber = 'رقم الجوال';
  static const String phoneHint = 'أدخل رقم جوالك';
  static const String password = 'كلمة المرور';
  static const String passwordHint = 'أدخل كلمة المرور';
  static const String login = 'تسجيل الدخول';
  static const String forgotPassword = 'نسيت كلمة المرور؟';
  static const String noAccount = 'ليس لديك حساب؟';
  static const String createAccount = 'إنشاء حساب';
  static const String orLoginWith = 'أو سجّل الدخول عبر';
  static const String loginWithGoogle = 'تسجيل الدخول بجوجل';
  static const String loginWithApple = 'تسجيل الدخول بآبل';
  static const String rememberMe = 'تذكرني';

  // ═══════════════════════════════════════════════════════════
  // ─── Auth — Registration ──────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String registerTitle = 'إنشاء حساب جديد';
  static const String registerSubtitle = 'أنشئ حسابك للاستفادة من خدماتنا';
  static const String fullName = 'الاسم الكامل';
  static const String fullNameHint = 'أدخل اسمك الكامل';
  static const String email = 'البريد الإلكتروني';
  static const String emailHint = 'أدخل بريدك الإلكتروني';
  static const String emailOptional = 'البريد الإلكتروني (اختياري)';
  static const String city = 'المدينة';
  static const String cityHint = 'اختر مدينتك';
  static const String register = 'إنشاء الحساب';
  static const String haveAccount = 'لديك حساب بالفعل؟';
  static const String agreeToTerms = 'بالتسجيل أنت توافق على';
  static const String termsAndConditions = 'الشروط والأحكام';
  static const String and = 'و';
  static const String privacyPolicy = 'سياسة الخصوصية';
  static const String confirmPassword = 'تأكيد كلمة المرور';
  static const String confirmPasswordHint = 'أعد إدخال كلمة المرور';

  // ═══════════════════════════════════════════════════════════
  // ─── Auth — OTP Verification ──────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String otpTitle = 'التحقق من الرقم';
  static const String otpSubtitle = 'أدخل رمز التحقق المرسل إلى';
  static const String otpHint = 'أدخل رمز التحقق';
  static const String verifyCode = 'تحقق';
  static const String resendCode = 'إعادة إرسال الرمز';
  static const String resendCodeIn = 'إعادة الإرسال خلال';
  static const String seconds = 'ثانية';
  static const String didntReceiveCode = 'لم يصلك الرمز؟';
  static const String otpSent = 'تم إرسال رمز التحقق بنجاح';
  static const String otpResent = 'تم إعادة إرسال الرمز';

  // ═══════════════════════════════════════════════════════════
  // ─── Auth — Forgot Password ───────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String forgotPasswordTitle = 'نسيت كلمة المرور';
  static const String forgotPasswordSubtitle =
      'أدخل رقم جوالك وسنرسل لك رمز التحقق لإعادة تعيين كلمة المرور';
  static const String sendCode = 'إرسال الرمز';
  static const String resetPassword = 'إعادة تعيين كلمة المرور';

  // ═══════════════════════════════════════════════════════════
  // ─── Auth — Create / Reset Password ───────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String createPasswordTitle = 'إنشاء كلمة مرور جديدة';
  static const String createPasswordSubtitle =
      'أدخل كلمة مرور قوية لحماية حسابك';
  static const String newPassword = 'كلمة المرور الجديدة';
  static const String newPasswordHint = 'أدخل كلمة المرور الجديدة';
  static const String confirmNewPassword = 'تأكيد كلمة المرور الجديدة';
  static const String passwordRequirements = 'متطلبات كلمة المرور:';
  static const String passwordMinLength = '٨ أحرف على الأقل';
  static const String passwordUppercase = 'حرف كبير واحد على الأقل';
  static const String passwordLowercase = 'حرف صغير واحد على الأقل';
  static const String passwordNumber = 'رقم واحد على الأقل';
  static const String passwordSpecial = 'رمز خاص واحد على الأقل';
  static const String passwordStrength = 'قوة كلمة المرور';
  static const String passwordWeak = 'ضعيفة';
  static const String passwordMedium = 'متوسطة';
  static const String passwordStrong = 'قوية';
  static const String passwordVeryStrong = 'قوية جداً';
  static const String savePassword = 'حفظ كلمة المرور';
  static const String passwordChanged = 'تم تغيير كلمة المرور بنجاح';

  // ═══════════════════════════════════════════════════════════
  // ─── Home Screen ──────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String homeGreeting = 'مرحباً';
  static const String homeSearchHint = 'ابحث عن خدمة...';
  static const String homeCategories = 'التصنيفات';
  static const String homePopularServices = 'الخدمات الأكثر طلباً';
  static const String homeSpecialOffers = 'العروض الخاصة';
  static const String homeRecentOrders = 'طلباتك الأخيرة';
  static const String homeNearbyProviders = 'مزودو خدمة قريبون';
  static const String homeFeaturedServices = 'خدمات مميزة';
  static const String homeTopRated = 'الأعلى تقييماً';
  static const String homeNewServices = 'خدمات جديدة';
  static const String currentLocation = 'الموقع الحالي';
  static const String changeLocation = 'تغيير الموقع';
  static const String selectCity = 'اختر المدينة';

  // ═══════════════════════════════════════════════════════════
  // ─── Services ─────────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String services = 'الخدمات';
  static const String serviceDetails = 'تفاصيل الخدمة';
  static const String serviceDescription = 'وصف الخدمة';
  static const String serviceProvider = 'مزود الخدمة';
  static const String servicePrice = 'السعر';
  static const String servicePriceFrom = 'يبدأ من';
  static const String serviceRating = 'التقييم';
  static const String serviceReviews = 'التقييمات';
  static const String serviceAvailability = 'التوفر';
  static const String serviceBookNow = 'احجز الآن';
  static const String serviceSubCategories = 'الخدمات الفرعية';
  static const String serviceRelated = 'خدمات مشابهة';
  static const String serviceDuration = 'مدة الخدمة';
  static const String serviceIncluded = 'يشمل الخدمة';
  static const String serviceNotIncluded = 'غير شامل';
  static const String addToCart = 'أضف للسلة';
  static const String orderNow = 'اطلب الآن';

  // ═══════════════════════════════════════════════════════════
  // ─── Search ───────────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String searchTitle = 'البحث';
  static const String searchHint = 'ابحث عن خدمة أو مزود خدمة...';
  static const String searchRecentSearches = 'عمليات البحث الأخيرة';
  static const String searchClearRecent = 'مسح الكل';
  static const String searchSuggestions = 'اقتراحات البحث';
  static const String searchResults = 'نتائج البحث';
  static const String searchResultsCount = 'نتيجة';
  static const String searchNoResults = 'لا توجد نتائج';
  static const String searchNoResultsMessage =
      'لم نتمكن من العثور على ما تبحث عنه. جرّب كلمات مختلفة.';

  // ═══════════════════════════════════════════════════════════
  // ─── Orders ───────────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String orders = 'طلباتي';
  static const String orderDetails = 'تفاصيل الطلب';
  static const String orderNumber = 'رقم الطلب';
  static const String orderDate = 'تاريخ الطلب';
  static const String orderStatus = 'حالة الطلب';
  static const String orderTotal = 'الإجمالي';
  static const String orderSubtotal = 'المجموع الفرعي';
  static const String orderDiscount = 'الخصم';
  static const String orderTax = 'الضريبة';
  static const String orderServiceFee = 'رسوم الخدمة';
  static const String orderPaymentMethod = 'طريقة الدفع';
  static const String orderNotes = 'ملاحظات';
  static const String orderNotesHint = 'أضف ملاحظات للطلب...';
  static const String orderTimeline = 'مسار الطلب';
  static const String orderCancel = 'إلغاء الطلب';
  static const String orderCancelConfirm = 'هل أنت متأكد من إلغاء هذا الطلب؟';
  static const String orderCancelReason = 'سبب الإلغاء';
  static const String orderReorder = 'إعادة الطلب';
  static const String orderRateService = 'تقييم الخدمة';
  static const String orderTrack = 'تتبع الطلب';
  static const String orderActive = 'الطلبات النشطة';
  static const String orderCompleted = 'المكتملة';
  static const String orderCancelled = 'الملغاة';

  // Order Statuses
  static const String statusUnderReview = 'قيد المراجعة';
  static const String statusWaitingAssignment = 'بانتظار التعيين';
  static const String statusWaitingAcceptance = 'بانتظار قبول المزود';
  static const String statusAccepted = 'مقبول';
  static const String statusInProgress = 'قيد التنفيذ';
  static const String statusCompleted = 'مكتمل';
  static const String statusCancelled = 'ملغي';

  // ═══════════════════════════════════════════════════════════
  // ─── Order Placement ──────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String orderPlacementTitle = 'تفاصيل الحجز';
  static const String selectDate = 'اختر التاريخ';
  static const String selectTime = 'اختر الوقت';
  static const String selectAddress = 'اختر العنوان';
  static const String addAddress = 'إضافة عنوان';
  static const String addressDetails = 'تفاصيل العنوان';
  static const String addressHint = 'أدخل العنوان بالتفصيل';
  static const String promoCode = 'رمز الخصم';
  static const String promoCodeHint = 'أدخل رمز الخصم';
  static const String applyPromo = 'تطبيق';
  static const String placeOrder = 'تأكيد الطلب';
  static const String orderSummary = 'ملخص الطلب';
  static const String payOnDelivery = 'الدفع عند الاستلام';
  static const String onlinePayment = 'الدفع الإلكتروني';
  static const String paymentMethod = 'طريقة الدفع';
  static const String selectPaymentMethod = 'اختر طريقة الدفع';
  static const String cash = 'نقداً';

  // ═══════════════════════════════════════════════════════════
  // ─── Order Success Modal ──────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String orderSuccess = 'تم تقديم طلبك بنجاح!';
  static const String orderSuccessMessage =
      'سيتم مراجعة طلبك وتأكيده في أقرب وقت. يمكنك متابعة حالة الطلب من صفحة طلباتي.';
  static const String goToOrders = 'الذهاب لطلباتي';
  static const String backToHome = 'العودة للرئيسية';

  // ═══════════════════════════════════════════════════════════
  // ─── Date & Time Picker ───────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String datePickerTitle = 'اختر التاريخ';
  static const String timePickerTitle = 'اختر الوقت';
  static const String morning = 'صباحاً';
  static const String afternoon = 'ظهراً';
  static const String evening = 'مساءً';
  static const String today = 'اليوم';
  static const String tomorrow = 'غداً';

  // ═══════════════════════════════════════════════════════════
  // ─── Offers ───────────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String specialOffers = 'العروض الخاصة';
  static const String offerDetails = 'تفاصيل العرض';
  static const String offerValidUntil = 'صالح حتى';
  static const String offerDiscount = 'خصم';
  static const String offerUseNow = 'استخدم الآن';
  static const String offerTerms = 'شروط العرض';
  static const String filterByCategory = 'تصفية حسب التصنيف';
  static const String filterByPrice = 'تصفية حسب السعر';
  static const String filterByRating = 'تصفية حسب التقييم';
  static const String filterByDiscount = 'تصفية حسب الخصم';
  static const String noOffersAvailable = 'لا توجد عروض متاحة حالياً';

  // ═══════════════════════════════════════════════════════════
  // ─── Notifications ────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String notifications = 'الإشعارات';
  static const String notificationSettings = 'إعدادات الإشعارات';
  static const String markAllRead = 'تحديد الكل كمقروء';
  static const String deleteAllNotifications = 'حذف جميع الإشعارات';
  static const String newNotification = 'إشعار جديد';
  static const String notificationOrderUpdate = 'تحديث الطلب';
  static const String notificationPromo = 'عرض خاص';
  static const String notificationSystem = 'إشعار النظام';

  // ═══════════════════════════════════════════════════════════
  // ─── Profile ──────────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String profile = 'حسابي';
  static const String editProfile = 'تعديل الملف الشخصي';
  static const String personalInfo = 'المعلومات الشخصية';
  static const String changePassword = 'تغيير كلمة المرور';
  static const String currentPassword = 'كلمة المرور الحالية';
  static const String changePhoto = 'تغيير الصورة';
  static const String takePhoto = 'التقاط صورة';
  static const String chooseFromGallery = 'اختيار من المعرض';
  static const String removePhoto = 'إزالة الصورة';
  static const String myAddresses = 'عناويني';
  static const String myFavorites = 'المفضلة';
  static const String myWallet = 'محفظتي';
  static const String settings = 'الإعدادات';
  static const String language = 'اللغة';
  static const String aboutApp = 'عن التطبيق';
  static const String helpAndSupport = 'المساعدة والدعم';
  static const String contactUs = 'تواصل معنا';
  static const String rateApp = 'تقييم التطبيق';
  static const String shareApp = 'مشاركة التطبيق';
  static const String logout = 'تسجيل الخروج';
  static const String deleteAccount = 'حذف الحساب';
  static const String profileUpdated = 'تم تحديث الملف الشخصي بنجاح';
  static const String photoUpdated = 'تم تحديث الصورة بنجاح';

  // ═══════════════════════════════════════════════════════════
  // ─── Share App Modal ──────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String shareAppTitle = 'شارك التطبيق مع أصدقائك';
  static const String shareAppMessage =
      'جرّب تطبيق سَنَد للخدمات المنزلية! حمّله الآن:';
  static const String copyLink = 'نسخ الرابط';
  static const String linkCopied = 'تم نسخ الرابط';

  // ═══════════════════════════════════════════════════════════
  // ─── Logout Confirmation ──────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String logoutConfirmTitle = 'تسجيل الخروج';
  static const String logoutConfirmMessage =
      'هل أنت متأكد من رغبتك في تسجيل الخروج؟';

  // ═══════════════════════════════════════════════════════════
  // ─── Contact / Support ────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String contactSupport = 'تواصل مع الدعم';
  static const String callUs = 'اتصل بنا';
  static const String whatsapp = 'واتساب';
  static const String emailUs = 'راسلنا';
  static const String faq = 'الأسئلة الشائعة';
  static const String messageSubject = 'الموضوع';
  static const String messageBody = 'الرسالة';
  static const String sendMessage = 'إرسال الرسالة';
  static const String messageSent = 'تم إرسال رسالتك بنجاح';

  // ═══════════════════════════════════════════════════════════
  // ─── About Company ────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String aboutCompany = 'من نحن';
  static const String aboutDescription =
      'سَنَد هي منصة فلسطينية رائدة في مجال الخدمات المنزلية، تهدف إلى ربط العملاء بمزودي خدمة موثوقين ومحترفين في جميع أنحاء فلسطين.';
  static const String ourMission = 'مهمتنا';
  static const String ourVision = 'رؤيتنا';
  static const String version = 'الإصدار';

  // ═══════════════════════════════════════════════════════════
  // ─── Rating / Review ──────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String rateServiceTitle = 'قيّم الخدمة';
  static const String rateServiceSubtitle = 'كيف كانت تجربتك مع الخدمة؟';
  static const String rateServiceHint = 'اكتب تعليقك هنا... (اختياري)';
  static const String submitRating = 'إرسال التقييم';
  static const String ratingSubmitted = 'شكراً لتقييمك!';
  static const String ratingExcellent = 'ممتاز';
  static const String ratingGood = 'جيد';
  static const String ratingAverage = 'متوسط';
  static const String ratingBelowAverage = 'أقل من المتوسط';
  static const String ratingPoor = 'سيء';
  static const String reviews = 'التقييمات';
  static const String noReviews = 'لا توجد تقييمات بعد';

  // ═══════════════════════════════════════════════════════════
  // ─── Cleaning Questionnaire ───────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String questionnaireTitle = 'تفاصيل الخدمة';
  static const String questionnaireRooms = 'عدد الغرف';
  static const String questionnaireBathrooms = 'عدد الحمامات';
  static const String questionnaireArea = 'مساحة المنزل';
  static const String questionnaireFloor = 'الطابق';
  static const String questionnaireExtras = 'خدمات إضافية';
  static const String questionnaireSpecialRequests = 'طلبات خاصة';

  // ═══════════════════════════════════════════════════════════
  // ─── Bottom Navigation ────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String navHome = 'الرئيسية';
  static const String navOrders = 'طلباتي';
  static const String navNotifications = 'الإشعارات';
  static const String navProfile = 'حسابي';
  static const String navNewOrder = 'طلب جديد';

  // ═══════════════════════════════════════════════════════════
  // ─── Empty States ─────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String emptyOrdersTitle = 'لا توجد طلبات';
  static const String emptyOrdersMessage =
      'لم تقم بأي طلبات بعد. استعرض خدماتنا وقدّم طلبك الأول!';
  static const String emptyOrdersAction = 'استعرض الخدمات';

  static const String emptyNotificationsTitle = 'لا توجد إشعارات';
  static const String emptyNotificationsMessage =
      'لا توجد إشعارات جديدة حالياً. سنُعلمك فور وجود تحديثات.';

  static const String emptySearchTitle = 'لا توجد نتائج';
  static const String emptySearchMessage =
      'لم نتمكن من العثور على ما تبحث عنه. جرّب كلمات مختلفة.';

  static const String emptyFavoritesTitle = 'لا توجد مفضلات';
  static const String emptyFavoritesMessage =
      'لم تقم بإضافة أي خدمة للمفضلة بعد.';

  static const String emptyAddressesTitle = 'لا توجد عناوين';
  static const String emptyAddressesMessage = 'أضف عنواناً لتسهيل عملية الطلب.';
  static const String emptyAddressesAction = 'إضافة عنوان';

  // ═══════════════════════════════════════════════════════════
  // ─── Error Messages ───────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String errorGeneral = 'حدث خطأ ما. يرجى المحاولة مرة أخرى.';
  static const String errorNetwork =
      'لا يوجد اتصال بالإنترنت. تحقق من اتصالك وحاول مجدداً.';
  static const String errorServer = 'خطأ في الخادم. يرجى المحاولة لاحقاً.';
  static const String errorTimeout =
      'انتهت مهلة الاتصال. يرجى المحاولة مرة أخرى.';
  static const String errorUnauthorized = 'غير مصرح لك. يرجى تسجيل الدخول.';
  static const String errorPhoneRequired = 'يرجى إدخال رقم الجوال';
  static const String errorPhoneInvalid = 'رقم الجوال غير صحيح';
  static const String errorPasswordRequired = 'يرجى إدخال كلمة المرور';
  static const String errorPasswordShort =
      'كلمة المرور يجب أن تكون ٨ أحرف على الأقل';
  static const String errorPasswordMismatch = 'كلمتا المرور غير متطابقتين';
  static const String errorNameRequired = 'يرجى إدخال الاسم';
  static const String errorNameShort = 'الاسم قصير جداً';
  static const String errorEmailInvalid = 'البريد الإلكتروني غير صحيح';
  static const String errorCityRequired = 'يرجى اختيار المدينة';
  static const String errorOtpRequired = 'يرجى إدخال رمز التحقق';
  static const String errorOtpInvalid = 'رمز التحقق غير صحيح';
  static const String errorOtpExpired = 'انتهت صلاحية رمز التحقق';
  static const String errorLoginFailed =
      'فشل تسجيل الدخول. تحقق من بياناتك وحاول مجدداً.';
  static const String errorAccountLocked = 'تم قفل حسابك. تواصل مع الدعم.';
  static const String errorDateRequired = 'يرجى اختيار التاريخ';
  static const String errorTimeRequired = 'يرجى اختيار الوقت';
  static const String errorAddressRequired = 'يرجى إدخال العنوان';
  static const String errorPromoInvalid = 'رمز الخصم غير صحيح';
  static const String errorPromoExpired = 'انتهت صلاحية رمز الخصم';
  static const String errorImageTooLarge = 'حجم الصورة كبير جداً';
  static const String errorImageFormat = 'صيغة الصورة غير مدعومة';
  static const String errorFieldRequired = 'هذا الحقل مطلوب';
  static const String errorSessionExpired =
      'انتهت صلاحية الجلسة. يرجى تسجيل الدخول مرة أخرى.';

  // ═══════════════════════════════════════════════════════════
  // ─── Success Messages ─────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String successRegistration = 'تم إنشاء حسابك بنجاح!';
  static const String successLogin = 'تم تسجيل الدخول بنجاح';
  static const String successPasswordReset =
      'تم إعادة تعيين كلمة المرور بنجاح';
  static const String successOrderPlaced = 'تم تقديم طلبك بنجاح!';
  static const String successOrderCancelled = 'تم إلغاء الطلب';
  static const String successProfileUpdated =
      'تم تحديث الملف الشخصي بنجاح';
  static const String successAddressSaved = 'تم حفظ العنوان بنجاح';
  static const String successRatingSubmitted = 'شكراً لتقييمك!';
  static const String successLogout = 'تم تسجيل الخروج بنجاح';

  // ═══════════════════════════════════════════════════════════
  // ─── Info / Alert ─────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String infoUnderDevelopment = 'هذه الميزة قيد التطوير';
  static const String infoComingSoon = 'قريباً...';
  static const String infoSwipeHint = 'اسحب لليسار أو اليمين';
  static const String infoSwipeDelete = 'اسحب لحذف';
  static const String infoSwipeArchive = 'اسحب لأرشفة';

  // ═══════════════════════════════════════════════════════════
  // ─── City Selection Modal ─────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String selectCityTitle = 'اختر مدينتك';
  static const String selectCitySubtitle =
      'اختر مدينتك لعرض الخدمات المتاحة في منطقتك';

  // ═══════════════════════════════════════════════════════════
  // ─── Settings ─────────────────────────────────────────────
  // ═══════════════════════════════════════════════════════════
  static const String pushNotifications = 'إشعارات الدفع';
  static const String orderUpdates = 'تحديثات الطلبات';
  static const String promotionalNotifications = 'العروض والتنبيهات';
  static const String darkMode = 'الوضع الداكن';
  static const String appLanguage = 'لغة التطبيق';
  static const String arabic = 'العربية';
  static const String english = 'English';
  static const String clearCache = 'مسح البيانات المؤقتة';
}
