# HomeSpace - Real Estate App

[![Ask DeepWiki](https://devin.ai/assets/askdeepwiki.png)](https://deepwiki.com/Nidhal-Khazene/HomeSpace-Real-Estate)

HomeSpace is a feature-rich real estate mobile application built with Flutter. It provides a modern, responsive UI for users to discover, search, filter, explore on an interactive map, save, and inquire about properties. Built from a Figma UI kit, the app follows **MVVM** and **Feature-First Clean Architecture** with **Cubit** state management (`flutter_bloc`), the repository pattern, **Hive** local caching, **RentCast API** live listings, and **Google Maps** integration.

## ✨ Features

- **Onboarding:** A multi-step onboarding flow to personalize user preferences from the start (Buy/Rent, location, price range, building preference, and notification opt-in).
- **Authentication:** Complete login, sign-up, social sign-in options (Google, Apple, Facebook), password reset, and notification permission flows.
- **Home Feed:** A dynamic home screen displaying nearby sale listings, property category filters, swipeable photo carousels, and skeleton loading states.
- **Search, Advanced Filters & Recent Searches:**
  - Smart query parsing for street addresses, cities, US states, and ZIP/postal codes with paginated RentCast API results and total listing counts.
  - Dedicated **Filters** view supporting property type, property status, min/max price, min/max square footage, bedrooms, bathrooms, and one-tap filter clearing.
  - **Recent Searches** persisted locally with Hive, supporting instant re-search and individual item removal, alongside dedicated loading, empty/no-results, and error states.
- **Interactive Map View:**
  - Seamlessly toggle between **List View** and **Google Maps View** directly from search results.
  - Custom **price pill markers** rendered on the map and synchronized with a swipeable bottom property listing carousel.
- **Property Details & Gallery:** Detailed property views featuring image carousels, full-screen photo gallery, pricing, specifications, agent info, and direct enquiry forms.
- **Favorites:** Save and organize properties into custom wishlists, persisted locally with Hive.
- **In-App Chat:** Messaging inbox and conversation threads with embedded listing enquiry cards to connect with agents.
- **Mortgage Calculator:** Estimate monthly mortgage payments with an interactive donut chart breakdown (Principal & Interest, Property Tax, Homeowner's Insurance, and PMI).
- **Settings & Notifications:** Profile management, notifications feed, help center, and customer support access.

## 📱 Screenshots

### Splash & Onboarding

| Splash | Welcome | Onboarding 1/5 | Onboarding 2/5 |
| :---: | :---: | :---: | :---: |
| <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.37.56.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.38.02.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.38.07.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.38.11.png" width="220"/> |

| Onboarding 3/5 | Onboarding 4/5 | Onboarding 5/5 |
| :---: | :---: | :---: |
| <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.38.15.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.38.17.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.38.20.png" width="220"/> |

### Authentication

| Login / Signup | Password | Reset Password | Finish Signup |
| :---: | :---: | :---: | :---: |
| <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.39.12.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.39.18.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.39.24.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.41.56.png" width="220"/> |

| Finish Signup (Filled) | Notifications Prompt |
| :---: | :---: |
| <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.42.24.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.42.29.png" width="220"/> |

### Search, Filters & Interactive Map

| Recent Searches | Search Results (List) | Search Results (Map) | Search Filters |
| :---: | :---: | :---: | :---: |
| <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.43.48.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.43.11.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.43.28.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.43.36.png" width="220"/> |

### Home, Property Details & Notifications

| Home Feed | Property Details | Photo Gallery | Send Enquiry |
| :---: | :---: | :---: | :---: |
| <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.42.39.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.43.55.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.44.00.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.44.04.png" width="220"/> |

| Notifications |
| :---: |
| <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.42.55.png" width="220"/> |

### Favorites & In-App Chat

| Your Lists | Saved Properties | Chats | Chat Conversation |
| :---: | :---: | :---: | :---: |
| <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.42.43.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.44.10.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.42.45.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.44.16.png" width="220"/> |

### Settings & Mortgage Calculator

| Settings | Edit Profile | Mortgage Calculator | Payment Breakdown |
| :---: | :---: | :---: | :---: |
| <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.42.48.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.44.33.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.44.37.png" width="220"/> | <img src="assets/preview/Simulator%20Screenshot%20-%20iPhone%2017%20Pro%20Max%20-%202026-12-27%20at%2014.45.11.png" width="220"/> |

## 🎨 Figma Design

This application is based on the "Real estate - UI Kit" from Figma Community.

[Figma Link](https://www.figma.com/design/P2YRSm4AaaqYNxnQzQoJWe/Real-estate---UI-Kit--Community-?node-id=337-2417&t=brkWggxk4HYh7iXc-0)

## 🔑 APIs & Services

### RentCast API

HomeSpace uses the **[RentCast API](https://rentcast.io)** to fetch real-time property listings and power search & filtering.

| Data | Description |
| :--- | :--- |
| **Sale Listings** | Active for-sale properties with price, address, coordinates, beds, baths, and square footage |
| **Property Details** | Property type, status, year built, lot size, and estimated values |
| **Search & Filters** | Filtered queries by address, city, state, ZIP code, property type, status, price range, square footage, beds, and baths |
| **Agent Info** | Listing agent name and contact details |

| Method | Endpoint | Purpose |
| :--- | :--- | :--- |
| `GET` | `/v1/listings/sale` | Fetch paginated sale listings and filtered search results with total counts |

### Google Maps & Location Services

HomeSpace integrates **Google Maps** (`google_maps_flutter`), **Google Places API**, and **Google Routes API** for interactive map exploration, location search, and route calculation.

### Environment Configuration

API keys are loaded at runtime from a local `.env` file using `flutter_dotenv` — **never hard-coded or committed to version control**.

```env
# .env  (create this file locally — it is listed in .gitignore)
RENTCAST_API_KEY=your_rentcast_api_key_here
PLACES_API_KEY=your_google_places_api_key_here
ROUTE_API_KEY=your_google_routes_api_key_here
```

### Getting API Keys

1. **RentCast:** Sign up at [rentcast.io](https://rentcast.io), open **Dashboard → API Keys**, and copy your key into `.env`.
2. **Google Maps / Places / Routes:** Enable the Maps SDK for Android/iOS, Places API (New), and Routes API in [Google Cloud Console](https://console.cloud.google.com/), add your keys to `.env`, and configure your native Android/iOS Maps SDK key.

> **Note:** RentCast's free tier includes a limited number of monthly requests. Check [RentCast's pricing page](https://rentcast.io/pricing) for up-to-date quota information.

## 🛠️ Tech Stack

| Category | Package / Tool |
| :--- | :--- |
| **Framework** | Flutter (Dart SDK `^3.8.1`) |
| **State Management** | `flutter_bloc` · `bloc` · `equatable` (Cubit + sealed state classes) |
| **Architecture** | MVVM · Clean Architecture · Feature-First · Repository Pattern |
| **Networking** | `dio` |
| **Maps & Location** | `google_maps_flutter` · `flutter_polyline_points` · `location` |
| **Dependency Injection** | `get_it` |
| **Local Storage** | `hive` · `hive_flutter` · `shared_preferences` |
| **Responsiveness** | `flutter_screenutil_plus` · `gap` |
| **Environment Config** | `flutter_dotenv` |
| **Routing** | Custom `onGenerateRoute` |
| **UI / Icons** | `flutter_svg` · `font_awesome_flutter` · `iconsax_flutter` · `iconly` |
| **Charts** | `fl_chart` |
| **Skeleton Loading** | `skeletonizer` |
| **Utilities** | `dartz` · `table_calendar` · `uuid` |
| **Code Generation** | `hive_generator` · `build_runner` |
| **Custom Font** | GT Walsheim |

## 🚀 Getting Started

To get a local copy up and running, follow these steps.

### Prerequisites

- Flutter SDK: [Installation Guide](https://flutter.dev/docs/get-started/install)
- A code editor like VS Code or Android Studio
- A RentCast API key and Google Cloud API keys (Maps SDK, Places, Routes)

### Installation

1. Clone the repository:
   ```sh
   git clone https://github.com/Nidhal-Khazene/HomeSpace-Real-Estate.git
   ```
2. Navigate to the project directory:
   ```sh
   cd HomeSpace-Real-Estate
   ```
3. Create a `.env` file at the project root and add your API keys:
   ```env
   RENTCAST_API_KEY=your_rentcast_api_key_here
   PLACES_API_KEY=your_google_places_api_key_here
   ROUTE_API_KEY=your_google_routes_api_key_here
   ```
4. Install dependencies:
   ```sh
   flutter pub get
   ```
5. Run code generation (required for Hive adapters):
   ```sh
   dart run build_runner build --delete-conflicting-outputs
   ```
6. Run the app:
   ```sh
   flutter run
   ```

## 📁 Project Structure

The project follows **MVVM** and **Feature-First Clean Architecture** to keep the codebase modular, scalable, and easy to maintain. Each feature is self-contained with its own `data`, `domain`, and `presentation` layers.

```text
lib/
├── core/                 # App-wide infrastructure
│   ├── errors/           # Failure & exception definitions
│   ├── routing/          # onGenerateRoute navigation
│   ├── services/         # API, Maps, Places, Location, Routes, DI (get_it), Hive, BLoC observer
│   └── utils/            # Assets, colors, and text styles
├── shared/               # Shared domain & UI across features
│   ├── constants.dart    # App-wide constants
│   ├── functions/        # Shared utility functions
│   ├── models/           # Common data models
│   ├── use_cases/        # Shared use case base classes
│   └── widgets/          # Reusable UI components
├── features/             # Feature-specific modules
│   ├── auth/             # Login, sign-up, forgot password
│   ├── chats/            # In-app messaging & listing enquiries
│   ├── favourites/       # Saved listings & wishlists (Hive-persisted)
│   ├── home/             # Feed, listings, property details, notifications
│   ├── on_boarding/      # Multi-step onboarding flow
│   ├── search/           # Search, recent searches (Hive), filters, interactive map view
│   ├── settings/         # Profile, mortgage calculator, support
│   └── splash/           # Launch screen
└── main.dart             # Application entry point
```

Each feature folder follows Clean Architecture layers:

```text
feature/
├── data/
│   ├── data_sources/     # Remote (Dio) & local (Hive) data sources
│   ├── models/           # JSON-serialisable data models
│   └── repos/            # Repository implementations
├── domain/
│   ├── entities/         # Pure domain entities
│   ├── repos/            # Repository abstract interfaces
│   └── use_cases/        # Business logic use cases
└── presentation/
    ├── manager/          # Cubits & sealed state classes
    └── views/            # Screens & dedicated widget files
```

- **`core`**: App-wide infrastructure — routing, dependency injection, API/map/location services, Hive initialization, and theme utilities.
- **`shared`**: Cross-feature building blocks — reusable widgets, common models, helper functions, and base use cases.
- **`features`**: Self-contained feature modules with dedicated `data`, `domain`, and `presentation` layers.

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.
