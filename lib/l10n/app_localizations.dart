import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_he.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
    Locale('he'),
    Locale('ru'),
  ];

  /// No description provided for @appName.
  ///
  /// In he, this message translates to:
  /// **'Kulampo'**
  String get appName;

  /// No description provided for @welcome.
  ///
  /// In he, this message translates to:
  /// **'ברוכים הבאים'**
  String get welcome;

  /// No description provided for @loginGoogle.
  ///
  /// In he, this message translates to:
  /// **'כניסה עם Google'**
  String get loginGoogle;

  /// No description provided for @loginApple.
  ///
  /// In he, this message translates to:
  /// **'כניסה עם Apple'**
  String get loginApple;

  /// No description provided for @loginEmail.
  ///
  /// In he, this message translates to:
  /// **'כניסה עם מייל'**
  String get loginEmail;

  /// No description provided for @iAmFan.
  ///
  /// In he, this message translates to:
  /// **'אני אוהד'**
  String get iAmFan;

  /// No description provided for @iAmArtist.
  ///
  /// In he, this message translates to:
  /// **'אני אומן/פוליטיקאי'**
  String get iAmArtist;

  /// No description provided for @navHome.
  ///
  /// In he, this message translates to:
  /// **'בית'**
  String get navHome;

  /// No description provided for @navDiscover.
  ///
  /// In he, this message translates to:
  /// **'גילוי'**
  String get navDiscover;

  /// No description provided for @navEvents.
  ///
  /// In he, this message translates to:
  /// **'הופעות'**
  String get navEvents;

  /// No description provided for @navMessages.
  ///
  /// In he, this message translates to:
  /// **'הודעות'**
  String get navMessages;

  /// No description provided for @navProfile.
  ///
  /// In he, this message translates to:
  /// **'פרופיל'**
  String get navProfile;

  /// No description provided for @follow.
  ///
  /// In he, this message translates to:
  /// **'עקוב'**
  String get follow;

  /// No description provided for @following.
  ///
  /// In he, this message translates to:
  /// **'עוקב'**
  String get following;

  /// No description provided for @notifications.
  ///
  /// In he, this message translates to:
  /// **'התראות'**
  String get notifications;

  /// No description provided for @fansGroup.
  ///
  /// In he, this message translates to:
  /// **'קבוצת אוהדים'**
  String get fansGroup;

  /// No description provided for @settings.
  ///
  /// In he, this message translates to:
  /// **'הגדרות'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In he, this message translates to:
  /// **'שפה'**
  String get language;

  /// No description provided for @logout.
  ///
  /// In he, this message translates to:
  /// **'יציאה'**
  String get logout;

  /// No description provided for @comingSoonVideo.
  ///
  /// In he, this message translates to:
  /// **'בקרוב: העלאת סרטונים ישירות'**
  String get comingSoonVideo;

  /// No description provided for @email.
  ///
  /// In he, this message translates to:
  /// **'מייל'**
  String get email;

  /// No description provided for @password.
  ///
  /// In he, this message translates to:
  /// **'סיסמה'**
  String get password;

  /// No description provided for @signIn.
  ///
  /// In he, this message translates to:
  /// **'כניסה'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In he, this message translates to:
  /// **'הרשמה'**
  String get signUp;

  /// No description provided for @noAccount.
  ///
  /// In he, this message translates to:
  /// **'אין לך חשבון? להרשמה'**
  String get noAccount;

  /// No description provided for @haveAccount.
  ///
  /// In he, this message translates to:
  /// **'כבר יש לך חשבון? כניסה'**
  String get haveAccount;

  /// No description provided for @or.
  ///
  /// In he, this message translates to:
  /// **'או'**
  String get or;

  /// No description provided for @checkEmail.
  ///
  /// In he, this message translates to:
  /// **'שלחנו לך מייל לאישור ההרשמה'**
  String get checkEmail;

  /// No description provided for @errorGeneric.
  ///
  /// In he, this message translates to:
  /// **'משהו השתבש, נסו שוב'**
  String get errorGeneric;

  /// No description provided for @chooseRole.
  ///
  /// In he, this message translates to:
  /// **'איך תשתמשו ב־Kulampo?'**
  String get chooseRole;

  /// No description provided for @fanDesc.
  ///
  /// In he, this message translates to:
  /// **'לעקוב אחרי אומנים ולקבל עדכונים'**
  String get fanDesc;

  /// No description provided for @artistDesc.
  ///
  /// In he, this message translates to:
  /// **'לנהל דף, פוסטים והופעות'**
  String get artistDesc;

  /// No description provided for @displayName.
  ///
  /// In he, this message translates to:
  /// **'שם תצוגה'**
  String get displayName;

  /// No description provided for @save.
  ///
  /// In he, this message translates to:
  /// **'שמירה'**
  String get save;

  /// No description provided for @saved.
  ///
  /// In he, this message translates to:
  /// **'נשמר'**
  String get saved;

  /// No description provided for @cancel.
  ///
  /// In he, this message translates to:
  /// **'ביטול'**
  String get cancel;

  /// No description provided for @deleteAccount.
  ///
  /// In he, this message translates to:
  /// **'מחיקת החשבון'**
  String get deleteAccount;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In he, this message translates to:
  /// **'החשבון וכל המידע שלך יימחקו לצמיתות. להמשיך?'**
  String get deleteAccountConfirm;

  /// No description provided for @delete.
  ///
  /// In he, this message translates to:
  /// **'מחיקה'**
  String get delete;

  /// No description provided for @accessibility.
  ///
  /// In he, this message translates to:
  /// **'הצהרת נגישות'**
  String get accessibility;

  /// No description provided for @comingSoon.
  ///
  /// In he, this message translates to:
  /// **'בקרוב'**
  String get comingSoon;

  /// No description provided for @role.
  ///
  /// In he, this message translates to:
  /// **'סוג חשבון'**
  String get role;

  /// No description provided for @myPage.
  ///
  /// In he, this message translates to:
  /// **'הדף שלי'**
  String get myPage;

  /// No description provided for @createPage.
  ///
  /// In he, this message translates to:
  /// **'הקמת דף אומן'**
  String get createPage;

  /// No description provided for @editPage.
  ///
  /// In he, this message translates to:
  /// **'עריכת הדף'**
  String get editPage;

  /// No description provided for @artistName.
  ///
  /// In he, this message translates to:
  /// **'שם האומן'**
  String get artistName;

  /// No description provided for @category.
  ///
  /// In he, this message translates to:
  /// **'קטגוריה'**
  String get category;

  /// No description provided for @categoryOther.
  ///
  /// In he, this message translates to:
  /// **'איזו קטגוריה?'**
  String get categoryOther;

  /// No description provided for @bio.
  ///
  /// In he, this message translates to:
  /// **'על עצמי'**
  String get bio;

  /// No description provided for @links.
  ///
  /// In he, this message translates to:
  /// **'קישורים'**
  String get links;

  /// No description provided for @website.
  ///
  /// In he, this message translates to:
  /// **'אתר'**
  String get website;

  /// No description provided for @pickAvatar.
  ///
  /// In he, this message translates to:
  /// **'בחירת תמונת פרופיל'**
  String get pickAvatar;

  /// No description provided for @pickCover.
  ///
  /// In he, this message translates to:
  /// **'בחירת תמונת רקע'**
  String get pickCover;

  /// No description provided for @verified.
  ///
  /// In he, this message translates to:
  /// **'חשבון מאומת'**
  String get verified;

  /// No description provided for @posts.
  ///
  /// In he, this message translates to:
  /// **'פוסטים'**
  String get posts;

  /// No description provided for @nameRequired.
  ///
  /// In he, this message translates to:
  /// **'צריך למלא שם'**
  String get nameRequired;

  /// No description provided for @createPagePrompt.
  ///
  /// In he, this message translates to:
  /// **'עוד אין לך דף אומן. בואו נקים אותו'**
  String get createPagePrompt;

  /// No description provided for @feed.
  ///
  /// In he, this message translates to:
  /// **'פיד'**
  String get feed;

  /// No description provided for @myArtists.
  ///
  /// In he, this message translates to:
  /// **'האומנים שלי'**
  String get myArtists;

  /// No description provided for @search.
  ///
  /// In he, this message translates to:
  /// **'חיפוש אומן'**
  String get search;

  /// No description provided for @all.
  ///
  /// In he, this message translates to:
  /// **'הכול'**
  String get all;

  /// No description provided for @popular.
  ///
  /// In he, this message translates to:
  /// **'פופולריים'**
  String get popular;

  /// No description provided for @followers.
  ///
  /// In he, this message translates to:
  /// **'{count} עוקבים'**
  String followers(int count);

  /// No description provided for @noResults.
  ///
  /// In he, this message translates to:
  /// **'לא נמצאו אומנים'**
  String get noResults;

  /// No description provided for @pickFirstArtists.
  ///
  /// In he, this message translates to:
  /// **'אחרי מי תרצו לעקוב?'**
  String get pickFirstArtists;

  /// No description provided for @pickFirstArtistsSub.
  ///
  /// In he, this message translates to:
  /// **'בחרו כמה אומנים, ותמיד אפשר להוסיף עוד'**
  String get pickFirstArtistsSub;

  /// No description provided for @continueBtn.
  ///
  /// In he, this message translates to:
  /// **'המשך'**
  String get continueBtn;

  /// No description provided for @skip.
  ///
  /// In he, this message translates to:
  /// **'דלג'**
  String get skip;

  /// No description provided for @noFollowsYet.
  ///
  /// In he, this message translates to:
  /// **'עוד לא עקבת אחרי אף אומן'**
  String get noFollowsYet;

  /// No description provided for @discoverArtists.
  ///
  /// In he, this message translates to:
  /// **'גילוי אומנים'**
  String get discoverArtists;

  /// No description provided for @newPost.
  ///
  /// In he, this message translates to:
  /// **'פוסט חדש'**
  String get newPost;

  /// No description provided for @whatsNew.
  ///
  /// In he, this message translates to:
  /// **'מה חדש?'**
  String get whatsNew;

  /// No description provided for @addPhotos.
  ///
  /// In he, this message translates to:
  /// **'תמונות (עד 4)'**
  String get addPhotos;

  /// No description provided for @youtubeLink.
  ///
  /// In he, this message translates to:
  /// **'קישור ליוטיוב'**
  String get youtubeLink;

  /// No description provided for @linkUrl.
  ///
  /// In he, this message translates to:
  /// **'קישור'**
  String get linkUrl;

  /// No description provided for @schedule.
  ///
  /// In he, this message translates to:
  /// **'תזמון'**
  String get schedule;

  /// No description provided for @scheduledFor.
  ///
  /// In he, this message translates to:
  /// **'מתוזמן ל־{date}'**
  String scheduledFor(String date);

  /// No description provided for @publish.
  ///
  /// In he, this message translates to:
  /// **'פרסום'**
  String get publish;

  /// No description provided for @comments.
  ///
  /// In he, this message translates to:
  /// **'תגובות'**
  String get comments;

  /// No description provided for @writeComment.
  ///
  /// In he, this message translates to:
  /// **'כתיבת תגובה'**
  String get writeComment;

  /// No description provided for @send.
  ///
  /// In he, this message translates to:
  /// **'שליחה'**
  String get send;

  /// No description provided for @like.
  ///
  /// In he, this message translates to:
  /// **'לייק'**
  String get like;

  /// No description provided for @report.
  ///
  /// In he, this message translates to:
  /// **'דיווח'**
  String get report;

  /// No description provided for @reportReason.
  ///
  /// In he, this message translates to:
  /// **'למה מדווחים?'**
  String get reportReason;

  /// No description provided for @reasonSpam.
  ///
  /// In he, this message translates to:
  /// **'ספאם'**
  String get reasonSpam;

  /// No description provided for @reasonOffensive.
  ///
  /// In he, this message translates to:
  /// **'תוכן פוגעני'**
  String get reasonOffensive;

  /// No description provided for @reasonFake.
  ///
  /// In he, this message translates to:
  /// **'מתחזה או מזויף'**
  String get reasonFake;

  /// No description provided for @reasonOther.
  ///
  /// In he, this message translates to:
  /// **'אחר'**
  String get reasonOther;

  /// No description provided for @reportSent.
  ///
  /// In he, this message translates to:
  /// **'תודה, הדיווח נשלח'**
  String get reportSent;

  /// No description provided for @deletePost.
  ///
  /// In he, this message translates to:
  /// **'מחיקת הפוסט'**
  String get deletePost;

  /// No description provided for @deletePostConfirm.
  ///
  /// In he, this message translates to:
  /// **'למחוק את הפוסט?'**
  String get deletePostConfirm;

  /// No description provided for @openInYoutube.
  ///
  /// In he, this message translates to:
  /// **'לצפייה ביוטיוב'**
  String get openInYoutube;

  /// No description provided for @emptyPost.
  ///
  /// In he, this message translates to:
  /// **'הפוסט ריק'**
  String get emptyPost;

  /// No description provided for @invalidYoutube.
  ///
  /// In he, this message translates to:
  /// **'קישור יוטיוב לא תקין'**
  String get invalidYoutube;

  /// No description provided for @noPostsYet.
  ///
  /// In he, this message translates to:
  /// **'עוד אין פוסטים'**
  String get noPostsYet;

  /// No description provided for @moreOptions.
  ///
  /// In he, this message translates to:
  /// **'אפשרויות נוספות'**
  String get moreOptions;

  /// No description provided for @removePhoto.
  ///
  /// In he, this message translates to:
  /// **'הסרת תמונה'**
  String get removePhoto;

  /// No description provided for @playVideo.
  ///
  /// In he, this message translates to:
  /// **'ניגון סרטון'**
  String get playVideo;

  /// No description provided for @addEvent.
  ///
  /// In he, this message translates to:
  /// **'הוספת הופעה'**
  String get addEvent;

  /// No description provided for @editEvent.
  ///
  /// In he, this message translates to:
  /// **'עריכת הופעה'**
  String get editEvent;

  /// No description provided for @eventTitle.
  ///
  /// In he, this message translates to:
  /// **'כותרת'**
  String get eventTitle;

  /// No description provided for @eventKind.
  ///
  /// In he, this message translates to:
  /// **'סוג'**
  String get eventKind;

  /// No description provided for @kindShow.
  ///
  /// In he, this message translates to:
  /// **'הופעה'**
  String get kindShow;

  /// No description provided for @kindLecture.
  ///
  /// In he, this message translates to:
  /// **'הרצאה'**
  String get kindLecture;

  /// No description provided for @kindConference.
  ///
  /// In he, this message translates to:
  /// **'כנס'**
  String get kindConference;

  /// No description provided for @kindMeeting.
  ///
  /// In he, this message translates to:
  /// **'מפגש'**
  String get kindMeeting;

  /// No description provided for @kindOther.
  ///
  /// In he, this message translates to:
  /// **'אחר'**
  String get kindOther;

  /// No description provided for @dateTime.
  ///
  /// In he, this message translates to:
  /// **'תאריך ושעה'**
  String get dateTime;

  /// No description provided for @venue.
  ///
  /// In he, this message translates to:
  /// **'שם המקום'**
  String get venue;

  /// No description provided for @city.
  ///
  /// In he, this message translates to:
  /// **'עיר'**
  String get city;

  /// No description provided for @location.
  ///
  /// In he, this message translates to:
  /// **'מיקום על המפה'**
  String get location;

  /// No description provided for @pickLocation.
  ///
  /// In he, this message translates to:
  /// **'בחירת מיקום'**
  String get pickLocation;

  /// No description provided for @searchAddress.
  ///
  /// In he, this message translates to:
  /// **'חיפוש כתובת או מקום'**
  String get searchAddress;

  /// No description provided for @tapMapToPick.
  ///
  /// In he, this message translates to:
  /// **'אפשר גם ללחוץ על המפה'**
  String get tapMapToPick;

  /// No description provided for @confirm.
  ///
  /// In he, this message translates to:
  /// **'אישור'**
  String get confirm;

  /// No description provided for @ticketsLink.
  ///
  /// In he, this message translates to:
  /// **'קישור לכרטיסים'**
  String get ticketsLink;

  /// No description provided for @buyTickets.
  ///
  /// In he, this message translates to:
  /// **'לכרטיסים'**
  String get buyTickets;

  /// No description provided for @notes.
  ///
  /// In he, this message translates to:
  /// **'פרטים נוספים'**
  String get notes;

  /// No description provided for @titleRequired.
  ///
  /// In he, this message translates to:
  /// **'צריך למלא כותרת ותאריך'**
  String get titleRequired;

  /// No description provided for @deleteEvent.
  ///
  /// In he, this message translates to:
  /// **'מחיקת ההופעה'**
  String get deleteEvent;

  /// No description provided for @noEvents.
  ///
  /// In he, this message translates to:
  /// **'אין הופעות קרובות'**
  String get noEvents;

  /// No description provided for @fromMyArtists.
  ///
  /// In he, this message translates to:
  /// **'של האומנים שלי'**
  String get fromMyArtists;

  /// No description provided for @nearMe.
  ///
  /// In he, this message translates to:
  /// **'קרוב אליי'**
  String get nearMe;

  /// No description provided for @useMyLocation.
  ///
  /// In he, this message translates to:
  /// **'להשתמש במיקום שלי'**
  String get useMyLocation;

  /// No description provided for @orSearchCity.
  ///
  /// In he, this message translates to:
  /// **'או חיפוש עיר'**
  String get orSearchCity;

  /// No description provided for @locationDenied.
  ///
  /// In he, this message translates to:
  /// **'אין הרשאת מיקום. אפשר לחפש עיר'**
  String get locationDenied;

  /// No description provided for @kmAway.
  ///
  /// In he, this message translates to:
  /// **'{km} ק״מ'**
  String kmAway(int km);

  /// No description provided for @withinKm.
  ///
  /// In he, this message translates to:
  /// **'עד {km} ק״מ'**
  String withinKm(int km);

  /// No description provided for @listView.
  ///
  /// In he, this message translates to:
  /// **'רשימה'**
  String get listView;

  /// No description provided for @mapView.
  ///
  /// In he, this message translates to:
  /// **'מפה'**
  String get mapView;

  /// No description provided for @openInMaps.
  ///
  /// In he, this message translates to:
  /// **'ניווט'**
  String get openInMaps;

  /// No description provided for @notifNewPost.
  ///
  /// In he, this message translates to:
  /// **'{artist} פרסם/ה פוסט חדש'**
  String notifNewPost(String artist);

  /// No description provided for @notifNewEvent.
  ///
  /// In he, this message translates to:
  /// **'{artist} – {title}'**
  String notifNewEvent(String artist, String title);

  /// No description provided for @notifSettings.
  ///
  /// In he, this message translates to:
  /// **'הגדרות התראות'**
  String get notifSettings;

  /// No description provided for @notifPosts.
  ///
  /// In he, this message translates to:
  /// **'פוסטים חדשים'**
  String get notifPosts;

  /// No description provided for @notifEvents.
  ///
  /// In he, this message translates to:
  /// **'הופעות חדשות'**
  String get notifEvents;

  /// No description provided for @onlyMyRegion.
  ///
  /// In he, this message translates to:
  /// **'הופעות רק באזור שלי'**
  String get onlyMyRegion;

  /// No description provided for @myRegion.
  ///
  /// In he, this message translates to:
  /// **'האזור שלי'**
  String get myRegion;

  /// No description provided for @myRegionNotSet.
  ///
  /// In he, this message translates to:
  /// **'לא נבחר. לחצו לבחירה'**
  String get myRegionNotSet;

  /// No description provided for @noNotifications.
  ///
  /// In he, this message translates to:
  /// **'אין התראות'**
  String get noNotifications;

  /// No description provided for @writeMessage.
  ///
  /// In he, this message translates to:
  /// **'כתיבת הודעה'**
  String get writeMessage;

  /// No description provided for @followToChat.
  ///
  /// In he, this message translates to:
  /// **'עקבו אחרי האומן כדי לכתוב בקבוצה'**
  String get followToChat;

  /// No description provided for @groupClosed.
  ///
  /// In he, this message translates to:
  /// **'הקבוצה סגורה כרגע'**
  String get groupClosed;

  /// No description provided for @groupOpen.
  ///
  /// In he, this message translates to:
  /// **'קבוצת אוהדים פתוחה'**
  String get groupOpen;

  /// No description provided for @dmsOpen.
  ///
  /// In he, this message translates to:
  /// **'לקבל הודעות פרטיות'**
  String get dmsOpen;

  /// No description provided for @sendMessage.
  ///
  /// In he, this message translates to:
  /// **'שליחת הודעה'**
  String get sendMessage;

  /// No description provided for @blockedWord.
  ///
  /// In he, this message translates to:
  /// **'ההודעה מכילה מילה אסורה'**
  String get blockedWord;

  /// No description provided for @blockUser.
  ///
  /// In he, this message translates to:
  /// **'חסימת המשתמש'**
  String get blockUser;

  /// No description provided for @blockFromGroup.
  ///
  /// In he, this message translates to:
  /// **'חסימה מהקבוצה ומההודעות'**
  String get blockFromGroup;

  /// No description provided for @userBlocked.
  ///
  /// In he, this message translates to:
  /// **'המשתמש נחסם'**
  String get userBlocked;

  /// No description provided for @blockedByArtist.
  ///
  /// In he, this message translates to:
  /// **'האומן חסם אותך מהקבוצה ומההודעות'**
  String get blockedByArtist;

  /// No description provided for @noMessages.
  ///
  /// In he, this message translates to:
  /// **'אין הודעות עדיין'**
  String get noMessages;

  /// No description provided for @dmsClosed.
  ///
  /// In he, this message translates to:
  /// **'האומן לא מקבל הודעות פרטיות כרגע'**
  String get dmsClosed;

  /// No description provided for @artistBadge.
  ///
  /// In he, this message translates to:
  /// **'אומן'**
  String get artistBadge;

  /// No description provided for @team.
  ///
  /// In he, this message translates to:
  /// **'צוות'**
  String get team;

  /// No description provided for @inviteMember.
  ///
  /// In he, this message translates to:
  /// **'הזמנת חבר צוות'**
  String get inviteMember;

  /// No description provided for @inviteHint.
  ///
  /// In he, this message translates to:
  /// **'החבר צריך להירשם עם אותו מייל'**
  String get inviteHint;

  /// No description provided for @roleOwner.
  ///
  /// In he, this message translates to:
  /// **'בעלים'**
  String get roleOwner;

  /// No description provided for @roleManager.
  ///
  /// In he, this message translates to:
  /// **'מנהל – הכול חוץ ממחיקת הדף'**
  String get roleManager;

  /// No description provided for @roleEditor.
  ///
  /// In he, this message translates to:
  /// **'עורך תוכן – פוסטים'**
  String get roleEditor;

  /// No description provided for @roleEvents.
  ///
  /// In he, this message translates to:
  /// **'הופעות – לוח הופעות'**
  String get roleEvents;

  /// No description provided for @roleModerator.
  ///
  /// In he, this message translates to:
  /// **'מפקח – קבוצה והודעות'**
  String get roleModerator;

  /// No description provided for @invitePending.
  ///
  /// In he, this message translates to:
  /// **'ממתין להרשמה'**
  String get invitePending;

  /// No description provided for @inviteSent.
  ///
  /// In he, this message translates to:
  /// **'ההזמנה נשמרה'**
  String get inviteSent;

  /// No description provided for @remove.
  ///
  /// In he, this message translates to:
  /// **'הסרה'**
  String get remove;

  /// No description provided for @myTeams.
  ///
  /// In he, this message translates to:
  /// **'דפים שאני בצוות שלהם'**
  String get myTeams;

  /// No description provided for @invitedToTeam.
  ///
  /// In he, this message translates to:
  /// **'{artist} הזמין/ה אותך לצוות'**
  String invitedToTeam(String artist);

  /// No description provided for @accept.
  ///
  /// In he, this message translates to:
  /// **'אישור'**
  String get accept;

  /// No description provided for @decline.
  ///
  /// In he, this message translates to:
  /// **'דחייה'**
  String get decline;

  /// No description provided for @leaveTeam.
  ///
  /// In he, this message translates to:
  /// **'יציאה מהצוות'**
  String get leaveTeam;

  /// No description provided for @emailInvalid.
  ///
  /// In he, this message translates to:
  /// **'מייל לא תקין'**
  String get emailInvalid;

  /// No description provided for @requestVerification.
  ///
  /// In he, this message translates to:
  /// **'בקשת וי כחול'**
  String get requestVerification;

  /// No description provided for @proofUrl.
  ///
  /// In he, this message translates to:
  /// **'קישור לחשבון הרשמי שלך'**
  String get proofUrl;

  /// No description provided for @proofHint.
  ///
  /// In he, this message translates to:
  /// **'למשל אינסטגרם או יוטיוב מאומת. כדאי לכתוב שם בביו: Kulampo'**
  String get proofHint;

  /// No description provided for @requestSent.
  ///
  /// In he, this message translates to:
  /// **'הבקשה נשלחה לבדיקה'**
  String get requestSent;

  /// No description provided for @requestPending.
  ///
  /// In he, this message translates to:
  /// **'הבקשה בבדיקה'**
  String get requestPending;

  /// No description provided for @requestRejected.
  ///
  /// In he, this message translates to:
  /// **'הבקשה הקודמת נדחתה. אפשר לשלוח שוב'**
  String get requestRejected;

  /// No description provided for @fanMode.
  ///
  /// In he, this message translates to:
  /// **'מצב אוהד'**
  String get fanMode;

  /// No description provided for @artistMode.
  ///
  /// In he, this message translates to:
  /// **'מצב אומן'**
  String get artistMode;

  /// No description provided for @myPosts.
  ///
  /// In he, this message translates to:
  /// **'פוסטים'**
  String get myPosts;

  /// No description provided for @fans.
  ///
  /// In he, this message translates to:
  /// **'אוהדים'**
  String get fans;

  /// No description provided for @manage.
  ///
  /// In he, this message translates to:
  /// **'ניהול'**
  String get manage;

  /// No description provided for @totalLikes.
  ///
  /// In he, this message translates to:
  /// **'לייקים'**
  String get totalLikes;

  /// No description provided for @followersLabel.
  ///
  /// In he, this message translates to:
  /// **'עוקבים'**
  String get followersLabel;

  /// No description provided for @nextEvent.
  ///
  /// In he, this message translates to:
  /// **'ההופעה הבאה'**
  String get nextEvent;

  /// No description provided for @promoTools.
  ///
  /// In he, this message translates to:
  /// **'כלי קידום'**
  String get promoTools;

  /// No description provided for @promoLocked.
  ///
  /// In he, this message translates to:
  /// **'נפתח ב־1,000 עוקבים ({count}/1000)'**
  String promoLocked(int count);

  /// No description provided for @pageSettings.
  ///
  /// In he, this message translates to:
  /// **'הגדרות הדף'**
  String get pageSettings;

  /// No description provided for @personalSettings.
  ///
  /// In he, this message translates to:
  /// **'החשבון שלי'**
  String get personalSettings;

  /// No description provided for @choosePage.
  ///
  /// In he, this message translates to:
  /// **'בחירת דף'**
  String get choosePage;

  /// No description provided for @getTheApp.
  ///
  /// In he, this message translates to:
  /// **'הורדת האפליקציה'**
  String get getTheApp;

  /// No description provided for @scanToDownload.
  ///
  /// In he, this message translates to:
  /// **'סרקו עם הטלפון כדי להוריד את Kulampo'**
  String get scanToDownload;

  /// No description provided for @writeNewPost.
  ///
  /// In he, this message translates to:
  /// **'כתיבת פוסט חדש'**
  String get writeNewPost;

  /// No description provided for @phone.
  ///
  /// In he, this message translates to:
  /// **'מספר טלפון'**
  String get phone;

  /// No description provided for @phoneHint.
  ///
  /// In he, this message translates to:
  /// **'לא יוצג לאף אחד'**
  String get phoneHint;

  /// No description provided for @phoneInvalid.
  ///
  /// In he, this message translates to:
  /// **'מספר טלפון לא תקין'**
  String get phoneInvalid;

  /// No description provided for @countryCode.
  ///
  /// In he, this message translates to:
  /// **'קידומת'**
  String get countryCode;

  /// No description provided for @verifyPhone.
  ///
  /// In he, this message translates to:
  /// **'אימות טלפון'**
  String get verifyPhone;

  /// No description provided for @phoneVerified.
  ///
  /// In he, this message translates to:
  /// **'הטלפון אומת'**
  String get phoneVerified;

  /// No description provided for @sendCode.
  ///
  /// In he, this message translates to:
  /// **'שליחת קוד ב־SMS'**
  String get sendCode;

  /// No description provided for @enterCode.
  ///
  /// In he, this message translates to:
  /// **'הקוד שקיבלתם'**
  String get enterCode;

  /// No description provided for @smsNotReady.
  ///
  /// In he, this message translates to:
  /// **'אימות ב־SMS עוד לא הופעל. נסו שוב בהמשך'**
  String get smsNotReady;

  /// No description provided for @codeWrong.
  ///
  /// In he, this message translates to:
  /// **'הקוד שגוי או שפג תוקפו'**
  String get codeWrong;

  /// No description provided for @artistPhoneRequired.
  ///
  /// In he, this message translates to:
  /// **'כדי לפתוח דף אומן צריך לאמת טלפון'**
  String get artistPhoneRequired;

  /// No description provided for @newPage.
  ///
  /// In he, this message translates to:
  /// **'דף אומן נוסף'**
  String get newPage;

  /// No description provided for @pageRequest.
  ///
  /// In he, this message translates to:
  /// **'בקשה לדף נוסף'**
  String get pageRequest;

  /// No description provided for @pageRequestIntro.
  ///
  /// In he, this message translates to:
  /// **'אפשר לפתוח עד 2 דפים. לדף נוסף צריך אישור. ספרו לנו בכמה משפטים למה אתם צריכים אותו'**
  String get pageRequestIntro;

  /// No description provided for @existingPages.
  ///
  /// In he, this message translates to:
  /// **'הדפים הקיימים שלכם'**
  String get existingPages;

  /// No description provided for @requestedName.
  ///
  /// In he, this message translates to:
  /// **'שם הדף החדש'**
  String get requestedName;

  /// No description provided for @reasonLabel.
  ///
  /// In he, this message translates to:
  /// **'למה צריך דף נוסף?'**
  String get reasonLabel;

  /// No description provided for @reasonTooShort.
  ///
  /// In he, this message translates to:
  /// **'כתבו לפחות משפט אחד'**
  String get reasonTooShort;

  /// No description provided for @sendRequest.
  ///
  /// In he, this message translates to:
  /// **'שליחת הבקשה'**
  String get sendRequest;

  /// No description provided for @requestApproved.
  ///
  /// In he, this message translates to:
  /// **'הבקשה אושרה! אפשר להקים את הדף'**
  String get requestApproved;

  /// No description provided for @requestDeclined.
  ///
  /// In he, this message translates to:
  /// **'הבקשה לדף נוסף נדחתה'**
  String get requestDeclined;

  /// No description provided for @requestNeedsInfo.
  ///
  /// In he, this message translates to:
  /// **'ביקשנו עוד פרטים על הבקשה לדף נוסף'**
  String get requestNeedsInfo;

  /// No description provided for @adminAsks.
  ///
  /// In he, this message translates to:
  /// **'שאלה מצוות Kulampo'**
  String get adminAsks;

  /// No description provided for @yourAnswer.
  ///
  /// In he, this message translates to:
  /// **'התשובה שלכם'**
  String get yourAnswer;

  /// No description provided for @sendAnswer.
  ///
  /// In he, this message translates to:
  /// **'שליחת תשובה'**
  String get sendAnswer;

  /// No description provided for @edit.
  ///
  /// In he, this message translates to:
  /// **'עריכה'**
  String get edit;

  /// No description provided for @edited.
  ///
  /// In he, this message translates to:
  /// **'נערך'**
  String get edited;

  /// No description provided for @editHint.
  ///
  /// In he, this message translates to:
  /// **'אפשר לתקן טעויות קטנות בלבד, עד 24 שעות מהפרסום'**
  String get editHint;

  /// No description provided for @editTooBig.
  ///
  /// In he, this message translates to:
  /// **'אפשר לתקן רק טעויות קטנות. לשינוי גדול כתבו חדש'**
  String get editTooBig;

  /// No description provided for @editWindowClosed.
  ///
  /// In he, this message translates to:
  /// **'עברו 24 שעות, כבר אי אפשר לערוך'**
  String get editWindowClosed;

  /// No description provided for @editTextOnly.
  ///
  /// In he, this message translates to:
  /// **'בעריכה אפשר לשנות רק את הטקסט'**
  String get editTextOnly;

  /// No description provided for @privacyPolicy.
  ///
  /// In he, this message translates to:
  /// **'מדיניות פרטיות'**
  String get privacyPolicy;

  /// No description provided for @termsOfUse.
  ///
  /// In he, this message translates to:
  /// **'תנאי שימוש'**
  String get termsOfUse;

  /// No description provided for @agreeTerms.
  ///
  /// In he, this message translates to:
  /// **'בהרשמה אתם מסכימים לתנאי השימוש ולמדיניות הפרטיות'**
  String get agreeTerms;

  /// No description provided for @openPhoto.
  ///
  /// In he, this message translates to:
  /// **'פתיחת התמונה'**
  String get openPhoto;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr', 'he', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
    case 'he':
      return AppLocalizationsHe();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
