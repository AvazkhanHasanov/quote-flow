import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_uz.dart';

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
    Locale('en'),
    Locale('ru'),
    Locale('uz'),
  ];

  /// No description provided for @motiv.
  ///
  /// In uz, this message translates to:
  /// **'Bollar, biz yutamiz!'**
  String get motiv;

  /// No description provided for @motivAuthor.
  ///
  /// In uz, this message translates to:
  /// **'Azim Pulat'**
  String get motivAuthor;

  /// No description provided for @settings.
  ///
  /// In uz, this message translates to:
  /// **'Sozlamalar'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In uz, this message translates to:
  /// **'TIL'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In uz, this message translates to:
  /// **'MAVZU'**
  String get theme;

  /// No description provided for @aboutApp.
  ///
  /// In uz, this message translates to:
  /// **'ILOVA HAQIDA'**
  String get aboutApp;

  /// No description provided for @day.
  ///
  /// In uz, this message translates to:
  /// **'Kunduz'**
  String get day;

  /// No description provided for @night.
  ///
  /// In uz, this message translates to:
  /// **'Tungi'**
  String get night;

  /// No description provided for @version.
  ///
  /// In uz, this message translates to:
  /// **'Versiya'**
  String get version;

  /// No description provided for @appDescription.
  ///
  /// In uz, this message translates to:
  /// **'Kunlik ilhom va hikmatli so\'zlar ilovasi. Clean Architecture + BLoC bilan qurilgan.'**
  String get appDescription;

  /// No description provided for @dailyQuote.
  ///
  /// In uz, this message translates to:
  /// **'KUNLIK SITAT'**
  String get dailyQuote;

  /// No description provided for @allQuotes.
  ///
  /// In uz, this message translates to:
  /// **'BARCHA SITATLAR'**
  String get allQuotes;

  /// No description provided for @home.
  ///
  /// In uz, this message translates to:
  /// **'Bosh sahifa'**
  String get home;

  /// No description provided for @favorites.
  ///
  /// In uz, this message translates to:
  /// **'Sevimlilar'**
  String get favorites;

  /// No description provided for @favoritesCount.
  ///
  /// In uz, this message translates to:
  /// **'{count} ta sitat'**
  String favoritesCount(int count);

  /// No description provided for @noFavorites.
  ///
  /// In uz, this message translates to:
  /// **'Sevimlilar yo\'q'**
  String get noFavorites;

  /// No description provided for @saveQuotesToSeeThem.
  ///
  /// In uz, this message translates to:
  /// **'Yoqqan sitatlarni saqlang va bu yerda ko\'ring'**
  String get saveQuotesToSeeThem;

  /// No description provided for @viewQuotes.
  ///
  /// In uz, this message translates to:
  /// **'Sitatlarni ko\'rish'**
  String get viewQuotes;

  /// No description provided for @quoteNotFound.
  ///
  /// In uz, this message translates to:
  /// **'Sitat topilmadi'**
  String get quoteNotFound;

  /// No description provided for @backToHome.
  ///
  /// In uz, this message translates to:
  /// **'Bosh sahifaga qaytish'**
  String get backToHome;

  /// No description provided for @copied.
  ///
  /// In uz, this message translates to:
  /// **'Nusxa olindi'**
  String get copied;

  /// No description provided for @saved.
  ///
  /// In uz, this message translates to:
  /// **'Saqlandi'**
  String get saved;

  /// No description provided for @removed.
  ///
  /// In uz, this message translates to:
  /// **'Olib tashlandi'**
  String get removed;

  /// No description provided for @save.
  ///
  /// In uz, this message translates to:
  /// **'Saqlash'**
  String get save;

  /// No description provided for @share.
  ///
  /// In uz, this message translates to:
  /// **'Ulashish'**
  String get share;

  /// No description provided for @errorOccurred.
  ///
  /// In uz, this message translates to:
  /// **'Xatolik yuz berdi'**
  String get errorOccurred;

  /// No description provided for @retry.
  ///
  /// In uz, this message translates to:
  /// **'Qayta urinish'**
  String get retry;

  /// No description provided for @wisdom.
  ///
  /// In uz, this message translates to:
  /// **'Wisdom · Donolik · Мудрость'**
  String get wisdom;

  /// No description provided for @skip.
  ///
  /// In uz, this message translates to:
  /// **'O\'tkazib yuborish'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In uz, this message translates to:
  /// **'Keyingisi'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In uz, this message translates to:
  /// **'Boshlash'**
  String get getStarted;

  /// No description provided for @dailyInspiration.
  ///
  /// In uz, this message translates to:
  /// **'Kunlik ilhom'**
  String get dailyInspiration;

  /// No description provided for @dailyInspirationDesc.
  ///
  /// In uz, this message translates to:
  /// **'Har kuni yangi hikmatli so\'zlar bilan kuningizni boshlang.'**
  String get dailyInspirationDesc;

  /// No description provided for @saveFavorites.
  ///
  /// In uz, this message translates to:
  /// **'Sevimlilarni saqlang'**
  String get saveFavorites;

  /// No description provided for @saveFavoritesDesc.
  ///
  /// In uz, this message translates to:
  /// **'Yoqqan sitatlarni saqlang va istalgan vaqt qaytib o\'qing.'**
  String get saveFavoritesDesc;

  /// No description provided for @threeLanguages.
  ///
  /// In uz, this message translates to:
  /// **'3 tilda'**
  String get threeLanguages;

  /// No description provided for @threeLanguagesDesc.
  ///
  /// In uz, this message translates to:
  /// **'O\'zbek, Rus va Ingliz tillarida ishlaydi.'**
  String get threeLanguagesDesc;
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
      <String>['en', 'ru', 'uz'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ru':
      return AppLocalizationsRu();
    case 'uz':
      return AppLocalizationsUz();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
