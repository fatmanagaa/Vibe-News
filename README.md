# Vibe News

A Flutter news app for browsing and searching real-time headlines across multiple categories, with full Light & Dark mode support.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart&logoColor=white)
![BLoC](https://img.shields.io/badge/State%20Management-BLoC%2FCubit-blue)
![Retrofit](https://img.shields.io/badge/Networking-Retrofit-red)

---

## Screenshots

### Core Screens

<table>
  <tr>
    <th>Screen</th>
    <th>Light</th>
    <th>Dark</th>
  </tr>
  <tr>
    <td>Splash</td>
    <td><img src="screenshots/splash_light.png" width="200" /></td>
    <td><img src="screenshots/splash_dark.png" width="200" /></td>
  </tr>
  <tr>
    <td>Home (Categories)</td>
    <td><img src="screenshots/home_light.png" width="200" /></td>
    <td><img src="screenshots/home_dark.png" width="200" /></td>
  </tr>
  <tr>
    <td>Navigation Drawer</td>
    <td><img src="screenshots/drawer_light.png" width="200" /></td>
    <td><img src="screenshots/drawer_dark.png" width="200" /></td>
  </tr>
  <tr>
    <td>Theme Sheet</td>
    <td><img src="screenshots/theme_bottom_sheet_light.png" width="200" /></td>
    <td><img src="screenshots/theme_bottom_sheet_dark.png" width="200" /></td>
  </tr>
  <tr>
    <td>News Feed</td>
    <td><img src="screenshots/news_light.png" width="200" /></td>
    <td><img src="screenshots/news_dark.png" width="200" /></td>
  </tr>
  <tr>
    <td>Article Preview</td>
    <td><img src="screenshots/article_bottom_sheet_light.png" width="200" /></td>
    <td><img src="screenshots/article_bottom_sheet_dark.png" width="200" /></td>
  </tr>
  <tr>
    <td>Search Results</td>
    <td><img src="screenshots/search_results_light.png" width="200" /></td>
    <td><img src="screenshots/search_results_dark.png" width="200" /></td>
  </tr>
  <tr>
    <td>Article Web View</td>
    <td><img src="screenshots/article_webview_light.png" width="200" /></td>
    <td><img src="screenshots/article_webview_dark.png" width="200" /></td>
  </tr>
</table>

### More Screens

<table>
  <tr>
    <th>Screen</th>
    <th colspan="2">Screenshots</th>
  </tr>
  <tr>
    <td>Search (Empty State)</td>
    <td><img src="screenshots/search_empty_light.png" width="200" /></td>
    <td></td>
  </tr>
  <tr>
    <td>Web View – ESPN</td>
    <td><img src="screenshots/article_webview_espn_light.png" width="200" /></td>
    <td></td>
  </tr>
  <tr>
    <td>Web View – Nat Geo</td>
    <td><img src="screenshots/article_webview_dark.png" width="200" /></td>
    <td><img src="screenshots/article_webview_natgeo_search.png" width="200" /></td>
  </tr>
  <tr>
    <td>Web View – MNT Nav</td>
    <td><img src="screenshots/article_webview_mnt_nav.png" width="200" /></td>
    <td><img src="screenshots/article_webview_mnt_categories.png" width="200" /></td>
  </tr>
  <tr>
    <td>Web View – MNT Content</td>
    <td><img src="screenshots/article_webview_mnt_products.png" width="200" /></td>
    <td><img src="screenshots/article_webview_mnt_popup.png" width="200" /></td>
  </tr>
</table>

---

## Features

- **Category Browsing** — General, Business, Sports, Health, Science, Technology, Entertainment
- **Tab-Based Sources** — Dynamically loads publisher tabs (ESPN, Nat Geo, Medical News Today, etc.)
- **Article Preview Sheet** — Full image, headline, author, date, and summary in a themed modal
- **In-App Web View** — Reads full articles inside the app with a progress indicator
- **Live Search** — 500 ms debounce, request cancellation, empty-state handling, infinite scroll
- **Light / Dark Mode** — System-aware theme switching with custom typography
- **Offline Caching** — `connectivity_plus` detects network state; source tabs fall back to Hive

---

## Architecture

**MVVM + Feature-First** folder structure:

| Layer | Responsibility |
|---|---|
| **View** | Screens & Widgets — listen to state via `BlocBuilder` / `Consumer` |
| **ViewModel** | Cubits (`SourceViewModel`, `NewsViewModelCubit`, `SearchCubit`) + Providers (`AppThemeProvider`) |
| **Data** | Repositories → Remote (Retrofit / http) + Local (Hive) |

<details>
<summary>Folder structure</summary>

```
lib/
├── api/           # Dio, Retrofit, constants, endpoints
├── core/utils/    # Theme, colors, routes, styles, extensions
├── data/          # Repositories + data sources (remote & local)
├── di/            # get_it / injectable setup
├── features/      # home · search · article_web_view · splash_screen
├── model/         # JSON models (News, Source, responses)
├── providers/     # AppThemeProvider · AppLanguageProvider
└── main.dart
```

</details>

---

## Tech Stack

| Package | Version | Purpose |
|---|---|---|
| `flutter_bloc` / `bloc` | `^9.1.1` / `^9.2.1` | Feature ViewModels (Cubit) |
| `provider` | `^6.1.5+1` | App-wide theme & language state |
| `get_it` / `injectable` | `^9.2.1` / `^3.0.0` | Dependency injection |
| `http` | `^1.6.0` | HTTP client with request cancellation |
| `dio` / `retrofit` | `^5.9.2` / `^4.9.2` | Structured REST client |
| `hive_ce` | `^2.20.0` | Local source caching |
| `connectivity_plus` | `^7.3.1` | Network state detection |
| `webview_flutter` | `^4.10.0` | In-app article web view |
| `cached_network_image` | `^3.4.1` | Image caching & fallbacks |
| `flutter_screenutil` | `^5.9.3` | Responsive UI scaling |
| `google_fonts` | `^8.0.2` | Custom typography |

---

## Getting Started

**Prerequisites:** Flutter `^3.10.1`, Dart SDK, Android Studio / VS Code, [NewsAPI key](https://newsapi.org)

```bash
# 1. Clone
git clone https://github.com/fatmanagaa/Vibe-News.git
cd Vibe-News

# 2. Install dependencies
flutter pub get

# 3. Code generation (Injectable · Retrofit · Hive)
flutter pub run build_runner build --delete-conflicting-outputs

# 4. Add your API key → lib/api/api_constants.dart
#    static const String apiKey = 'YOUR_NEWS_API_KEY_HERE';

# 5. Run
flutter run
```

---

## Roadmap

- [ ] Full localization (EN / AR) via `flutter_localizations`
- [ ] Offline article caching (extend Hive beyond sources)
- [ ] Clean Architecture Domain layer (Use Cases + Entities)
- [ ] Secure API key via `--dart-define` / `.env`
- [ ] Unified networking layer (Retrofit everywhere)
- [ ] Unit & widget test coverage

---

## Author

**Fatma Gomaa** — Flutter Mobile Developer

[![GitHub](https://img.shields.io/badge/GitHub-fatmanagaa-181717?logo=github)](https://github.com/fatmanagaa)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Fatma%20Gomaa-0A66C2?logo=linkedin)](https://www.linkedin.com/in/fatma-gomaa-52b776280/)
[![Email](https://img.shields.io/badge/Email-fatmanaga43@gmail.com-EA4335?logo=gmail)](mailto:fatmanaga43@gmail.com)
