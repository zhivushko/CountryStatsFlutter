# Country Stats (Flutter) — ЛР6

## Тема

Разработка кроссплатформенного приложения **Country Stats** на Flutter с хранением настроек и кэша (`shared_preferences`), разделом «Избранное», адаптивной двухколоночной раскладкой (`go_router` + `ShellRoute`) и экспортом избранного в файл (`web` / `path_provider`).

## Предметная область

Приложение представляет собой каталог стран со статистикой из открытого **World Bank API** (`https://api.worldbank.org/v2`):

- название, ISO-код, столица, регион;
- население, ВВП (за 2023 год);
- доля городского и сельского населения (в процентах) на графике;
- список стран-соседей по региону.

Новое в ЛР6:
- сохранение темы и языка до первого кадра (`SharedPreferencesWithCache`);
- оффлайн-кэширование страниц списка и просмотренных деталей (`SharedPreferencesAsync`) с плашкой «Показаны сохранённые данные»;
- раздел «Избранное» с хранением полных моделей стран и кнопкой-звездой на детальном экране;
- адаптивный интерфейс: при ширине окна `>= 840` список отображается слева, а деталь или избранное — справа;
- экспорт избранного в JSON-файл (скачивание в браузере через `package:web` и сохранение на диск через `path_provider` + `dart:io` на Windows Desktop).

## Скриншоты

### Список без сети с плашкой и раздел «Избранное»
![Список без сети и избранное](images/cached_and_favourite.png)

### Узкое окно браузера и ключи в Local Storage
![Узкое окно и Local Storage](images/narrow_browser_screen_and_keys.png)

### Широкое окно браузера (>= 840)
![Широкое окно браузера](images/wide_browser_screen.png)

### Экспорт избранного в браузере
![Экспорт в браузере](images/download.png)

### Второй таргет (Windows Desktop) и экспорт на диск
![Экспорт на Windows Desktop](images/download_desktop.png)

## Архитектура

### `common/`

- `settings/settings_storage.dart` — обёртка над `SharedPreferencesWithCache` для чтения и записи темы и языка до `runApp`.
- `layout/adaptive_shell.dart` — адаптивный каркас (`kWideLayoutBreakpoint = 840`), переключающий одноколоночную и двухколоночную раскладки.
- `platform/` — `ExportResult` (`sealed class`), условный импорт `file_export.dart` (`file_export_web.dart` / `file_export_io.dart`).
- `network/` — конфигурация `Dio` (`dio_client.dart`) и типизированные ошибки `LoadException` (`NetworkLoadException`, `ServerLoadException`).
- `navigation/app_router.dart` — `GoRouter` с `ShellRoute` и анимацией переходов `CustomTransitionPage`.
- `widgets/AppScaffold.dart`, `widgets/cached_data_banner.dart` — общий `AppBar` и плашка сохранённых данных.

### `feature/countrystats/data/`

- `api/world_bank_api.dart` — запросы к World Bank API (`/country`, `/country/{code}`, `/country/{code}/indicator/{ind}`).
- `dto/` — сетевые DTO (`CountryDto`, `IndicatorRowDto`) и DTO хранилища (`StoredCountryDto`) на `json_serializable`.
- `data_sources/` — `NetworkCountryDataSource` и `LocalCountryDataSource` (`SharedPreferencesAsync`).
- `mappers/` — преобразование моделей (`country_mapper.dart`, `stored_country_mapper.dart`).
- `network_country_repository.dart` — работа с сетью и fallback на локальный кэш при `NetworkLoadException`.
- `favorites_repository.dart` — хранение и экспорт избранных стран.

### `feature/countrystats/presentation/`

- `bloc/` — `CountryListCubit`, `CountryDetailCubit`, `FavoritesCubit`, `ThemeProvider`, `LocaleProvider`.
- `model/` — состояния `CountryListState` (`GdpStatus`, `isFromCache`), `CountryDetailState` (`isFromCache`), `FavoritesState`.
- `view/` — экраны (`CountryListScreen`, `CountryDetailScreen`, `FavoritesScreen`) и виджеты.

## Команды запуска

1. Установить зависимости:
   ```bash
   flutter pub get
   ```
2. Сгенерировать код DTO (`json_serializable`) и файлы локализации:
   ```bash
   dart run build_runner build
   flutter gen-l10n
   ```
3. Запуск в браузере (фиксированный порт обязателен для сохранения `LocalStorage`):
   ```bash
   flutter run -d chrome --web-port 8080
   ```
4. Запуск на втором таргете (Windows Desktop):
   ```bash
   flutter run -d windows
   ```
