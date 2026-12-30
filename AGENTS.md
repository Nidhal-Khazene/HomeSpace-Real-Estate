# Project Rules & Guidelines

## Architecture & State Management
- The app architecture is **MVVM** and **Clean Architecture**.
- The app state management solution is **Cubit**.
- Do not use `copyWith` for creating states; separate the creation of states into dedicated state classes (e.g., a `sealed class` base state with distinct `final class` subclasses for each state).

## Code Quality & Engineering Standards
- Act as a **Flutter expert** and strictly follow **Clean Code** and **SOLID** principles.
- Always check and reuse existing shared widgets and code located in `lib/shared` (including `lib/shared/widgets`, `lib/shared/functions`, `lib/shared/models`, etc.) before creating new ones.
- When an existing shared widget or utility in `lib/shared` can serve additional places or use cases, make convenient, backward-compatible adjustments (e.g., adding optional parameters or generalizing behavior) so it can be reused instead of duplicating code.
- Place any newly created reusable code and shared widgets inside `lib/shared`.
- Each single widget must have its own separate file.
- Each main view in a feature screen (e.g., `views/home_view.dart`) must have a separate body widget file inside `views/widgets/` (e.g., `views/widgets/home_view_body.dart`).

## File Structure
```text
lib/
├── core/
│   ├── errors/          # Custom exceptions & failure classes
│   ├── routing/         # Route generation & navigation setup
│   ├── services/        # API, local storage, DI (service_locator), maps, etc.
│   └── utils/           # Assets, colors, and text styles
├── features/
│   └── <feature_name>/
│       ├── data/
│       │   ├── data_sources/   # Remote & local data sources
│       │   ├── models/         # Data models / DTOs
│       │   └── repos/          # Repository implementations
│       ├── domain/
│       │   ├── entities/       # Business entities
│       │   ├── repos/          # Abstract repository contracts
│       │   └── use_cases/      # Feature use cases
│       └── presentation/
│           ├── manager/        # Cubits and states
│           └── views/
│               ├── <feature>_view.dart
│               └── widgets/
│                   ├── <feature>_view_body.dart
│                   └── ...     # Other feature-specific widgets (one per file)
├── shared/
│   ├── constants.dart   # App-wide constants
│   ├── functions/       # Shared helper functions
│   ├── models/          # Shared models across features
│   ├── use_cases/       # Base use case abstractions
│   └── widgets/         # Shared reusable widgets
└── main.dart
```

## UI & Responsiveness
- Use `flutter_screenutil_plus: ^2.0.0` to guarantee responsive and adaptive UIs.
- All text styles and colors must come from `lib/core/utils/` (avoid hardcoding colors or text styles directly in widgets).

## Local Storage & Caching
- Use **Hive** for caching and storing structured local data (such as entities).
- Store all Hive box name constants in `lib/core/services/hive_boxes.dart`, and register adapters / open boxes in `lib/core/services/setup_hive.dart`.
- Use `SharedPreferencesSingleton` in `lib/core/services/shared_preferences_singleton.dart` for simple key-value preferences, and store all SharedPreferences key constants inside the `PrefsKeys` class in that file.
