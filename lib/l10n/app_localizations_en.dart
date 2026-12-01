// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Kulampo';

  @override
  String get welcome => 'Welcome';

  @override
  String get loginGoogle => 'Continue with Google';

  @override
  String get loginApple => 'Continue with Apple';

  @override
  String get loginEmail => 'Continue with email';

  @override
  String get iAmFan => 'I\'m a fan';

  @override
  String get iAmArtist => 'I\'m an artist/politician';

  @override
  String get navHome => 'Home';

  @override
  String get navDiscover => 'Discover';

  @override
  String get navEvents => 'Events';

  @override
  String get navMessages => 'Messages';

  @override
  String get navProfile => 'Profile';

  @override
  String get follow => 'Follow';

  @override
  String get following => 'Following';

  @override
  String get notifications => 'Notifications';

  @override
  String get fansGroup => 'Fans group';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get logout => 'Log out';

  @override
  String get comingSoonVideo => 'Coming soon: upload videos directly';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get signIn => 'Sign in';

  @override
  String get signUp => 'Sign up';

  @override
  String get noAccount => 'No account? Sign up';

  @override
  String get haveAccount => 'Have an account? Sign in';

  @override
  String get or => 'or';

  @override
  String get checkEmail => 'We sent you an email to confirm your sign-up';

  @override
  String get errorGeneric => 'Something went wrong, please try again';

  @override
  String get chooseRole => 'How will you use Kulampo?';

  @override
  String get fanDesc => 'Follow artists and get updates';

  @override
  String get artistDesc => 'Manage your page, posts and shows';

  @override
  String get displayName => 'Display name';

  @override
  String get save => 'Save';

  @override
  String get saved => 'Saved';

  @override
  String get cancel => 'Cancel';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountConfirm =>
      'Your account and all your data will be permanently deleted. Continue?';

  @override
  String get delete => 'Delete';

  @override
  String get accessibility => 'Accessibility statement';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get role => 'Account type';

  @override
  String get myPage => 'My page';

  @override
  String get createPage => 'Create artist page';

  @override
  String get editPage => 'Edit page';

  @override
  String get artistName => 'Artist name';

  @override
  String get category => 'Category';

  @override
  String get categoryOther => 'Which category?';

  @override
  String get bio => 'About';

  @override
  String get links => 'Links';

  @override
  String get website => 'Website';

  @override
  String get pickAvatar => 'Choose profile photo';

  @override
  String get pickCover => 'Choose cover photo';

  @override
  String get verified => 'Verified account';

  @override
  String get posts => 'Posts';

  @override
  String get nameRequired => 'Name is required';

  @override
  String get createPagePrompt =>
      'You don\'t have an artist page yet. Let\'s create it';

  @override
  String get feed => 'Feed';

  @override
  String get myArtists => 'My artists';

  @override
  String get search => 'Search artists';

  @override
  String get all => 'All';

  @override
  String get popular => 'Popular';

  @override
  String followers(int count) {
    return '$count followers';
  }

  @override
  String get noResults => 'No artists found';

  @override
  String get pickFirstArtists => 'Who do you want to follow?';

  @override
  String get pickFirstArtistsSub =>
      'Pick a few artists. You can always add more';

  @override
  String get continueBtn => 'Continue';

  @override
  String get skip => 'Skip';

  @override
  String get noFollowsYet => 'You\'re not following any artists yet';

  @override
  String get discoverArtists => 'Discover artists';

  @override
  String get newPost => 'New post';

  @override
  String get whatsNew => 'What\'s new?';

  @override
  String get addPhotos => 'Photos (up to 4)';

  @override
  String get youtubeLink => 'YouTube link';

  @override
  String get linkUrl => 'Link';

  @override
  String get schedule => 'Schedule';

  @override
  String scheduledFor(String date) {
    return 'Scheduled for $date';
  }

  @override
  String get publish => 'Publish';

  @override
  String get comments => 'Comments';

  @override
  String get writeComment => 'Write a comment';

  @override
  String get send => 'Send';

  @override
  String get like => 'Like';

  @override
  String get report => 'Report';

  @override
  String get reportReason => 'Why are you reporting?';

  @override
  String get reasonSpam => 'Spam';

  @override
  String get reasonOffensive => 'Offensive content';

  @override
  String get reasonFake => 'Fake or impersonation';

  @override
  String get reasonOther => 'Other';

  @override
  String get reportSent => 'Thanks, your report was sent';

  @override
  String get deletePost => 'Delete post';

  @override
  String get deletePostConfirm => 'Delete this post?';

  @override
  String get openInYoutube => 'Watch on YouTube';

  @override
  String get emptyPost => 'The post is empty';

  @override
  String get invalidYoutube => 'Invalid YouTube link';

  @override
  String get noPostsYet => 'No posts yet';

  @override
  String get moreOptions => 'More options';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get playVideo => 'Play video';

  @override
  String get addEvent => 'Add event';

  @override
  String get editEvent => 'Edit event';

  @override
  String get eventTitle => 'Title';

  @override
  String get eventKind => 'Type';

  @override
  String get kindShow => 'Show';

  @override
  String get kindLecture => 'Lecture';

  @override
  String get kindConference => 'Conference';

  @override
  String get kindMeeting => 'Meet-up';

  @override
  String get kindOther => 'Other';

  @override
  String get dateTime => 'Date and time';

  @override
  String get venue => 'Venue';

  @override
  String get city => 'City';

  @override
  String get location => 'Location on map';

  @override
  String get pickLocation => 'Choose location';

  @override
  String get searchAddress => 'Search address or place';

  @override
  String get tapMapToPick => 'You can also tap the map';

  @override
  String get confirm => 'Confirm';

  @override
  String get ticketsLink => 'Tickets link';

  @override
  String get buyTickets => 'Tickets';

  @override
  String get notes => 'More details';

  @override
  String get titleRequired => 'Title and date are required';

  @override
  String get deleteEvent => 'Delete event';

  @override
  String get noEvents => 'No upcoming events';

  @override
  String get fromMyArtists => 'My artists';

  @override
  String get nearMe => 'Near me';

  @override
  String get useMyLocation => 'Use my location';

  @override
  String get orSearchCity => 'or search a city';

  @override
  String get locationDenied => 'No location permission. You can search a city';

  @override
  String kmAway(int km) {
    return '$km km';
  }

  @override
  String withinKm(int km) {
    return 'Within $km km';
  }

  @override
  String get listView => 'List';

  @override
  String get mapView => 'Map';

  @override
  String get openInMaps => 'Directions';

  @override
  String notifNewPost(String artist) {
    return '$artist published a new post';
  }

  @override
  String notifNewEvent(String artist, String title) {
    return '$artist – $title';
  }

  @override
  String get notifSettings => 'Notification settings';

  @override
  String get notifPosts => 'New posts';

  @override
  String get notifEvents => 'New events';

  @override
  String get onlyMyRegion => 'Events only in my area';

  @override
  String get myRegion => 'My area';

  @override
  String get myRegionNotSet => 'Not set — tap to choose';

  @override
  String get noNotifications => 'No notifications';

  @override
  String get writeMessage => 'Write a message';

  @override
  String get followToChat => 'Follow the artist to write in the group';

  @override
  String get groupClosed => 'The group is closed right now';

  @override
  String get groupOpen => 'Fans group open';

  @override
  String get dmsOpen => 'Accept private messages';

  @override
  String get sendMessage => 'Message';

  @override
  String get blockedWord => 'The message contains a blocked word';

  @override
  String get blockUser => 'Block user';

  @override
  String get blockFromGroup => 'Block from group and messages';

  @override
  String get userBlocked => 'User blocked';

  @override
  String get blockedByArtist =>
      'The artist blocked you from the group and messages';

  @override
  String get noMessages => 'No messages yet';

  @override
  String get dmsClosed => 'This artist isn\'t accepting private messages';

  @override
  String get artistBadge => 'Artist';

  @override
  String get team => 'Team';

  @override
  String get inviteMember => 'Invite team member';

  @override
  String get inviteHint => 'They need to sign up with this email';

  @override
  String get roleOwner => 'Owner';

  @override
  String get roleManager => 'Manager – everything except deleting the page';

  @override
  String get roleEditor => 'Content editor – posts';

  @override
  String get roleEvents => 'Events – events calendar';

  @override
  String get roleModerator => 'Moderator – group and messages';

  @override
  String get invitePending => 'Waiting to join';

  @override
  String get inviteSent => 'Invite saved';

  @override
  String get remove => 'Remove';

  @override
  String get myTeams => 'Pages I help manage';

  @override
  String invitedToTeam(String artist) {
    return '$artist invited you to their team';
  }

  @override
  String get accept => 'Accept';

  @override
  String get decline => 'Decline';

  @override
  String get leaveTeam => 'Leave team';

  @override
  String get emailInvalid => 'Invalid email';

  @override
  String get requestVerification => 'Request blue check';

  @override
  String get proofUrl => 'Link to your official account';

  @override
  String get proofHint =>
      'e.g. verified Instagram or YouTube. Tip: add \"Kulampo\" to its bio';

  @override
  String get requestSent => 'Request sent for review';

  @override
  String get requestPending => 'Request under review';

  @override
  String get requestRejected =>
      'Previous request was declined. You can try again';

  @override
  String get fanMode => 'Fan mode';

  @override
  String get artistMode => 'Artist mode';

  @override
  String get myPosts => 'Posts';

  @override
  String get fans => 'Fans';

  @override
  String get manage => 'Manage';

  @override
  String get totalLikes => 'Likes';

  @override
  String get followersLabel => 'Followers';

  @override
  String get nextEvent => 'Next event';

  @override
  String get promoTools => 'Promotion tools';

  @override
  String promoLocked(int count) {
    return 'Unlocks at 1,000 followers ($count/1000)';
  }

  @override
  String get pageSettings => 'Page settings';

  @override
  String get personalSettings => 'My account';

  @override
  String get choosePage => 'Choose page';

  @override
  String get getTheApp => 'Get the app';

  @override
  String get scanToDownload => 'Scan with your phone to get Kulampo';

  @override
  String get writeNewPost => 'Write a new post';

  @override
  String get phone => 'Phone number';

  @override
  String get phoneHint => 'Never shown to anyone';

  @override
  String get phoneInvalid => 'Invalid phone number';

  @override
  String get countryCode => 'Code';

  @override
  String get verifyPhone => 'Verify phone';

  @override
  String get phoneVerified => 'Phone verified';

  @override
  String get sendCode => 'Send code by SMS';

  @override
  String get enterCode => 'The code you received';

  @override
  String get smsNotReady =>
      'SMS verification isn\'t active yet. Please try later';

  @override
  String get codeWrong => 'Wrong or expired code';

  @override
  String get artistPhoneRequired => 'Verify your phone to open an artist page';

  @override
  String get newPage => 'Another artist page';

  @override
  String get pageRequest => 'Request another page';

  @override
  String get pageRequestIntro =>
      'You can open up to 2 pages. Another page needs approval. Tell us in a few sentences why you need it';

  @override
  String get existingPages => 'Your current pages';

  @override
  String get requestedName => 'Name of the new page';

  @override
  String get reasonLabel => 'Why do you need another page?';

  @override
  String get reasonTooShort => 'Please write at least one sentence';

  @override
  String get sendRequest => 'Send request';

  @override
  String get requestApproved => 'Approved! You can create the page';

  @override
  String get requestDeclined => 'Your request for another page was declined';

  @override
  String get requestNeedsInfo => 'We need more details about your page request';

  @override
  String get adminAsks => 'Question from the Kulampo team';

  @override
  String get yourAnswer => 'Your answer';

  @override
  String get sendAnswer => 'Send answer';

  @override
  String get edit => 'Edit';

  @override
  String get edited => 'edited';

  @override
  String get editHint => 'Only small fixes, up to 24 hours after posting';

  @override
  String get editTooBig =>
      'Only small fixes are allowed. For bigger changes, write a new one';

  @override
  String get editWindowClosed => 'More than 24 hours passed, editing is closed';

  @override
  String get editTextOnly => 'Only the text can be edited';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get termsOfUse => 'Terms of use';

  @override
  String get agreeTerms =>
      'By signing up you agree to the Terms of use and the Privacy policy';

  @override
  String get openPhoto => 'Open photo';
}
