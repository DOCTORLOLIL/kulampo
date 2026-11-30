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
}
