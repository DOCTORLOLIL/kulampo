// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get appName => 'Kulampo';

  @override
  String get welcome => 'ברוכים הבאים';

  @override
  String get loginGoogle => 'כניסה עם Google';

  @override
  String get loginApple => 'כניסה עם Apple';

  @override
  String get loginEmail => 'כניסה עם מייל';

  @override
  String get iAmFan => 'אני אוהד';

  @override
  String get iAmArtist => 'אני אומן/פוליטיקאי';

  @override
  String get navHome => 'בית';

  @override
  String get navDiscover => 'גילוי';

  @override
  String get navEvents => 'הופעות';

  @override
  String get navMessages => 'הודעות';

  @override
  String get navProfile => 'פרופיל';

  @override
  String get follow => 'עקוב';

  @override
  String get following => 'עוקב';

  @override
  String get notifications => 'התראות';

  @override
  String get fansGroup => 'קבוצת אוהדים';

  @override
  String get settings => 'הגדרות';

  @override
  String get language => 'שפה';

  @override
  String get logout => 'יציאה';

  @override
  String get comingSoonVideo => 'בקרוב: העלאת סרטונים ישירות';

  @override
  String get email => 'מייל';

  @override
  String get password => 'סיסמה';

  @override
  String get signIn => 'כניסה';

  @override
  String get signUp => 'הרשמה';

  @override
  String get noAccount => 'אין לך חשבון? להרשמה';

  @override
  String get haveAccount => 'כבר יש לך חשבון? כניסה';

  @override
  String get or => 'או';

  @override
  String get checkEmail => 'שלחנו לך מייל לאישור ההרשמה';

  @override
  String get errorGeneric => 'משהו השתבש, נסו שוב';

  @override
  String get chooseRole => 'איך תשתמשו ב־Kulampo?';

  @override
  String get fanDesc => 'לעקוב אחרי אומנים ולקבל עדכונים';

  @override
  String get artistDesc => 'לנהל דף, פוסטים והופעות';

  @override
  String get displayName => 'שם תצוגה';

  @override
  String get save => 'שמירה';

  @override
  String get saved => 'נשמר';

  @override
  String get cancel => 'ביטול';

  @override
  String get deleteAccount => 'מחיקת החשבון';

  @override
  String get deleteAccountConfirm =>
      'החשבון וכל המידע שלך יימחקו לצמיתות. להמשיך?';

  @override
  String get delete => 'מחיקה';

  @override
  String get accessibility => 'הצהרת נגישות';

  @override
  String get comingSoon => 'בקרוב';

  @override
  String get role => 'סוג חשבון';

  @override
  String get myPage => 'הדף שלי';

  @override
  String get createPage => 'הקמת דף אומן';

  @override
  String get editPage => 'עריכת הדף';

  @override
  String get artistName => 'שם האומן';

  @override
  String get category => 'קטגוריה';

  @override
  String get categoryOther => 'איזו קטגוריה?';

  @override
  String get bio => 'על עצמי';

  @override
  String get links => 'קישורים';

  @override
  String get website => 'אתר';

  @override
  String get pickAvatar => 'בחירת תמונת פרופיל';

  @override
  String get pickCover => 'בחירת תמונת רקע';

  @override
  String get verified => 'חשבון מאומת';

  @override
  String get posts => 'פוסטים';

  @override
  String get nameRequired => 'צריך למלא שם';

  @override
  String get createPagePrompt => 'עוד אין לך דף אומן. בואו נקים אותו';

  @override
  String get feed => 'פיד';

  @override
  String get myArtists => 'האומנים שלי';

  @override
  String get search => 'חיפוש אומן';

  @override
  String get all => 'הכול';

  @override
  String get popular => 'פופולריים';

  @override
  String followers(int count) {
    return '$count עוקבים';
  }

  @override
  String get noResults => 'לא נמצאו אומנים';

  @override
  String get pickFirstArtists => 'אחרי מי תרצו לעקוב?';

  @override
  String get pickFirstArtistsSub => 'בחרו כמה אומנים, ותמיד אפשר להוסיף עוד';

  @override
  String get continueBtn => 'המשך';

  @override
  String get skip => 'דלג';

  @override
  String get noFollowsYet => 'עוד לא עקבת אחרי אף אומן';

  @override
  String get discoverArtists => 'גילוי אומנים';

  @override
  String get newPost => 'פוסט חדש';

  @override
  String get whatsNew => 'מה חדש?';

  @override
  String get addPhotos => 'תמונות (עד 4)';

  @override
  String get youtubeLink => 'קישור ליוטיוב';

  @override
  String get linkUrl => 'קישור';

  @override
  String get schedule => 'תזמון';

  @override
  String scheduledFor(String date) {
    return 'מתוזמן ל־$date';
  }

  @override
  String get publish => 'פרסום';

  @override
  String get comments => 'תגובות';

  @override
  String get writeComment => 'כתיבת תגובה';

  @override
  String get send => 'שליחה';

  @override
  String get like => 'לייק';

  @override
  String get report => 'דיווח';

  @override
  String get reportReason => 'למה מדווחים?';

  @override
  String get reasonSpam => 'ספאם';

  @override
  String get reasonOffensive => 'תוכן פוגעני';

  @override
  String get reasonFake => 'מתחזה או מזויף';

  @override
  String get reasonOther => 'אחר';

  @override
  String get reportSent => 'תודה, הדיווח נשלח';

  @override
  String get deletePost => 'מחיקת הפוסט';

  @override
  String get deletePostConfirm => 'למחוק את הפוסט?';

  @override
  String get openInYoutube => 'לצפייה ביוטיוב';

  @override
  String get emptyPost => 'הפוסט ריק';

  @override
  String get invalidYoutube => 'קישור יוטיוב לא תקין';

  @override
  String get noPostsYet => 'עוד אין פוסטים';

  @override
  String get moreOptions => 'אפשרויות נוספות';

  @override
  String get removePhoto => 'הסרת תמונה';

  @override
  String get playVideo => 'ניגון סרטון';

  @override
  String get addEvent => 'הוספת הופעה';

  @override
  String get editEvent => 'עריכת הופעה';

  @override
  String get eventTitle => 'כותרת';

  @override
  String get eventKind => 'סוג';

  @override
  String get kindShow => 'הופעה';

  @override
  String get kindLecture => 'הרצאה';

  @override
  String get kindConference => 'כנס';

  @override
  String get kindMeeting => 'מפגש';

  @override
  String get kindOther => 'אחר';

  @override
  String get dateTime => 'תאריך ושעה';

  @override
  String get venue => 'שם המקום';

  @override
  String get city => 'עיר';

  @override
  String get location => 'מיקום על המפה';

  @override
  String get pickLocation => 'בחירת מיקום';

  @override
  String get searchAddress => 'חיפוש כתובת או מקום';

  @override
  String get tapMapToPick => 'אפשר גם ללחוץ על המפה';

  @override
  String get confirm => 'אישור';

  @override
  String get ticketsLink => 'קישור לכרטיסים';

  @override
  String get buyTickets => 'לכרטיסים';

  @override
  String get notes => 'פרטים נוספים';

  @override
  String get titleRequired => 'צריך למלא כותרת ותאריך';

  @override
  String get deleteEvent => 'מחיקת ההופעה';

  @override
  String get noEvents => 'אין הופעות קרובות';

  @override
  String get fromMyArtists => 'של האומנים שלי';

  @override
  String get nearMe => 'קרוב אליי';

  @override
  String get useMyLocation => 'להשתמש במיקום שלי';

  @override
  String get orSearchCity => 'או חיפוש עיר';

  @override
  String get locationDenied => 'אין הרשאת מיקום. אפשר לחפש עיר';

  @override
  String kmAway(int km) {
    return '$km ק״מ';
  }

  @override
  String withinKm(int km) {
    return 'עד $km ק״מ';
  }

  @override
  String get listView => 'רשימה';

  @override
  String get mapView => 'מפה';

  @override
  String get openInMaps => 'ניווט';

  @override
  String notifNewPost(String artist) {
    return '$artist פרסם/ה פוסט חדש';
  }

  @override
  String notifNewEvent(String artist, String title) {
    return '$artist – $title';
  }

  @override
  String get notifSettings => 'הגדרות התראות';

  @override
  String get notifPosts => 'פוסטים חדשים';

  @override
  String get notifEvents => 'הופעות חדשות';

  @override
  String get onlyMyRegion => 'הופעות רק באזור שלי';

  @override
  String get myRegion => 'האזור שלי';

  @override
  String get myRegionNotSet => 'לא נבחר. לחצו לבחירה';

  @override
  String get noNotifications => 'אין התראות';

  @override
  String get writeMessage => 'כתיבת הודעה';

  @override
  String get followToChat => 'עקבו אחרי האומן כדי לכתוב בקבוצה';

  @override
  String get groupClosed => 'הקבוצה סגורה כרגע';

  @override
  String get groupOpen => 'קבוצת אוהדים פתוחה';

  @override
  String get dmsOpen => 'לקבל הודעות פרטיות';

  @override
  String get sendMessage => 'שליחת הודעה';

  @override
  String get blockedWord => 'ההודעה מכילה מילה אסורה';

  @override
  String get blockUser => 'חסימת המשתמש';

  @override
  String get blockFromGroup => 'חסימה מהקבוצה ומההודעות';

  @override
  String get userBlocked => 'המשתמש נחסם';

  @override
  String get blockedByArtist => 'האומן חסם אותך מהקבוצה ומההודעות';

  @override
  String get noMessages => 'אין הודעות עדיין';

  @override
  String get dmsClosed => 'האומן לא מקבל הודעות פרטיות כרגע';

  @override
  String get artistBadge => 'אומן';

  @override
  String get team => 'צוות';

  @override
  String get inviteMember => 'הזמנת חבר צוות';

  @override
  String get inviteHint => 'החבר צריך להירשם עם אותו מייל';

  @override
  String get roleOwner => 'בעלים';

  @override
  String get roleManager => 'מנהל – הכול חוץ ממחיקת הדף';

  @override
  String get roleEditor => 'עורך תוכן – פוסטים';

  @override
  String get roleEvents => 'הופעות – לוח הופעות';

  @override
  String get roleModerator => 'מפקח – קבוצה והודעות';

  @override
  String get invitePending => 'ממתין להרשמה';

  @override
  String get inviteSent => 'ההזמנה נשמרה';

  @override
  String get remove => 'הסרה';

  @override
  String get myTeams => 'דפים שאני בצוות שלהם';

  @override
  String invitedToTeam(String artist) {
    return '$artist הזמין/ה אותך לצוות';
  }

  @override
  String get accept => 'אישור';

  @override
  String get decline => 'דחייה';

  @override
  String get leaveTeam => 'יציאה מהצוות';

  @override
  String get emailInvalid => 'מייל לא תקין';

  @override
  String get requestVerification => 'בקשת וי כחול';

  @override
  String get proofUrl => 'קישור לחשבון הרשמי שלך';

  @override
  String get proofHint =>
      'למשל אינסטגרם או יוטיוב מאומת. כדאי לכתוב שם בביו: Kulampo';

  @override
  String get requestSent => 'הבקשה נשלחה לבדיקה';

  @override
  String get requestPending => 'הבקשה בבדיקה';

  @override
  String get requestRejected => 'הבקשה הקודמת נדחתה. אפשר לשלוח שוב';

  @override
  String get fanMode => 'מצב אוהד';

  @override
  String get artistMode => 'מצב אומן';

  @override
  String get myPosts => 'פוסטים';

  @override
  String get fans => 'אוהדים';

  @override
  String get manage => 'ניהול';

  @override
  String get totalLikes => 'לייקים';

  @override
  String get followersLabel => 'עוקבים';

  @override
  String get nextEvent => 'ההופעה הבאה';

  @override
  String get promoTools => 'כלי קידום';

  @override
  String promoLocked(int count) {
    return 'נפתח ב־1,000 עוקבים ($count/1000)';
  }

  @override
  String get pageSettings => 'הגדרות הדף';

  @override
  String get personalSettings => 'החשבון שלי';

  @override
  String get choosePage => 'בחירת דף';

  @override
  String get getTheApp => 'הורדת האפליקציה';

  @override
  String get scanToDownload => 'סרקו עם הטלפון כדי להוריד את Kulampo';

  @override
  String get writeNewPost => 'כתיבת פוסט חדש';

  @override
  String get phone => 'מספר טלפון';

  @override
  String get phoneHint => 'לא יוצג לאף אחד';

  @override
  String get phoneInvalid => 'מספר טלפון לא תקין';

  @override
  String get countryCode => 'קידומת';

  @override
  String get verifyPhone => 'אימות טלפון';

  @override
  String get phoneVerified => 'הטלפון אומת';

  @override
  String get sendCode => 'שליחת קוד ב־SMS';

  @override
  String get enterCode => 'הקוד שקיבלתם';

  @override
  String get smsNotReady => 'אימות ב־SMS עוד לא הופעל. נסו שוב בהמשך';

  @override
  String get codeWrong => 'הקוד שגוי או שפג תוקפו';

  @override
  String get artistPhoneRequired => 'כדי לפתוח דף אומן צריך לאמת טלפון';

  @override
  String get newPage => 'דף אומן נוסף';

  @override
  String get pageRequest => 'בקשה לדף נוסף';

  @override
  String get pageRequestIntro =>
      'אפשר לפתוח עד 2 דפים. לדף נוסף צריך אישור. ספרו לנו בכמה משפטים למה אתם צריכים אותו';

  @override
  String get existingPages => 'הדפים הקיימים שלכם';

  @override
  String get requestedName => 'שם הדף החדש';

  @override
  String get reasonLabel => 'למה צריך דף נוסף?';

  @override
  String get reasonTooShort => 'כתבו לפחות משפט אחד';

  @override
  String get sendRequest => 'שליחת הבקשה';

  @override
  String get requestApproved => 'הבקשה אושרה! אפשר להקים את הדף';

  @override
  String get requestDeclined => 'הבקשה לדף נוסף נדחתה';

  @override
  String get requestNeedsInfo => 'ביקשנו עוד פרטים על הבקשה לדף נוסף';

  @override
  String get adminAsks => 'שאלה מצוות Kulampo';

  @override
  String get yourAnswer => 'התשובה שלכם';

  @override
  String get sendAnswer => 'שליחת תשובה';

  @override
  String get edit => 'עריכה';

  @override
  String get edited => 'נערך';

  @override
  String get editHint => 'אפשר לתקן טעויות קטנות בלבד, עד 24 שעות מהפרסום';

  @override
  String get editTooBig => 'אפשר לתקן רק טעויות קטנות. לשינוי גדול כתבו חדש';

  @override
  String get editWindowClosed => 'עברו 24 שעות, כבר אי אפשר לערוך';

  @override
  String get editTextOnly => 'בעריכה אפשר לשנות רק את הטקסט';

  @override
  String get privacyPolicy => 'מדיניות פרטיות';

  @override
  String get termsOfUse => 'תנאי שימוש';

  @override
  String get agreeTerms => 'בהרשמה אתם מסכימים לתנאי השימוש ולמדיניות הפרטיות';

  @override
  String get openPhoto => 'פתיחת התמונה';
}
