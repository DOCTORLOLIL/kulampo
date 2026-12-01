// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'Kulampo';

  @override
  String get welcome => 'أهلاً وسهلاً';

  @override
  String get loginGoogle => 'المتابعة باستخدام Google';

  @override
  String get loginApple => 'المتابعة باستخدام Apple';

  @override
  String get loginEmail => 'المتابعة بالبريد الإلكتروني';

  @override
  String get iAmFan => 'أنا معجب';

  @override
  String get iAmArtist => 'أنا فنان/سياسي';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navDiscover => 'اكتشف';

  @override
  String get navEvents => 'العروض';

  @override
  String get navMessages => 'الرسائل';

  @override
  String get navProfile => 'الملف الشخصي';

  @override
  String get follow => 'متابعة';

  @override
  String get following => 'تتابعه';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get fansGroup => 'مجموعة المعجبين';

  @override
  String get settings => 'الإعدادات';

  @override
  String get language => 'اللغة';

  @override
  String get logout => 'تسجيل الخروج';

  @override
  String get comingSoonVideo => 'قريباً: رفع الفيديوهات مباشرة';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get noAccount => 'ليس لديك حساب؟ أنشئ حساباً';

  @override
  String get haveAccount => 'لديك حساب؟ سجّل الدخول';

  @override
  String get or => 'أو';

  @override
  String get checkEmail => 'أرسلنا إليك بريداً لتأكيد التسجيل';

  @override
  String get errorGeneric => 'حدث خطأ، حاول مرة أخرى';

  @override
  String get chooseRole => 'كيف ستستخدم Kulampo؟';

  @override
  String get fanDesc => 'تابع الفنانين واحصل على التحديثات';

  @override
  String get artistDesc => 'أدِر صفحتك ومنشوراتك وعروضك';

  @override
  String get displayName => 'الاسم الظاهر';

  @override
  String get save => 'حفظ';

  @override
  String get saved => 'تم الحفظ';

  @override
  String get cancel => 'إلغاء';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountConfirm =>
      'سيتم حذف حسابك وجميع بياناتك نهائياً. هل تريد المتابعة؟';

  @override
  String get delete => 'حذف';

  @override
  String get accessibility => 'بيان إمكانية الوصول';

  @override
  String get comingSoon => 'قريباً';

  @override
  String get role => 'نوع الحساب';

  @override
  String get myPage => 'صفحتي';

  @override
  String get createPage => 'إنشاء صفحة فنان';

  @override
  String get editPage => 'تعديل الصفحة';

  @override
  String get artistName => 'اسم الفنان';

  @override
  String get category => 'الفئة';

  @override
  String get categoryOther => 'ما الفئة؟';

  @override
  String get bio => 'نبذة';

  @override
  String get links => 'روابط';

  @override
  String get website => 'الموقع';

  @override
  String get pickAvatar => 'اختيار صورة الملف';

  @override
  String get pickCover => 'اختيار صورة الغلاف';

  @override
  String get verified => 'حساب موثّق';

  @override
  String get posts => 'المنشورات';

  @override
  String get nameRequired => 'الاسم مطلوب';

  @override
  String get createPagePrompt => 'ليس لديك صفحة فنان بعد. لننشئها';

  @override
  String get feed => 'آخر الأخبار';

  @override
  String get myArtists => 'فنانيّ';

  @override
  String get search => 'ابحث عن فنان';

  @override
  String get all => 'الكل';

  @override
  String get popular => 'الأكثر شعبية';

  @override
  String followers(int count) {
    return '$count متابع';
  }

  @override
  String get noResults => 'لم يتم العثور على فنانين';

  @override
  String get pickFirstArtists => 'من تريد أن تتابع؟';

  @override
  String get pickFirstArtistsSub =>
      'اختر بعض الفنانين، يمكنك إضافة المزيد دائماً';

  @override
  String get continueBtn => 'متابعة';

  @override
  String get skip => 'تخطي';

  @override
  String get noFollowsYet => 'أنت لا تتابع أي فنان بعد';

  @override
  String get discoverArtists => 'اكتشف فنانين';

  @override
  String get newPost => 'منشور جديد';

  @override
  String get whatsNew => 'ما الجديد؟';

  @override
  String get addPhotos => 'صور (حتى 4)';

  @override
  String get youtubeLink => 'رابط يوتيوب';

  @override
  String get linkUrl => 'رابط';

  @override
  String get schedule => 'جدولة';

  @override
  String scheduledFor(String date) {
    return 'مجدول في $date';
  }

  @override
  String get publish => 'نشر';

  @override
  String get comments => 'التعليقات';

  @override
  String get writeComment => 'اكتب تعليقاً';

  @override
  String get send => 'إرسال';

  @override
  String get like => 'إعجاب';

  @override
  String get report => 'إبلاغ';

  @override
  String get reportReason => 'لماذا تبلّغ؟';

  @override
  String get reasonSpam => 'رسائل مزعجة';

  @override
  String get reasonOffensive => 'محتوى مسيء';

  @override
  String get reasonFake => 'مزيف أو انتحال';

  @override
  String get reasonOther => 'أخرى';

  @override
  String get reportSent => 'شكراً، تم إرسال البلاغ';

  @override
  String get deletePost => 'حذف المنشور';

  @override
  String get deletePostConfirm => 'حذف هذا المنشور؟';

  @override
  String get openInYoutube => 'شاهد على يوتيوب';

  @override
  String get emptyPost => 'المنشور فارغ';

  @override
  String get invalidYoutube => 'رابط يوتيوب غير صالح';

  @override
  String get noPostsYet => 'لا توجد منشورات بعد';

  @override
  String get moreOptions => 'خيارات إضافية';

  @override
  String get removePhoto => 'إزالة الصورة';

  @override
  String get playVideo => 'تشغيل الفيديو';

  @override
  String get addEvent => 'إضافة عرض';

  @override
  String get editEvent => 'تعديل العرض';

  @override
  String get eventTitle => 'العنوان';

  @override
  String get eventKind => 'النوع';

  @override
  String get kindShow => 'عرض';

  @override
  String get kindLecture => 'محاضرة';

  @override
  String get kindConference => 'مؤتمر';

  @override
  String get kindMeeting => 'لقاء';

  @override
  String get kindOther => 'أخرى';

  @override
  String get dateTime => 'التاريخ والوقت';

  @override
  String get venue => 'المكان';

  @override
  String get city => 'المدينة';

  @override
  String get location => 'الموقع على الخريطة';

  @override
  String get pickLocation => 'اختيار الموقع';

  @override
  String get searchAddress => 'ابحث عن عنوان أو مكان';

  @override
  String get tapMapToPick => 'يمكنك أيضاً النقر على الخريطة';

  @override
  String get confirm => 'تأكيد';

  @override
  String get ticketsLink => 'رابط التذاكر';

  @override
  String get buyTickets => 'التذاكر';

  @override
  String get notes => 'تفاصيل إضافية';

  @override
  String get titleRequired => 'العنوان والتاريخ مطلوبان';

  @override
  String get deleteEvent => 'حذف العرض';

  @override
  String get noEvents => 'لا توجد عروض قادمة';

  @override
  String get fromMyArtists => 'من فنانيّ';

  @override
  String get nearMe => 'بالقرب مني';

  @override
  String get useMyLocation => 'استخدم موقعي';

  @override
  String get orSearchCity => 'أو ابحث عن مدينة';

  @override
  String get locationDenied => 'لا يوجد إذن موقع. يمكنك البحث عن مدينة';

  @override
  String kmAway(int km) {
    return '$km كم';
  }

  @override
  String withinKm(int km) {
    return 'ضمن $km كم';
  }

  @override
  String get listView => 'قائمة';

  @override
  String get mapView => 'خريطة';

  @override
  String get openInMaps => 'الاتجاهات';

  @override
  String notifNewPost(String artist) {
    return '$artist نشر منشوراً جديداً';
  }

  @override
  String notifNewEvent(String artist, String title) {
    return '$artist – $title';
  }

  @override
  String get notifSettings => 'إعدادات الإشعارات';

  @override
  String get notifPosts => 'منشورات جديدة';

  @override
  String get notifEvents => 'عروض جديدة';

  @override
  String get onlyMyRegion => 'العروض في منطقتي فقط';

  @override
  String get myRegion => 'منطقتي';

  @override
  String get myRegionNotSet => 'غير محدد — انقر للاختيار';

  @override
  String get noNotifications => 'لا توجد إشعارات';

  @override
  String get writeMessage => 'اكتب رسالة';

  @override
  String get followToChat => 'تابع الفنان للكتابة في المجموعة';

  @override
  String get groupClosed => 'المجموعة مغلقة حالياً';

  @override
  String get groupOpen => 'مجموعة المعجبين مفتوحة';

  @override
  String get dmsOpen => 'استقبال الرسائل الخاصة';

  @override
  String get sendMessage => 'مراسلة';

  @override
  String get blockedWord => 'الرسالة تحتوي على كلمة محظورة';

  @override
  String get blockUser => 'حظر المستخدم';

  @override
  String get blockFromGroup => 'حظر من المجموعة والرسائل';

  @override
  String get userBlocked => 'تم حظر المستخدم';

  @override
  String get blockedByArtist => 'قام الفنان بحظرك من المجموعة والرسائل';

  @override
  String get noMessages => 'لا توجد رسائل بعد';

  @override
  String get dmsClosed => 'هذا الفنان لا يستقبل رسائل خاصة حالياً';

  @override
  String get artistBadge => 'فنان';

  @override
  String get team => 'الفريق';

  @override
  String get inviteMember => 'دعوة عضو للفريق';

  @override
  String get inviteHint => 'يجب أن يسجّل بنفس البريد';

  @override
  String get roleOwner => 'المالك';

  @override
  String get roleManager => 'مدير – كل شيء عدا حذف الصفحة';

  @override
  String get roleEditor => 'محرر محتوى – المنشورات';

  @override
  String get roleEvents => 'العروض – جدول العروض';

  @override
  String get roleModerator => 'مشرف – المجموعة والرسائل';

  @override
  String get invitePending => 'بانتظار الانضمام';

  @override
  String get inviteSent => 'تم حفظ الدعوة';

  @override
  String get remove => 'إزالة';

  @override
  String get myTeams => 'صفحات أساعد في إدارتها';

  @override
  String invitedToTeam(String artist) {
    return '$artist دعاك إلى فريقه';
  }

  @override
  String get accept => 'قبول';

  @override
  String get decline => 'رفض';

  @override
  String get leaveTeam => 'مغادرة الفريق';

  @override
  String get emailInvalid => 'بريد غير صالح';

  @override
  String get requestVerification => 'طلب علامة التوثيق';

  @override
  String get proofUrl => 'رابط حسابك الرسمي';

  @override
  String get proofHint =>
      'مثلاً إنستغرام أو يوتيوب موثّق. أضف Kulampo إلى النبذة';

  @override
  String get requestSent => 'تم إرسال الطلب للمراجعة';

  @override
  String get requestPending => 'الطلب قيد المراجعة';

  @override
  String get requestRejected => 'تم رفض الطلب السابق. يمكنك المحاولة مجدداً';

  @override
  String get fanMode => 'وضع المعجب';

  @override
  String get artistMode => 'وضع الفنان';

  @override
  String get myPosts => 'المنشورات';

  @override
  String get fans => 'المعجبون';

  @override
  String get manage => 'الإدارة';

  @override
  String get totalLikes => 'إعجابات';

  @override
  String get followersLabel => 'متابعون';

  @override
  String get nextEvent => 'العرض القادم';

  @override
  String get promoTools => 'أدوات الترويج';

  @override
  String promoLocked(int count) {
    return 'يُفتح عند 1000 متابع ($count/1000)';
  }

  @override
  String get pageSettings => 'إعدادات الصفحة';

  @override
  String get personalSettings => 'حسابي';

  @override
  String get choosePage => 'اختيار الصفحة';

  @override
  String get getTheApp => 'حمّل التطبيق';

  @override
  String get scanToDownload => 'امسح بالهاتف لتحميل Kulampo';

  @override
  String get writeNewPost => 'كتابة منشور جديد';

  @override
  String get phone => 'رقم الهاتف';

  @override
  String get phoneHint => 'لن يظهر لأحد';

  @override
  String get phoneInvalid => 'رقم هاتف غير صالح';

  @override
  String get countryCode => 'الرمز';

  @override
  String get verifyPhone => 'تأكيد الهاتف';

  @override
  String get phoneVerified => 'تم تأكيد الهاتف';

  @override
  String get sendCode => 'إرسال رمز SMS';

  @override
  String get enterCode => 'الرمز الذي وصلك';

  @override
  String get smsNotReady => 'التحقق عبر SMS غير مفعّل بعد. حاول لاحقاً';

  @override
  String get codeWrong => 'رمز خاطئ أو منتهي';

  @override
  String get artistPhoneRequired => 'يجب تأكيد الهاتف لفتح صفحة فنان';

  @override
  String get newPage => 'صفحة فنان إضافية';

  @override
  String get pageRequest => 'طلب صفحة إضافية';

  @override
  String get pageRequestIntro =>
      'يمكنك فتح صفحتين. الصفحة الإضافية تحتاج موافقة. أخبرنا لماذا تحتاجها';

  @override
  String get existingPages => 'صفحاتك الحالية';

  @override
  String get requestedName => 'اسم الصفحة الجديدة';

  @override
  String get reasonLabel => 'لماذا تحتاج صفحة إضافية؟';

  @override
  String get reasonTooShort => 'اكتب جملة واحدة على الأقل';

  @override
  String get sendRequest => 'إرسال الطلب';

  @override
  String get requestApproved => 'تمت الموافقة! يمكنك إنشاء الصفحة';

  @override
  String get requestDeclined => 'تم رفض طلب الصفحة الإضافية';

  @override
  String get requestNeedsInfo => 'نحتاج تفاصيل إضافية عن طلب الصفحة';

  @override
  String get adminAsks => 'سؤال من فريق Kulampo';

  @override
  String get yourAnswer => 'إجابتك';

  @override
  String get sendAnswer => 'إرسال الإجابة';

  @override
  String get edit => 'تعديل';

  @override
  String get edited => 'مُعدّل';

  @override
  String get editHint => 'تصحيحات صغيرة فقط، خلال 24 ساعة من النشر';

  @override
  String get editTooBig =>
      'يُسمح بتصحيحات صغيرة فقط. للتغييرات الكبيرة اكتب جديداً';

  @override
  String get editWindowClosed => 'مرّت 24 ساعة، لم يعد التعديل ممكناً';

  @override
  String get editTextOnly => 'يمكن تعديل النص فقط';

  @override
  String get privacyPolicy => 'سياسة الخصوصية';

  @override
  String get termsOfUse => 'شروط الاستخدام';

  @override
  String get agreeTerms => 'بالتسجيل توافق على شروط الاستخدام وسياسة الخصوصية';

  @override
  String get openPhoto => 'فتح الصورة';
}
