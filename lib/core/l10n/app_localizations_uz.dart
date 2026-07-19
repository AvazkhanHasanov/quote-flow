// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class AppLocalizationsUz extends AppLocalizations {
  AppLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get motiv => 'Bollar, biz yutamiz!';

  @override
  String get motivAuthor => 'Azim Pulat';

  @override
  String get settings => 'Sozlamalar';

  @override
  String get language => 'TIL';

  @override
  String get theme => 'MAVZU';

  @override
  String get aboutApp => 'ILOVA HAQIDA';

  @override
  String get day => 'Kunduz';

  @override
  String get night => 'Tungi';

  @override
  String get version => 'Versiya';

  @override
  String get appDescription =>
      'Kunlik ilhom va hikmatli so\'zlar ilovasi. Clean Architecture + BLoC bilan qurilgan.';

  @override
  String get dailyQuote => 'KUNLIK SITAT';

  @override
  String get allQuotes => 'BARCHA SITATLAR';

  @override
  String get home => 'Bosh sahifa';

  @override
  String get favorites => 'Sevimlilar';

  @override
  String favoritesCount(int count) {
    return '$count ta sitat';
  }

  @override
  String get noFavorites => 'Sevimlilar yo\'q';

  @override
  String get saveQuotesToSeeThem =>
      'Yoqqan sitatlarni saqlang va bu yerda ko\'ring';

  @override
  String get viewQuotes => 'Sitatlarni ko\'rish';

  @override
  String get quoteNotFound => 'Sitat topilmadi';

  @override
  String get backToHome => 'Bosh sahifaga qaytish';

  @override
  String get copied => 'Nusxa olindi';

  @override
  String get saved => 'Saqlandi';

  @override
  String get removed => 'Olib tashlandi';

  @override
  String get save => 'Saqlash';

  @override
  String get share => 'Ulashish';

  @override
  String get errorOccurred => 'Xatolik yuz berdi';

  @override
  String get retry => 'Qayta urinish';

  @override
  String get wisdom => 'Wisdom · Donolik · Мудрость';

  @override
  String get skip => 'O\'tkazib yuborish';

  @override
  String get next => 'Keyingisi';

  @override
  String get getStarted => 'Boshlash';

  @override
  String get dailyInspiration => 'Kunlik ilhom';

  @override
  String get dailyInspirationDesc =>
      'Har kuni yangi hikmatli so\'zlar bilan kuningizni boshlang.';

  @override
  String get saveFavorites => 'Sevimlilarni saqlang';

  @override
  String get saveFavoritesDesc =>
      'Yoqqan sitatlarni saqlang va istalgan vaqt qaytib o\'qing.';

  @override
  String get threeLanguages => '3 tilda';

  @override
  String get threeLanguagesDesc => 'O\'zbek, Rus va Ingliz tillarida ishlaydi.';
}
