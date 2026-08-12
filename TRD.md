# TRD (Technical Requirements Document)
## Landlord Portfolio Dashboard — Flutter App

---

## ၁. Tech Stack

| Layer | Technology |
|---|---|
| Framework | Flutter (Stable channel, Dart 3.x) |
| State Management | Riverpod (သို့) Provider (recommend: Riverpod — testability, DI ကောင်းမွန်) |
| Architecture Pattern | MVVM / Clean-ish layered architecture (Presentation → Domain → Data) |
| Local Mock Data | JSON asset file သို့မဟုတ် In-memory Dart list (Repository pattern ဖြင့် wrap) |
| Navigation | go_router (declarative routing, deep-link ready) |
| Responsive Layout | flutter_screenutil သို့မဟုတ် LayoutBuilder + MediaQuery |
| Testing | flutter_test (unit + widget test) |

---

## ၂. Project Structure (အကြံပြု folder layout)

```
lib/
├── main.dart
├── app.dart                     # MaterialApp / router setup
├── core/
│   ├── theme/                   # colors, text styles, spacing
│   ├── constants/
│   └── utils/                   # formatters (currency, date)
├── models/
│   ├── property.dart
│   ├── tenant.dart
│   └── enums.dart                # PropertyStatus, PaymentStatus
├── data/
│   ├── repositories/
│   │   └── property_repository.dart
│   └── mock/
│       └── mock_properties.dart  # mock dataset
├── providers/                    # Riverpod providers / state notifiers
│   ├── property_list_provider.dart
│   ├── filter_provider.dart
│   └── dashboard_metrics_provider.dart
├── features/
│   ├── dashboard/
│   │   ├── dashboard_screen.dart
│   │   └── widgets/
│   │       ├── metric_card.dart
│   │       └── filter_chips.dart
│   ├── portfolio_list/
│   │   ├── portfolio_list_screen.dart
│   │   └── widgets/
│   │       ├── property_card.dart
│   │       ├── property_grid_item.dart
│   │       └── search_bar.dart
│   └── property_detail/
│       ├── property_detail_screen.dart
│       └── widgets/
│           ├── occupied_detail_view.dart
│           ├── available_detail_view.dart
│           └── status_toggle_switch.dart
└── widgets/                      # shared/common widgets
    └── status_badge.dart
```

---

## ၃. Data Model (Dart Class Design)

### `PropertyStatus` (enum)
```dart
enum PropertyStatus { leased, available, maintenance }
```

### `PaymentStatus` (enum)
```dart
enum PaymentStatus { paid, overdue, none }
```

### `Property` model
```dart
class Property {
  final String id;
  final String name;
  final String address;
  final String imageUrl;
  final PropertyStatus status;
  final double monthlyRent;

  // Occupied ဖြစ်ရင်သာ ရှိမည့် fields
  final Tenant? tenant;
  final DateTime? leaseEndDate;
  final PaymentStatus? paymentStatus;

  // Available ဖြစ်ရင်သာ ရှိမည့် fields
  final int? applicantCount;
  final int? daysOnMarket;
}
```

### `Tenant` model
```dart
class Tenant {
  final String name;
  final String phone;
  final String email;
}
```

> Note: PRD အရ Property status ဟာ enum သုံးမျိုးရှိပေမယ့် (Leased/Available/Maintenance) UI badge အနေနဲ့ "Occupied vs Available" ဆိုပြီး group ခွဲပြထားတယ်။ **Maintenance** status ကို occupied/available logic ကနေ သီးခြား handle လုပ်ရမယ် (tenant data ကို optional ထားပြီး conditional render)။

---

## ၄. State Management Design

- **`propertyListProvider`** — Mock repository ကနေ Property list ကို ဆွဲယူပြီး expose လုပ်တဲ့ `AsyncNotifierProvider` (loading/error/data states handle)
- **`filterProvider`** — လက်ရှိ ရွေးထားတဲ့ filter chip (All/Occupied/Available/Maintenance) ကို hold
- **`searchQueryProvider`** — Search bar text state
- **`filteredPropertyListProvider`** — `propertyListProvider` + `filterProvider` + `searchQueryProvider` ကို combine ပြီး derived/computed list ထုတ်တဲ့ provider
- **`dashboardMetricsProvider`** — `propertyListProvider` data အပေါ်မူတည်ပြီး Total Properties, Occupancy Rate, Monthly Income, Vacant Units ကို real-time calculate
- **Status Toggle Logic** — Detail page က status ပြောင်းလိုက်ရင် `propertyListProvider` ရဲ့ underlying state ကို update လုပ်ရမယ် (repository mutate) → dependent providers (`dashboardMetricsProvider`, `filteredPropertyListProvider`) auto-rebuild ဖြစ်ရမယ် (Riverpod reactive graph ကြောင့် အလိုအလျောက် ဖြစ်မည်)

---

## ၅. Key Technical Flows

### Pull-to-Refresh Simulation
```
RefreshIndicator
  → onRefresh: propertyListProvider.notifier.refresh()
  → Future.delayed(seconds: 1~2)  // simulate network latency
  → re-shuffle/reload mock data (သို့) same data ပြန် emit
```

### Status Update Flow (Toggle Switch / "Mark as Leased")
```
User taps Switch on Detail Page
  → call propertyRepository.updateStatus(id, newStatus)
  → Repository (in-memory) update Property object
  → propertyListProvider state notify listeners
  → Dashboard metrics, List badges, Detail page — ချက်ချင်း re-render
```

### Search & Filter Flow
```
TextField onChanged → searchQueryProvider.state = value
FilterChip onSelected → filterProvider.state = selectedFilter
filteredPropertyListProvider (Provider.autoDispose)
  → watch propertyListProvider
  → apply filter (status match)
  → apply search (name/address/tenant.name contains, case-insensitive)
  → return filtered list
```

---

## ၆. Non-Functional Requirements

| Category | Requirement |
|---|---|
| Performance | List rendering — `ListView.builder`/`GridView.builder` (lazy build) သုံးရမယ်၊ Property 100+ ရှိလည်း smooth scroll ဖြစ်ရမယ် |
| Responsiveness | Phone (narrow) → List view, Tablet/Wide (>600dp) → Grid view auto-switch |
| Null Safety | Dart null-safety ပြည့်စုံအောင် model class တွေတိုင်းမှာ nullable fields သေချာသတ်မှတ် |
| Code Quality | `flutter_lints` rule set သုံးမယ်၊ analyzer warning 0 |
| State Consistency | Single source of truth — Property state ကို providers/repository တစ်နေရာတည်းမှာသာ hold |
| Testing | Model serialization, Metrics calculation logic, Filter logic အတွက် Unit test အနည်းဆုံးရေးရမယ် |

---

## ၇. Dependencies (pubspec.yaml — အကြံပြု)

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^2.5.0
  go_router: ^14.0.0
  intl: ^0.19.0            # currency/date formatting

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0
```

---

## ၈. Platform / Environment

- **Flutter SDK:** Stable channel (latest)
- **Target Platforms:** Android & iOS (mobile-first; tablet responsive as bonus)
- **Min SDK:** Android minSdkVersion 21+, iOS 12+
