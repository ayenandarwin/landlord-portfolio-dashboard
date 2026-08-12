# Landlord Portfolio Dashboard

A Flutter app for property owners to manage their real estate portfolio — track occupancy status, view lease/tenant details, and toggle property availability in real time.

## Features

- **Dashboard** — Total Properties, Occupancy Rate, Monthly Income Collected, and Vacant Units at a glance
- **Property list** — search by name/address/tenant, filter by status (All / Occupied·Leased / Available / Maintenance), pull-to-refresh
- **Property detail** — tenant info + lease/payment status for occupied units, applicant count + days-on-market for available units, and a status toggle (Leased / Available / Maintenance) that updates the dashboard instantly
- **Auth** — mock local login/logout (no backend; any valid email + 4+ character password signs in)
- **Settings** — light/dark/system theme, notification preference toggles, reset portfolio data, logout
- **Native launcher icon + splash screen**

## Tech Stack

- **Flutter** (Material 3) with **Riverpod** for state management
- **go_router** — declarative routing, `StatefulShellRoute` for the bottom-nav tabs, auth-gated redirects
- **Repository pattern** over an in-memory mock dataset (swappable for a real API later)
- `flutter_native_splash`, `flutter_launcher_icons`, `intl`

## Project Structure

```
lib/
├── main.dart              # Entry point, native splash handoff
├── app.dart                # Router (auth redirect + shell routes) and theme wiring
├── core/theme/              # Color tokens, light/dark ThemeData
├── models/                  # Property, Tenant, AppUser, enums
├── data/                    # Mock dataset + PropertyRepository
├── providers/                # Riverpod providers (auth, property list, filters, metrics, settings)
├── features/
│   ├── auth/                  # Login screen
│   ├── dashboard/              # Metric cards
│   ├── portfolio_list/          # Search, filter chips, property list
│   ├── property_detail/          # Occupied/Available views, status toggle
│   └── settings/                # Theme, notifications, reset data, logout
└── widgets/                  # Shared widgets (StatusBadge, EmptyState, MainShell)

test/
├── unit/                    # Provider/repository logic — no widget tree
├── widget/                   # Individual widget & screen behavior
└── widget_test.dart           # App-level smoke tests

integration_test/            # Full login → browse → detail → logout flow, real device/simulator
```

## Getting Started

```bash
flutter pub get
flutter run
```

## Testing

```bash
flutter test                                    # unit + widget tests
flutter test integration_test/app_test.dart -d <device>   # end-to-end (needs a running device/simulator)
```

## Regenerating icon / splash screen

After changing `assets/icon/*.png` or the config in `pubspec.yaml`:

```bash
dart run flutter_launcher_icons
dart run flutter_native_splash:create
```

## Docs

- [PRD.md](PRD.md) — product requirements
- [TRD.md](TRD.md) — technical requirements / architecture
- [DRD.md](DRD.md) — design requirements (colors, typography, screen specs)
