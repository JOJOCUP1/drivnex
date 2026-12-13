# Drivnex — Flutter Mobile App

> Multi-platform courier & taxi aggregator driver app
> Built with Flutter · Supabase · Riverpod · Google Maps

---

## Features

- **Live order map** — real-time pending orders from all linked platforms on an interactive Google Maps view
- **Multi-partner support** — Glovo, Bolt Courier, Bolt Taxi, Wolt, Uber, Instabox via OAuth
- **Order management** — accept, pick up, deliver, cancel with status tracking
- **Live location tracking** — continuous GPS updates to Supabase via PostGIS
- **Earnings dashboard** — per-trip breakdown, weekly totals, payout status
- **Stripe Connect** — driver payout onboarding
- **Firebase push notifications** — order alerts with sound
- **Dark theme** — fully dark Material 3 UI

---

## Project Structure

```
lib/
├── core/
│   ├── constants/       # Colors, strings, Supabase keys
│   └── router/          # GoRouter with auth redirect + bottom nav
├── data/
│   ├── models/          # Freezed models: Order, Driver, Earning, PartnerAccount
│   ├── repositories/    # Supabase data access: orders, drivers, auth
│   └── services/        # Location, notifications, maps, Supabase client
├── providers/           # Riverpod providers for all app state
└── ui/
    ├── screens/
    │   ├── auth/        # Login, Onboarding (2-step)
    │   ├── home/        # Map + live order feed
    │   ├── orders/      # Order list + detail
    │   ├── earnings/    # Earnings dashboard
    │   └── profile/     # Profile + linked services
    └── theme/           # Material 3 dark theme
```

---

## Setup

### 1. Prerequisites

- Flutter 3.24+
- Dart 3.0+
- A Supabase project (run migrations from `../../supabase/migrations/`)
- Firebase project with Android/iOS apps configured
- Google Maps API key with Maps SDK enabled

### 2. Environment Variables

Copy `.env` and fill in your values:

```bash
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=eyJ...
GOOGLE_MAPS_API_KEY=AIza...
STRIPE_PUBLISHABLE_KEY=pk_live_...
```

### 3. Firebase

Place your `google-services.json` in `android/app/` and `GoogleService-Info.plist` in `ios/Runner/`.

### 4. Install & Run

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run
```

---

## Code Generation

This project uses `build_runner` for:
- **Freezed** — immutable models with `copyWith`, `fromJson`, `toJson`
- **Riverpod Generator** — type-safe providers
- **JSON Serializable** — JSON parsing

Run after any model/provider changes:

```bash
dart run build_runner build --delete-conflicting-outputs
```

Or watch mode during development:

```bash
dart run build_runner watch --delete-conflicting-outputs
```

---

## Key Dependencies

| Package | Purpose |
|---|---|
| `supabase_flutter` | DB, Auth, Realtime, Storage |
| `flutter_riverpod` + `riverpod_annotation` | State management |
| `go_router` | Navigation + deep links |
| `google_maps_flutter` | Interactive map |
| `geolocator` | GPS location tracking |
| `firebase_messaging` | Push notifications |
| `flutter_local_notifications` | Foreground notification display |
| `freezed` | Immutable model generation |
| `stripe_flutter` | Stripe payout UI |
| `dio` | HTTP client for Maps API |

---

## Architecture

- **State**: Riverpod with code generation. All async state wrapped in `AsyncValue`.
- **Navigation**: GoRouter with auth redirect guard and ShellRoute for bottom navigation.
- **Realtime**: Supabase `.stream()` for live order feeds; Realtime channel for order events.
- **Location**: `geolocator` stream → Supabase RPC `update_driver_location` every 10m.
- **Notifications**: Firebase Cloud Messaging with local notification fallback for foreground.

---

## CI/CD

GitHub Actions runs on every push to `main` / `develop`:
1. `flutter analyze` — static analysis
2. `flutter test --coverage` — unit & widget tests
3. Build APK + App Bundle (Android)
4. Build iOS (no codesign)

See `.github/workflows/flutter.yml`.

---

*Drivnex Mobile App — v1.0.0 · March 2026*
