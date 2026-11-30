# Vibe News

A modern, feature-first Flutter application for browsing and searching real-time news across multiple categories with full light and dark mode support.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![BLoC](https://img.shields.io/badge/State%20Management-BLoC%2FCubit-blue)
![Retrofit](https://img.shields.io/badge/Networking-Retrofit-red)

---

## Overview

Vibe News is a cross-platform mobile application built with Flutter that delivers real-time news articles from worldwide sources powered by the NewsAPI service.

The application is structured using the MVVM (Model-View-ViewModel) architectural pattern combined with a feature-first folder organization. Users can explore news categories (General, Business, Sports, Health, Science, Technology, Entertainment), filter headlines by specific publishing sources, preview article summaries in a modal bottom sheet, read complete articles within an integrated in-app web view, and perform live keyword searches with dynamic pagination and request debouncing.

Vibe News also includes network connectivity monitoring using `connectivity_plus` to switch between remote API calls and local offline source tab storage using Hive.

---

## Screenshots

| Feature / Screen | Light Mode | Dark Mode |
|---|---|---|
| Splash Screen | <img src="docs/screenshots/splash_light.png" width="300" /> | <img src="docs/screenshots/splash_dark.png" width="300" /> |
| Home Screen (Categories) | <img src="docs/screenshots/home_light.png" width="300" /> | <img src="docs/screenshots/home_dark.png" width="300" /> |
| Navigation Drawer | <img src="docs/screenshots/drawer_light.png" width="300" /> | <img src="docs/screenshots/drawer_dark.png" width="300" /> |
| Theme Selection Sheet | <img src="docs/screenshots/theme_bottom_sheet_light.png" width="300" /> | <img src="docs/screenshots/theme_bottom_sheet_dark.png" width="300" /> |
| Category News Feed | <img src="docs/screenshots/news_light.png" width="300" /> | <img src="docs/screenshots/news_dark.png" width="300" /> |
| Article Preview Sheet | <img src="docs/screenshots/article_bottom_sheet_light.png" width="300" /> | <img src="docs/screenshots/article_bottom_sheet_dark.png" width="300" /> |
| Search Results | <img src="docs/screenshots/search_results_light.png" width="300" /> | <img src="docs/screenshots/search_results_dark.png" width="300" /> |
| Article Web View | <img src="docs/screenshots/article_webview_light.png" width="300" /> | <img src="docs/screenshots/article_webview_dark.png" width="300" /> |

---

## Features

- Category-Based Browsing: Browse news curated under General, Business, Sports, Health, Science, Technology, and Entertainment categories.
- Tab-Based Source Selection: Dynamically load news publisher tabs (such as Medical News Today, National Geographic, ESPN) for any selected category.
- Article Preview Modal Sheet: View high-resolution article images, headlines, author attribution, published dates, and full text previews in a themed modal sheet.
- In-App Web View: Read full news articles directly inside the app using an embedded web view (`webview_flutter`) with loading progress indicators and network error recovery.
- Live Search with Pagination: Real-time top headline search with a 500ms debounce timer, request cancellation for rapid typing, empty state handling, and scroll-triggered infinite pagination.
- Dynamic Light and Dark Modes: Native theme switching between Light and Dark modes supported by custom typography and responsive styling.
- Offline Source Caching: Automatic internet connection detection using `connectivity_plus`. When offline, news source tabs are retrieved directly from local Hive storage.
- Multi-Language Infrastructure (Unfinished / Placeholder): `AppLanguageProvider` exists in code for global language state management, but UI selection in the navigation drawer is currently marked as an unfinished placeholder (`//todo: make bottom sheet like in evently`).
- News Article Offline Persistence (Unfinished / Placeholder): Offline storage is currently implemented for category news sources, while full offline article caching remains a planned feature.

---

## Architecture

The codebase follows the MVVM (Model-View-ViewModel) design pattern organized with a Feature-First folder structure:

1. View (UI Layer):
   - UI Widgets and Screens (`HomeScreen`, `SearchScreen`, `ArticleWebViewScreen`, `SplashScreen`, `CategoryFragment`, `HomeDrawer`, `NewsItem`, `NewsBottomSheet`).
   - Listens to ViewModel state streams using `BlocBuilder` and `Consumer`.
2. ViewModel (State Management Layer):
   - ViewModels implemented via Cubit/BLoC (`SourceViewModel`, `NewsViewModelCubit`, `SearchCubit`) to manage feature UI logic, asynchronous calls, debouncing, and pagination.
   - App-wide configuration ViewModels (`AppThemeProvider`, `AppLanguageProvider`) using `Provider`.
3. Model & Data Layer:
   - Data Repositories (`SourceRepositoryImpl`, `NewsRepositoryImpl`) managing data strategy between remote and local sources.
   - Data Sources: Remote (`SourceRemoteDataSourceImpl`, `NewsRemoteDataSourceImpl`) via `ApiManger` and `RetrofitServices`, and Local (`SourceLocalDataSourceImplementation`) via `Hive`.
   - Models: JSON parsing and serialization classes (`NewsResponse`, `SourceResponse`, `News`, `Source`).

### Project Folder Tree

```bash
lib/
├── api/
│   ├── dio/
│   │   ├── dio_interceptor.dart
│   │   └── dio_manager.dart
│   ├── retrofit/
│   │   ├── model/
│   │   │   ├── news/
│   │   │   └── sources/
│   │   └── retrofit_services.dart
│   ├── api_constants.dart
│   ├── api_endpoints.dart
│   └── api_manger.dart
├── core/
│   └── utils/
│       ├── extensions/
│       │   └── context_extensions.dart
│       ├── app_assets.dart
│       ├── app_colors.dart
│       ├── app_routes.dart
│       ├── app_styles.dart
│       ├── app_theme.dart
│       └── my_bloc_observer.dart
├── data/
│   └── repository/
│       ├── news/
│       │   ├── data_source/
│       │   └── repository/
│       └── sources/
│           ├── data_sources/
│           └── repository/
├── di/
│   ├── di.dart
│   ├── di_injectable.config.dart
│   └── di_injectable.dart
├── features/
│   ├── article_web_view/
│   │   └── article_web_view_screen.dart
│   ├── home/
│   │   ├── category_details/
│   │   ├── category_fragment/
│   │   ├── drawer/
│   │   ├── news/
│   │   ├── widget/
│   │   └── home_screen.dart
│   ├── search/
│   │   ├── cubit/
│   │   └── search_screen.dart
│   └── splash_screen/
│       └── splash_screen.dart
├── model/
│   ├── category.dart
│   ├── news_response.dart
│   └── source_response.dart
├── providers/
│   ├── app_language_provider.dart
│   └── app_theme_provider.dart
├── hive_registrar.g.dart
└── main.dart
```

---

## Tech Stack

| Package | Version | Purpose |
|---|---|---|
| `flutter_bloc` & `bloc` | `^9.1.1` / `^9.2.1` | MVVM state management (`SearchCubit`, `NewsViewModelCubit`, `SourceViewModel`) |
| `provider` | `^6.1.5+1` | Global application state management for Theme and Language settings |
| `get_it` & `injectable` | `^9.2.1` / `^3.0.0` | Service locator and automated dependency injection |
| `http` | `^1.6.0` | Primary REST API HTTP client supporting request cancellation |
| `dio` & `retrofit` | `^5.9.2` / `^4.9.2` | Structured REST client and code-generated API service definitions |
| `hive_ce` | `^2.20.0` | Lightweight local database for caching news sources offline |
| `connectivity_plus` | `^7.3.1` | Network status detection to toggle between online API calls and local cache |
| `webview_flutter` | `^4.10.0` | Embedded web view rendering complete external news web pages |
| `cached_network_image` | `^3.4.1` | Image fetching, disk caching, loading indicators, and error fallbacks |
| `flutter_screenutil` | `^5.9.3` | UI design scaling across varying mobile screen resolutions |
| `google_fonts` | `^8.0.2` | Dynamic font typography styling for Light and Dark themes |
| `path_provider` | `^2.1.6` | Accessing local device storage path for Hive database initialization |
| `build_runner` | `^2.15.1` | Development code generator for Injectable, Retrofit, Hive, and JSON models |

---

## State Management

Vibe News implements the MVVM pattern using BLoC/Cubit for ViewModels and Provider for app-wide settings:

### Cubit / BLoC ViewModels (`flutter_bloc`)
Used as ViewModels for feature-level UI logic and state emission:
- `SourceViewModel`: ViewModel for category news sources. Manages loading, success, and error states when fetching news publisher tabs.
- `NewsViewModelCubit`: ViewModel for source news feeds. Manages state transitions when loading articles for a selected news publisher source ID.
- `SearchCubit`: ViewModel for live search. Handles user query debouncing (500ms timer), session tracking, cancellation of in-flight HTTP requests, scroll-triggered pagination (`loadMore`), and UI states (`SearchLoadingState`, `SearchSuccessState`, `SearchEmptyState`, `SearchErrorState`).

Why MVVM with Cubit: Cubits act as ViewModels that decouple UI widgets from data processing and API details. Views subscribe to immutable state streams, keeping UI updates predictable and testable.

### Provider (`provider`)
Used for lightweight app-wide UI settings:
- `AppThemeProvider`: Exposes current `ThemeMode` (`light` vs `dark`), allowing controls in `HomeDrawer` to switch app themes dynamically across `MaterialApp`.
- `AppLanguageProvider`: Holds active language state (`en`) for global app availability.

Why Provider: Provider enables top-level UI settings to be shared across the widget tree without triggering unnecessary rebuilds of unrelated widgets.

### BLoC Observer
A custom `MyBlocObserver` is configured at app initialization (`main.dart`) to log state changes (`onChange`, `onError`, `onTransition`) globally during development.

---

## Getting Started

### Prerequisites
- Flutter SDK `^3.10.1` or higher
- Dart SDK installed
- Android Studio / VS Code with Flutter extension
- A valid API key from [NewsAPI.org](https://newsapi.org)

### 1. Clone the Repository
```bash
git clone https://github.com/fatmanagaa/Vibe-News.git
cd news_app
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Run Code Generation
Generate Injectable dependencies, Retrofit clients, and Hive adapters:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 4. Configure API Key
Open `lib/api/api_constants.dart` and replace the placeholder API key with your own NewsAPI key:
```dart
class ApiConstants {
  static const String baseUrl = 'newsapi.org';
  static const String apiKey = 'YOUR_NEWS_API_KEY_HERE';
}
```

### 5. Run the Application
```bash
flutter run
```

---

## Possible Improvements

- Multi-Language Localization: Complete the UI modal sheet in `HomeDrawer` and bind `AppLanguageProvider` to Flutter localization (`flutter_localizations`) for full English and Arabic support.
- Comprehensive Offline Article Caching: Extend Hive database storage from news source tabs to cache complete news article lists for full offline reading capabilities.
- Domain Layer Integration: Introduce Clean Architecture Domain Layer (Use Cases and Domain Entities) to separate business rules from repository implementation logic.
- API Key Security & Environment Configuration: Migrate hardcoded API keys out of source code into environment variables (`.env`) or build-time parameters (`--dart-define`).
- Unified API Layer: Consolidate networking calls across repositories into Retrofit/Dio, replacing `http.Client` implementations.
- Expanded Test Suite: Write unit tests for ViewModels, Repositories, and Data Sources alongside widget tests for complex UI flows.

---

## Author

- Fatma Gomaa
- Flutter Mobile Developer
- GitHub: https://github.com/fatmanagaa
- LinkedIn: https://www.linkedin.com/in/fatma-gomaa-52b776280/
- Email: fatmanaga43@gmail.com
