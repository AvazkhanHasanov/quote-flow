// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get motiv => 'Guys, we will win!';

  @override
  String get motivAuthor => 'Azim Pulat';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get aboutApp => 'About app';

  @override
  String get day => 'Day';

  @override
  String get night => 'Night';

  @override
  String get version => 'Version';

  @override
  String get appDescription =>
      'Daily inspiration and quotes application. Built with Clean Architecture + BLoC.';

  @override
  String get dailyQuote => 'Daily quote';

  @override
  String get allQuotes => 'All quotes';

  @override
  String get home => 'Home';

  @override
  String get favorites => 'Favorites';

  @override
  String favoritesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count quotes',
      one: '$count quote',
    );
    return '$_temp0';
  }

  @override
  String get noFavorites => 'No favorites';

  @override
  String get saveQuotesToSeeThem =>
      'Save your favorite quotes to see them here';

  @override
  String get viewQuotes => 'View quotes';

  @override
  String get quoteNotFound => 'Quote not found';

  @override
  String get backToHome => 'Back to home';

  @override
  String get copied => 'Copied';

  @override
  String get saved => 'Saved';

  @override
  String get removed => 'Removed';

  @override
  String get save => 'Save';

  @override
  String get share => 'Share';

  @override
  String get errorOccurred => 'An error occurred';

  @override
  String get retry => 'Retry';

  @override
  String get wisdom => 'Wisdom · Donolik · Мудрость';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get started';

  @override
  String get dailyInspiration => 'Daily inspiration';

  @override
  String get dailyInspirationDesc =>
      'Start your day with new wise words every day.';

  @override
  String get saveFavorites => 'Save favorites';

  @override
  String get saveFavoritesDesc =>
      'Save the quotes you like and read them again anytime.';

  @override
  String get threeLanguages => 'In 3 languages';

  @override
  String get threeLanguagesDesc => 'Works in Uzbek, Russian, and English.';
}
