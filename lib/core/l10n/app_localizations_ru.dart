// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get motiv => 'Ребята, мы победим!';

  @override
  String get motivAuthor => 'Азим Пулат';

  @override
  String get settings => 'Настройки';

  @override
  String get language => 'Язык';

  @override
  String get theme => 'Тема';

  @override
  String get aboutApp => 'О приложении';

  @override
  String get day => 'Дневная';

  @override
  String get night => 'Ночная';

  @override
  String get version => 'Версия';

  @override
  String get appDescription =>
      'Приложение для ежедневного вдохновения и мудрых слов. Построено на Clean Architecture + BLoC.';

  @override
  String get dailyQuote => 'Цитата дня';

  @override
  String get allQuotes => 'Все цитаты';

  @override
  String get home => 'Главная';

  @override
  String get favorites => 'Избранное';

  @override
  String favoritesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count цитаты',
      many: '$count цитат',
      few: '$count цитаты',
      one: '$count цитата',
    );
    return '$_temp0';
  }

  @override
  String get noFavorites => 'Нет избранных';

  @override
  String get saveQuotesToSeeThem =>
      'Сохраняйте понравившиеся цитаты, чтобы увидеть их здесь';

  @override
  String get viewQuotes => 'Просмотреть цитаты';

  @override
  String get quoteNotFound => 'Цитата не найдена';

  @override
  String get backToHome => 'На главную';

  @override
  String get copied => 'Скопировано';

  @override
  String get saved => 'Сохранено';

  @override
  String get removed => 'Удалено';

  @override
  String get save => 'Сохранить';

  @override
  String get share => 'Поделиться';

  @override
  String get errorOccurred => 'Произошла ошибка';

  @override
  String get retry => 'Повторить';

  @override
  String get wisdom => 'Wisdom · Donolik · Мудрость';

  @override
  String get skip => 'Пропустить';

  @override
  String get next => 'Далее';

  @override
  String get getStarted => 'Начать';

  @override
  String get dailyInspiration => 'Ежедневное вдохновение';

  @override
  String get dailyInspirationDesc =>
      'Начинайте свой день каждый раз с новых мудрых слов.';

  @override
  String get saveFavorites => 'Сохраняйте в избранное';

  @override
  String get saveFavoritesDesc =>
      'Сохраняйте понравившиеся цитаты и перечитывайте их в любое время.';

  @override
  String get threeLanguages => 'На 3 языках';

  @override
  String get threeLanguagesDesc =>
      'Работает на узбекском, русском и английском языках.';
}
