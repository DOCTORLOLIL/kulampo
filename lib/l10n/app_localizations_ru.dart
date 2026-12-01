// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Kulampo';

  @override
  String get welcome => 'Добро пожаловать';

  @override
  String get loginGoogle => 'Войти через Google';

  @override
  String get loginApple => 'Войти через Apple';

  @override
  String get loginEmail => 'Войти по e-mail';

  @override
  String get iAmFan => 'Я фанат';

  @override
  String get iAmArtist => 'Я артист/политик';

  @override
  String get navHome => 'Главная';

  @override
  String get navDiscover => 'Обзор';

  @override
  String get navEvents => 'Концерты';

  @override
  String get navMessages => 'Сообщения';

  @override
  String get navProfile => 'Профиль';

  @override
  String get follow => 'Подписаться';

  @override
  String get following => 'Вы подписаны';

  @override
  String get notifications => 'Уведомления';

  @override
  String get fansGroup => 'Группа фанатов';

  @override
  String get settings => 'Настройки';

  @override
  String get language => 'Язык';

  @override
  String get logout => 'Выйти';

  @override
  String get comingSoonVideo => 'Скоро: загрузка видео напрямую';

  @override
  String get email => 'E-mail';

  @override
  String get password => 'Пароль';

  @override
  String get signIn => 'Войти';

  @override
  String get signUp => 'Регистрация';

  @override
  String get noAccount => 'Нет аккаунта? Зарегистрируйтесь';

  @override
  String get haveAccount => 'Уже есть аккаунт? Войти';

  @override
  String get or => 'или';

  @override
  String get checkEmail => 'Мы отправили письмо для подтверждения';

  @override
  String get errorGeneric => 'Что-то пошло не так, попробуйте снова';

  @override
  String get chooseRole => 'Как вы будете использовать Kulampo?';

  @override
  String get fanDesc => 'Следите за артистами и получайте новости';

  @override
  String get artistDesc => 'Управляйте страницей, постами и концертами';

  @override
  String get displayName => 'Отображаемое имя';

  @override
  String get save => 'Сохранить';

  @override
  String get saved => 'Сохранено';

  @override
  String get cancel => 'Отмена';

  @override
  String get deleteAccount => 'Удалить аккаунт';

  @override
  String get deleteAccountConfirm =>
      'Аккаунт и все данные будут удалены навсегда. Продолжить?';

  @override
  String get delete => 'Удалить';

  @override
  String get accessibility => 'Заявление о доступности';

  @override
  String get comingSoon => 'Скоро';

  @override
  String get role => 'Тип аккаунта';

  @override
  String get myPage => 'Моя страница';

  @override
  String get createPage => 'Создать страницу артиста';

  @override
  String get editPage => 'Редактировать страницу';

  @override
  String get artistName => 'Имя артиста';

  @override
  String get category => 'Категория';

  @override
  String get categoryOther => 'Какая категория?';

  @override
  String get bio => 'О себе';

  @override
  String get links => 'Ссылки';

  @override
  String get website => 'Сайт';

  @override
  String get pickAvatar => 'Выбрать фото профиля';

  @override
  String get pickCover => 'Выбрать обложку';

  @override
  String get verified => 'Подтверждённый аккаунт';

  @override
  String get posts => 'Посты';

  @override
  String get nameRequired => 'Укажите имя';

  @override
  String get createPagePrompt =>
      'У вас ещё нет страницы артиста. Давайте создадим';

  @override
  String get feed => 'Лента';

  @override
  String get myArtists => 'Мои артисты';

  @override
  String get search => 'Поиск артистов';

  @override
  String get all => 'Все';

  @override
  String get popular => 'Популярные';

  @override
  String followers(int count) {
    return '$count подписчиков';
  }

  @override
  String get noResults => 'Артисты не найдены';

  @override
  String get pickFirstArtists => 'На кого вы хотите подписаться?';

  @override
  String get pickFirstArtistsSub =>
      'Выберите несколько артистов — добавить можно всегда';

  @override
  String get continueBtn => 'Продолжить';

  @override
  String get skip => 'Пропустить';

  @override
  String get noFollowsYet => 'Вы пока ни на кого не подписаны';

  @override
  String get discoverArtists => 'Найти артистов';

  @override
  String get newPost => 'Новый пост';

  @override
  String get whatsNew => 'Что нового?';

  @override
  String get addPhotos => 'Фото (до 4)';

  @override
  String get youtubeLink => 'Ссылка на YouTube';

  @override
  String get linkUrl => 'Ссылка';

  @override
  String get schedule => 'Запланировать';

  @override
  String scheduledFor(String date) {
    return 'Запланировано на $date';
  }

  @override
  String get publish => 'Опубликовать';

  @override
  String get comments => 'Комментарии';

  @override
  String get writeComment => 'Написать комментарий';

  @override
  String get send => 'Отправить';

  @override
  String get like => 'Нравится';

  @override
  String get report => 'Пожаловаться';

  @override
  String get reportReason => 'Причина жалобы?';

  @override
  String get reasonSpam => 'Спам';

  @override
  String get reasonOffensive => 'Оскорбительный контент';

  @override
  String get reasonFake => 'Фейк или выдача себя за другого';

  @override
  String get reasonOther => 'Другое';

  @override
  String get reportSent => 'Спасибо, жалоба отправлена';

  @override
  String get deletePost => 'Удалить пост';

  @override
  String get deletePostConfirm => 'Удалить этот пост?';

  @override
  String get openInYoutube => 'Смотреть на YouTube';

  @override
  String get emptyPost => 'Пост пустой';

  @override
  String get invalidYoutube => 'Неверная ссылка YouTube';

  @override
  String get noPostsYet => 'Пока нет постов';

  @override
  String get moreOptions => 'Ещё';

  @override
  String get removePhoto => 'Удалить фото';

  @override
  String get playVideo => 'Воспроизвести видео';

  @override
  String get addEvent => 'Добавить событие';

  @override
  String get editEvent => 'Изменить событие';

  @override
  String get eventTitle => 'Название';

  @override
  String get eventKind => 'Тип';

  @override
  String get kindShow => 'Концерт';

  @override
  String get kindLecture => 'Лекция';

  @override
  String get kindConference => 'Конференция';

  @override
  String get kindMeeting => 'Встреча';

  @override
  String get kindOther => 'Другое';

  @override
  String get dateTime => 'Дата и время';

  @override
  String get venue => 'Место';

  @override
  String get city => 'Город';

  @override
  String get location => 'Место на карте';

  @override
  String get pickLocation => 'Выбрать место';

  @override
  String get searchAddress => 'Поиск адреса или места';

  @override
  String get tapMapToPick => 'Можно также нажать на карту';

  @override
  String get confirm => 'Подтвердить';

  @override
  String get ticketsLink => 'Ссылка на билеты';

  @override
  String get buyTickets => 'Билеты';

  @override
  String get notes => 'Подробнее';

  @override
  String get titleRequired => 'Укажите название и дату';

  @override
  String get deleteEvent => 'Удалить событие';

  @override
  String get noEvents => 'Нет предстоящих событий';

  @override
  String get fromMyArtists => 'Мои артисты';

  @override
  String get nearMe => 'Рядом со мной';

  @override
  String get useMyLocation => 'Моё местоположение';

  @override
  String get orSearchCity => 'или найдите город';

  @override
  String get locationDenied => 'Нет доступа к геолокации. Найдите город';

  @override
  String kmAway(int km) {
    return '$km км';
  }

  @override
  String withinKm(int km) {
    return 'В радиусе $km км';
  }

  @override
  String get listView => 'Список';

  @override
  String get mapView => 'Карта';

  @override
  String get openInMaps => 'Маршрут';

  @override
  String notifNewPost(String artist) {
    return '$artist опубликовал(а) новый пост';
  }

  @override
  String notifNewEvent(String artist, String title) {
    return '$artist – $title';
  }

  @override
  String get notifSettings => 'Настройки уведомлений';

  @override
  String get notifPosts => 'Новые посты';

  @override
  String get notifEvents => 'Новые события';

  @override
  String get onlyMyRegion => 'События только в моём районе';

  @override
  String get myRegion => 'Мой район';

  @override
  String get myRegionNotSet => 'Не выбран — нажмите, чтобы выбрать';

  @override
  String get noNotifications => 'Нет уведомлений';

  @override
  String get writeMessage => 'Написать сообщение';

  @override
  String get followToChat => 'Подпишитесь, чтобы писать в группе';

  @override
  String get groupClosed => 'Группа сейчас закрыта';

  @override
  String get groupOpen => 'Группа фанатов открыта';

  @override
  String get dmsOpen => 'Принимать личные сообщения';

  @override
  String get sendMessage => 'Написать';

  @override
  String get blockedWord => 'Сообщение содержит запрещённое слово';

  @override
  String get blockUser => 'Заблокировать пользователя';

  @override
  String get blockFromGroup => 'Заблокировать в группе и сообщениях';

  @override
  String get userBlocked => 'Пользователь заблокирован';

  @override
  String get blockedByArtist => 'Артист заблокировал вас в группе и сообщениях';

  @override
  String get noMessages => 'Сообщений пока нет';

  @override
  String get dmsClosed => 'Артист не принимает личные сообщения';

  @override
  String get artistBadge => 'Артист';

  @override
  String get team => 'Команда';

  @override
  String get inviteMember => 'Пригласить в команду';

  @override
  String get inviteHint => 'Нужно зарегистрироваться с этим e-mail';

  @override
  String get roleOwner => 'Владелец';

  @override
  String get roleManager => 'Менеджер – всё, кроме удаления страницы';

  @override
  String get roleEditor => 'Редактор – посты';

  @override
  String get roleEvents => 'События – афиша';

  @override
  String get roleModerator => 'Модератор – группа и сообщения';

  @override
  String get invitePending => 'Ожидает';

  @override
  String get inviteSent => 'Приглашение сохранено';

  @override
  String get remove => 'Удалить';

  @override
  String get myTeams => 'Страницы, где я в команде';

  @override
  String invitedToTeam(String artist) {
    return '$artist приглашает вас в команду';
  }

  @override
  String get accept => 'Принять';

  @override
  String get decline => 'Отклонить';

  @override
  String get leaveTeam => 'Покинуть команду';

  @override
  String get emailInvalid => 'Неверный e-mail';

  @override
  String get requestVerification => 'Запросить галочку';

  @override
  String get proofUrl => 'Ссылка на официальный аккаунт';

  @override
  String get proofHint =>
      'Например, подтверждённый Instagram или YouTube. Добавьте «Kulampo» в био';

  @override
  String get requestSent => 'Запрос отправлен';

  @override
  String get requestPending => 'Запрос на рассмотрении';

  @override
  String get requestRejected =>
      'Предыдущий запрос отклонён. Можно отправить снова';

  @override
  String get fanMode => 'Режим фаната';

  @override
  String get artistMode => 'Режим артиста';

  @override
  String get myPosts => 'Посты';

  @override
  String get fans => 'Фанаты';

  @override
  String get manage => 'Управление';

  @override
  String get totalLikes => 'Лайки';

  @override
  String get followersLabel => 'Подписчики';

  @override
  String get nextEvent => 'Следующее событие';

  @override
  String get promoTools => 'Инструменты продвижения';

  @override
  String promoLocked(int count) {
    return 'Откроется при 1000 подписчиков ($count/1000)';
  }

  @override
  String get pageSettings => 'Настройки страницы';

  @override
  String get personalSettings => 'Мой аккаунт';

  @override
  String get choosePage => 'Выбрать страницу';

  @override
  String get getTheApp => 'Скачать приложение';

  @override
  String get scanToDownload => 'Отсканируйте телефоном, чтобы скачать Kulampo';

  @override
  String get writeNewPost => 'Написать пост';

  @override
  String get phone => 'Номер телефона';

  @override
  String get phoneHint => 'Никому не показывается';

  @override
  String get phoneInvalid => 'Неверный номер';

  @override
  String get countryCode => 'Код';

  @override
  String get verifyPhone => 'Подтвердить телефон';

  @override
  String get phoneVerified => 'Телефон подтверждён';

  @override
  String get sendCode => 'Отправить код по SMS';

  @override
  String get enterCode => 'Полученный код';

  @override
  String get smsNotReady => 'SMS-подтверждение пока не работает';

  @override
  String get codeWrong => 'Неверный или просроченный код';

  @override
  String get artistPhoneRequired =>
      'Подтвердите телефон, чтобы создать страницу';

  @override
  String get newPage => 'Ещё одна страница';

  @override
  String get pageRequest => 'Запрос ещё одной страницы';

  @override
  String get pageRequestIntro =>
      'Можно открыть 2 страницы. Для ещё одной нужно одобрение. Объясните, зачем она нужна';

  @override
  String get existingPages => 'Ваши страницы';

  @override
  String get requestedName => 'Название новой страницы';

  @override
  String get reasonLabel => 'Зачем нужна ещё одна страница?';

  @override
  String get reasonTooShort => 'Напишите хотя бы одно предложение';

  @override
  String get sendRequest => 'Отправить запрос';

  @override
  String get requestApproved => 'Одобрено! Можно создать страницу';

  @override
  String get requestDeclined => 'Запрос на страницу отклонён';

  @override
  String get requestNeedsInfo => 'Нужны подробности по запросу страницы';

  @override
  String get adminAsks => 'Вопрос от команды Kulampo';

  @override
  String get yourAnswer => 'Ваш ответ';

  @override
  String get sendAnswer => 'Отправить ответ';

  @override
  String get edit => 'Изменить';

  @override
  String get edited => 'изменено';

  @override
  String get editHint => 'Только небольшие исправления, в течение 24 часов';

  @override
  String get editTooBig =>
      'Можно только небольшие исправления. Для большего — напишите новое';

  @override
  String get editWindowClosed =>
      'Прошло более 24 часов, редактирование закрыто';

  @override
  String get editTextOnly => 'Можно изменить только текст';

  @override
  String get privacyPolicy => 'Политика конфиденциальности';

  @override
  String get termsOfUse => 'Условия использования';

  @override
  String get agreeTerms =>
      'Регистрируясь, вы соглашаетесь с Условиями и Политикой конфиденциальности';

  @override
  String get openPhoto => 'Открыть фото';
}
