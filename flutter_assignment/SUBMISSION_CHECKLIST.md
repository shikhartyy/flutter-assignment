# ✅ Submission Checklist

## Part 1 — API Based Task (Mandatory)

| Requirement | Done | Notes |
|---|:--:|---|
| Fetch product list from API | ✅ | Dio → `https://dummyjson.com/products` |
| Display products with image, title, and price | ✅ | `ProductCard` (cached images, discounted price) |
| Implement search (by title) | ✅ | Debounced field → `/products/search?q=` |
| Implement filter (category **and** price range) | ✅ | Category via `/products/category/{slug}`; price range client-side |
| Implement pagination (load more / infinite scroll) | ✅ | `skip/limit`, auto load near bottom, end-of-list indicator |
| Product detail screen (image, description, price, rating) | ✅ | `ProductDetailPage` with image gallery + rating + stock |

### Bonus (Optional)
| Requirement | Done | Notes |
|---|:--:|---|
| Wishlist (local storage) | ✅ | SharedPreferences, badge count, swipe-to-remove |
| Offline caching | ✅ | First page + categories cached; offline-first fallback in repository |

---

## Part 2 — DSA Questions

| Question | Done | File |
|---|:--:|---|
| Q1 — Two Sum optimized to O(n) | ✅ | `solutions/dart/two_sum.dart` |
| Q2 — Longest Substring Without Repeating Characters (`"abcabcbb"` → `3`) | ✅ | `solutions/dart/longest_substring.dart` |

---

## Part 3 — Practical Coding Questions

| Question | Done | File |
|---|:--:|---|
| 1 — Call an API and display data in a list (Flutter) | ✅ | `solutions/dart/flutter_api_call_example.dart` |
| 2 — Implement pagination in Flutter | ✅ | `solutions/dart/flutter_pagination_example.dart` |
| 3 — Dart debounce function (search optimization) | ✅ | `solutions/dart/debounce.dart` |
| 4 — Java reverse string without built-in methods | ✅ | `solutions/java/ReverseString.java` |
| 5 — Java find duplicate elements in an array | ✅ | `solutions/java/DuplicateElements.java` |

---

## Architecture & Tooling

| Item | Done | Notes |
|---|:--:|---|
| Riverpod | ✅ | `flutter_riverpod`, `StateNotifier`s + providers |
| Dio | ✅ | Configured client with interceptor/timeouts |
| GoRouter | ✅ | `/`, `/product/:id`, `/wishlist` |
| Clean Architecture | ✅ | `domain` / `data` / `presentation` per feature |
| Repository Pattern | ✅ | Abstract repo + impl coordinating remote/local |

---

## Quality Gates

| Check | Status |
|---|---|
| `flutter pub get` | ✅ Resolves successfully |
| `flutter analyze` | ✅ **No issues found!** |
| `flutter test` | ✅ All unit tests pass (6/6) |
| Java solutions compile & run | ✅ Verified with `javac` / `java` |
| Dart solutions run | ✅ Verified with `dart <file>` |

---

## Submission Requirements (from the brief)

| Item | Status |
|---|---|
| GitHub repository | ⬜ Push this project to GitHub |
| Clean code structure | ✅ Feature-first Clean Architecture |
| README with setup steps | ✅ `README.md` |
| APK (optional) | ⬜ `flutter build apk --release` if desired |

---

## How to verify quickly

```bash
flutter pub get
flutter analyze        # No issues found!
flutter test           # All tests pass

# DSA / coding answers
dart solutions/dart/two_sum.dart
dart solutions/dart/longest_substring.dart
dart solutions/dart/debounce.dart
cd solutions/java && javac ReverseString.java DuplicateElements.java \
  && java ReverseString && java DuplicateElements

# Run the app
flutter run
```
