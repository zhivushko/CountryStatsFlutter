// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appName => 'Статистика стран';

  @override
  String get countryName => 'Название';

  @override
  String get countryCapital => 'Столица';

  @override
  String get countryRegion => 'Регион';

  @override
  String get countryPopularity => 'Население';

  @override
  String get countryUrb => 'Городское население';

  @override
  String get countryRur => 'Сельское население';

  @override
  String get countryGdp => 'ВВП';

  @override
  String get countryCode => 'Код страны';

  @override
  String get peopleUnit => 'чел.';

  @override
  String get countryNeighbours => 'Страны-соседи';

  @override
  String get noResults => 'Не найдено :(';

  @override
  String get urbanization => 'Урбанизация';

  @override
  String get search => 'Поиск';

  @override
  String get retry => 'Обновить';

  @override
  String get errorLoad => 'Ошибка загрузки';

  @override
  String get cachedDataNotice => 'Показаны сохранённые данные';

  @override
  String get favorites => 'Избранное';

  @override
  String get favoritesEmpty => 'В избранном пока пусто';

  @override
  String get addToFavorites => 'Добавить в избранное';

  @override
  String get removeFromFavorites => 'Убрать из избранного';

  @override
  String get selectCountryHint => 'Выберите страну из списка';

  @override
  String get exportFavorites => 'Экспортировать избранное';

  @override
  String exportDownloaded(String fileName) {
    return 'Файл $fileName скачан';
  }

  @override
  String exportSaved(String path) {
    return 'Сохранено: $path';
  }

  @override
  String get exportUnsupported => 'Экспорт не поддерживается на этой платформе';

  @override
  String exportError(String message) {
    return 'Ошибка экспорта: $message';
  }
}
