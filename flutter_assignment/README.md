# Flutter Interview Assignment — Products App

A production-style Flutter app that browses products from the
[dummyjson](https://dummyjson.com/products) API. Built with **Riverpod**,
**Dio**, **GoRouter**, **Clean Architecture** and the **Repository Pattern**,
plus the bonus **wishlist** (local storage) and **offline caching**.

This repo also contains the **DSA** and **practical coding** answers (Part 2 &
Part 3 of the assignment) under [`solutions/`](solutions).

---

## ✨ Features

| Requirement | Status | Where |
|---|---|---|
| Fetch product list from API | ✅ | `product_remote_data_source.dart` |
| Display image, title & price | ✅ | `product_card.dart` |
| Search by title (debounced) | ✅ | `product_search_bar.dart` + `debounce.dart` |
| Filter by category | ✅ | `category_filter_bar.dart` |
| Filter by price range | ✅ | `price_filter_sheet.dart` |
| Infinite scroll pagination | ✅ | `product_list_notifier.dart` |
| Product detail (image, description, price, rating) | ✅ | `product_detail_page.dart` |
| **Bonus:** Wishlist (local storage) | ✅ | `features/wishlist/` |
| **Bonus:** Offline caching | ✅ | `product_local_data_source.dart` + repository fallback |

---

## 🏗 Architecture

The app follows **Clean Architecture** with a clear dependency rule
(presentation → domain ← data). The domain layer is pure Dart with no Flutter
or networking imports.

```
lib/
├── main.dart                     # Entry point; initializes SharedPreferences + ProviderScope
├── app.dart                      # MaterialApp.router + theming
├── router/
│   └── app_router.dart           # GoRouter routes (/, /product/:id, /wishlist)
├── core/                         # Cross-cutting concerns
│   ├── constants/api_constants.dart
│   ├── di/providers.dart         # Composition root (all Riverpod wiring)
│   ├── error/                    # Exceptions + domain Failures
│   ├── network/                  # Dio client + connectivity (NetworkInfo)
│   ├── theme/app_theme.dart
│   ├── utils/                    # Result<T> type + Debouncer
│   └── widgets/app_error_view.dart
└── features/
    ├── products/
    │   ├── domain/               # Entities, repository interface, use cases
    │   │   ├── entities/         # Product, Category, ProductsPage
    │   │   ├── repositories/     # ProductRepository (abstract)
    │   │   └── usecases/         # GetProducts, GetCategories, GetProductById
    │   ├── data/                 # Implementation details
    │   │   ├── models/           # *Model (JSON ↔ entity mapping)
    │   │   ├── datasources/      # Remote (Dio) + Local (SharedPreferences cache)
    │   │   └── repositories/     # ProductRepositoryImpl
    │   └── presentation/
    │       ├── state/            # Riverpod notifiers/providers + state classes
    │       ├── pages/            # ProductListPage, ProductDetailPage
    │       └── widgets/          # ProductCard, SearchBar, filter widgets
    └── wishlist/                 # Same layering for the wishlist feature
```

### Patterns & decisions

- **Repository Pattern** — the domain depends on the `ProductRepository`
  abstraction; `ProductRepositoryImpl` coordinates the remote API and the local
  cache and converts exceptions into domain `Failure`s.
- **Result type** — instead of throwing across layer boundaries, the repository
  returns a sealed `Result<T>` (`Success` / `Error`), so error handling in the
  presentation layer is explicit and exhaustive.
- **Dependency Injection** — all wiring lives in `core/di/providers.dart`.
  `SharedPreferences` is initialized in `main()` and injected via a provider
  override so the rest of the graph stays synchronous and testable.
- **State management** — `StateNotifier`s expose immutable, `Equatable` state.
  The list notifier listens to the filter provider and refetches only when the
  search/category changes (price filtering is applied client-side).

---

## 🔌 API handling

- **Base client:** a single configured `Dio` instance (base URL, timeouts,
  logging interceptor) in `core/network/dio_client.dart`.
- **Endpoints used:**
  - `GET /products?limit=&skip=` — default paginated feed
  - `GET /products/search?q=&limit=&skip=` — search by title
  - `GET /products/category/{slug}?limit=&skip=` — category filter
  - `GET /products/categories` — category chips
  - `GET /products/{id}` — detail screen
- **Pagination:** zero-based `page` → `skip = page * pageSize` (page size `20`).
  `hasMore` is derived from the API's `total`, and the list controller triggers
  `loadMore()` when the user scrolls within 300px of the bottom.
- **Price filter:** dummyjson has no price-range parameter, so the range is
  applied **client-side** to the loaded items via `filteredProductsProvider`.

### Offline caching

`ProductRepositoryImpl` is **offline-first for the default feed**:

1. On a successful default first-page fetch, the page and the category list are
   written to `SharedPreferences`.
2. When the device is offline (checked via `connectivity_plus`), the repository
   serves the cached first page / categories instead of failing.
3. If a request errors while online, it still falls back to cache where one
   exists. Images are additionally cached on disk by `cached_network_image`.

---

## 🚀 Getting started

### Prerequisites
- Flutter SDK **3.38+** (Dart **3.10+**)
- An emulator/simulator or a connected device

### Setup
```bash
# 1. Install dependencies
flutter pub get

# 2. (optional) Run the analyzer — should report "No issues found!"
flutter analyze

# 3. (optional) Run the unit tests
flutter test

# 4. Launch the app
flutter run
```

### Build a release APK (optional)
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

---

## 🧪 Tests

Pure unit tests (no network/plugins) cover JSON parsing and filter logic:

```bash
flutter test
```

See `test/widget_test.dart` — `ProductModel`/`ProductsPageModel` parsing and
`ProductFilter` behaviour.

---

## 🧩 DSA & Practical Coding answers (Part 2 & 3)

All answers are runnable and live in [`solutions/`](solutions):

| # | Question | File | Run |
|---|---|---|---|
| P2-Q1 | Two Sum — O(n) | `solutions/dart/two_sum.dart` | `dart solutions/dart/two_sum.dart` |
| P2-Q2 | Longest Substring Without Repeating Characters | `solutions/dart/longest_substring.dart` | `dart solutions/dart/longest_substring.dart` |
| P3-Q1 | Flutter API call + list | `solutions/dart/flutter_api_call_example.dart` | (widget — drop into a `MaterialApp`) |
| P3-Q2 | Flutter pagination | `solutions/dart/flutter_pagination_example.dart` | (widget — drop into a `MaterialApp`) |
| P3-Q3 | Dart debounce function | `solutions/dart/debounce.dart` | `dart solutions/dart/debounce.dart` |
| P3-Q4 | Java reverse string (no built-ins) | `solutions/java/ReverseString.java` | `javac … && java ReverseString` |
| P3-Q5 | Java duplicate elements | `solutions/java/DuplicateElements.java` | `javac … && java DuplicateElements` |

Each file documents its approach and time/space complexity at the top.

---

## 📦 Tech stack

| Concern | Package |
|---|---|
| State management | `flutter_riverpod` |
| Networking | `dio` |
| Routing | `go_router` |
| Local storage | `shared_preferences` |
| Connectivity | `connectivity_plus` |
| Image loading/cache | `cached_network_image` |
| Value equality | `equatable` |

---

See [`SUBMISSION_CHECKLIST.md`](SUBMISSION_CHECKLIST.md) for the full
requirement-by-requirement checklist.
