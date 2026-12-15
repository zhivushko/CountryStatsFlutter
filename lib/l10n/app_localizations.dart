import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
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
    Locale('en'),
    Locale('ru'),
  ];

  /// Название приложения
  ///
  /// In en, this message translates to:
  /// **'Country Stats'**
  String get appName;

  /// Заголовок поля 'Название страны'
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get countryName;

  /// Заголовок поля 'Столица'
  ///
  /// In en, this message translates to:
  /// **'Capital'**
  String get countryCapital;

  /// Заголовок поля 'Регион'
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get countryRegion;

  /// Заголовок поля 'Население'
  ///
  /// In en, this message translates to:
  /// **'Population'**
  String get countryPopularity;

  /// Заголовок поля 'Городское население'
  ///
  /// In en, this message translates to:
  /// **'Urban population'**
  String get countryUrb;

  /// Заголовок поля 'Сельское население'
  ///
  /// In en, this message translates to:
  /// **'Rural population'**
  String get countryRur;

  /// Заголовок поля 'ВВП'
  ///
  /// In en, this message translates to:
  /// **'GDP'**
  String get countryGdp;

  /// Заголовок поля 'Код страны'
  ///
  /// In en, this message translates to:
  /// **'Country Code'**
  String get countryCode;

  /// Единица измерения для населения
  ///
  /// In en, this message translates to:
  /// **'people'**
  String get peopleUnit;

  /// Заголовок раздела 'Страны-соседи'
  ///
  /// In en, this message translates to:
  /// **'Country neighbours'**
  String get countryNeighbours;

  /// Сообщение, когда поиск не дал результатов
  ///
  /// In en, this message translates to:
  /// **'Not found :('**
  String get noResults;

  /// Заголовок поля 'Урбанизация'
  ///
  /// In en, this message translates to:
  /// **'Urbanization'**
  String get urbanization;

  /// Подсказка/кнопка поиска
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// Обновление страницы
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Ошибка загрузки
  ///
  /// In en, this message translates to:
  /// **'Error Loading'**
  String get errorLoad;

  /// No description provided for @cachedDataNotice.
  ///
  /// In en, this message translates to:
  /// **'Showing saved data'**
  String get cachedDataNotice;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @favoritesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet'**
  String get favoritesEmpty;

  /// No description provided for @addToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get addToFavorites;

  /// No description provided for @removeFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get removeFromFavorites;

  /// No description provided for @selectCountryHint.
  ///
  /// In en, this message translates to:
  /// **'Select a country from the list'**
  String get selectCountryHint;

  /// No description provided for @exportFavorites.
  ///
  /// In en, this message translates to:
  /// **'Export favorites'**
  String get exportFavorites;

  /// No description provided for @exportDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded {fileName}'**
  String exportDownloaded(String fileName);

  /// No description provided for @exportSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to: {path}'**
  String exportSaved(String path);

  /// No description provided for @exportUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Export is not supported on this platform'**
  String get exportUnsupported;

  /// No description provided for @exportError.
  ///
  /// In en, this message translates to:
  /// **'Export error: {message}'**
  String exportError(String message);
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
      <String>['en', 'ru'].contains(locale.languageCode);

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
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
