# Country Stats (Flutter) — ЛР3

## Тема

Разработка кроссплатформенного приложения **Country Stats** на Flutter с использованием сети (`Dio`, `json_serializable`), `flutter_bloc` (`Cubit`), `go_router` и `flutter_localizations`.

## Предметная область

Приложение представляет собой каталог стран со статистикой из открытого **World Bank API** (`https://api.worldbank.org/v2`):

- название, ISO-код, столица, регион;
- население, ВВП (за 2023 год);
- доля городского и сельского населения (в процентах) на графике;
- список стран-соседей по региону.

Список стран загружается постранично (`page` / `per_page`) с последующей догрузкой ВВП и поддержкой поиска. Детальный экран `/country/:id` загружает карточку страны и её индикаторы независимыми параллельными запросами через `Future.wait`.

## Скриншоты

### Загрузка
![loading](images/loading.png)
### Список стран
![loading](images/list.png)
### Детальный экран
![loading](images/detail.png)
### Ошибка загрузки
![loading](images/error.png)

## Архитектура

Проект разделён на слои:

### `common/`

- `network/` — конфигурация `Dio` (`dio_client.dart`) и типизированные ошибки загрузки (`LoadException`: `NetworkLoadException`, `ServerLoadException`).
- `navigation/app_router.dart` — маршруты `go_router` (`/` и `/country/:id`).
- `theme/color_scheme.dart` — светлая и тёмная темы (`lightTheme`, `darkTheme`).
- `widgets/AppScaffold.dart` — общий каркас экранов с переключением темы и языка.

### `feature/countrystats/data/`

- `api/world_bank_api.dart` — запросы к World Bank API (`/country`, `/country/{code}`, `/country/{code}/indicator/{ind}`), проверка ответов с полем `message`.
- `dto/` — `CountryDto`, `RegionDto`, `IndicatorRowDto`, `IndicatorRefDto`, `CountryRefDto` с кодогенерацией `@JsonSerializable()` и `checked: true` (настройка в `build.yaml`).
- `data_sources/` — интерфейс `ICountryDataSource` и реализация `NetworkCountryDataSource` с переводом `DioException`, `CheckedFromJsonException` и `FormatException` в `LoadException`.
- `mappers/country_mapper.dart` — преобразование DTO в доменную модель `Country`.
- `network_country_repository.dart` — `NetworkCountryRepositoryImpl`: постраничная загрузка списка с сервера, поиск, загрузка детальной карточки и индикаторов через `Future.wait`, подбор стран-соседей.

### `feature/countrystats/domain/`

- `i_network_country_repository.dart` — интерфейс `INetworkCountryRepository`.
- `country_page.dart` — модель страницы списка стран `CountryPage`.

### `feature/countrystats/presentation/`

- `bloc/` — `CountryListCubit`, `CountryDetailCubit`, `ThemeProvider`, `LocaleProvider`.
- `model/` — состояния `CountryListState` (со статусом ВВП `GdpStatus`: `loading`, `loaded`, `failed`) и `CountryDetailState` (`Loading`, `Loaded`, `NotFound`, `Error`), а также UI-модели.
- `view/` — экраны (`CountryListScreen`, `CountryDetailScreen`) и виджеты.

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
3. Запустить приложение:
   ```bash
   flutter run
   ```
4. Проверить код анализатором:
   ```bash
   flutter analyze
   ```
