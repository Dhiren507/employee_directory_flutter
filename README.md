# Employee Directory (Flutter)

A clean, modular Flutter employee directory application backed by the DummyJSON Users API (`GET https://dummyjson.com/users`).

Built using a **feature-first layered architecture** with `flutter_bloc` (`Bloc` + `Repository` + `DataProvider`), centralized design tokens, and route-scoped dependency injection.

---

## Features

- **Employee List Screen:** Displays avatar, full name, email, and department for every employee.
- **Resilient States:** Loading indicator, friendly error state with Retry button, and distinct empty states for both no API data and no filter matches.
- **Pull-to-Refresh:** Reloads data from the API while keeping the existing list visible if refresh fails.
- **Live Local Search:** Case-insensitive filtering by full name with zero extra API calls.
- **Dynamic Department Filter:** Filter chips generated automatically from the fetched response (`All` + unique sorted departments). Search and department filters work together.
- **Employee Detail Screen:** Large avatar, full name, email, phone, company name, department, and job title with a back button and tappable `mailto:` / `tel:` actions via `url_launcher`.

---

## How to Run

### Prerequisites
- Flutter SDK `^3.13.2` (or compatible stable Dart 3.x channel)
- Android Emulator, iOS Simulator, or connected device

### Steps
```bash
cd employee_directory
flutter pub get
flutter run
```

### Verification
```bash
flutter analyze
flutter test
```

---

## Architecture Overview

```text
lib/
├── main.dart                                  # Root MultiRepositoryProvider, theme, global keyboard dismiss
├── core/
│   ├── constants/                             # ApiEndpoints, AppColors, AppStrings, AppTextStyles
│   ├── network/                               # Singleton ApiClient + typed ApiException
│   ├── routes/                                # AppRoutes + RouteGenerator (route-scoped BlocProvider)
│   └── widgets/                               # CommonAvatar, CommonBackButton, CommonButton
└── features/
    └── employees/
        ├── data/
        │   ├── models/                        # Null-safe EmployeeModel & CompanyModel
        │   ├── data_providers/                # Raw HTTP call (EmployeeApiProvider)
        │   └── repositories/                  # Typed domain mapping (EmployeeRepository)
        ├── employee_list/
        │   ├── bloc/                          # EmployeeListBloc (events/states/logic)
        │   ├── screens/                       # EmployeeListScreen
        │   └── widgets/                       # EmployeeCard, EmployeeSearchBar, DepartmentFilterChips, DirectoryStateView
        └── employee_detail/
            ├── screens/                       # EmployeeDetailScreen
            └── widgets/                       # EmployeeInfoTile
```

---

## Assumptions Made

1. **Default API page size:** `GET https://dummyjson.com/users` returns the default batch of 30 users from DummyJSON. We call the exact endpoint requested without overriding query parameters.
2. **Company name field:** Although the simplified JSON sample in the prompt omits `company.name`, the live DummyJSON response includes it, so `CompanyModel` parses `name`, `department`, and `title` safely with empty-string fallbacks (rendered as `"Not provided"` on the detail screen when absent).
3. **No authentication required:** The endpoint is public and read-only, so no secure storage or token interceptor is needed.
4. **Local filtering scope:** Search and department filtering operate on the already-fetched `allEmployees` list in `EmployeeListBloc` so switching chips or typing is instant and triggers zero extra HTTP calls.
5. **Fallback avatar:** If an image URL is empty or fails to load, `CommonAvatar` renders the employee's initials cleanly instead of crashing or showing a broken image icon.

---

## One Thing I Would Improve With More Time

Add **local caching & offline support** (e.g., persisting the last successful response with `shared_preferences` or `sqflite`) along with **pagination** (`limit`/`skip` query params) so the directory loads instantaneously on cold start, stays browsable offline, and scales smoothly beyond DummyJSON's default 30-user batch.

*(Bonus follow-ups: search input debouncing for very large lists and `url_launcher` tap actions on email/phone rows.)*
