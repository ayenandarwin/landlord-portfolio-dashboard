# DRD (Design Requirements Document)
## Landlord Portfolio Dashboard — Flutter App

---

## ၁. Design Principle

- **Clarity First** — Landlord တစ်ယောက်ဟာ Property status ကို ၂-၃ စက္ကန့်အတွင်း သိနိုင်ရမယ် (Scan-friendly layout, Color-coded badges)
- **Consistency** — Status colors (Occupied/Available/Maintenance) ကို App တစ်ခုလုံးမှာ တသမတ်တည်း သုံးရမယ်
- **Data Density vs Clean UI Balance** — Metric card တွေမှာ information ပြည့်စုံပေမယ့် ရှုပ်ထွေးမနေအောင် Card/Grid spacing ကောင်းစွာ ချထားရမယ်

---

## ၂. Color System (Status-based)

| Status | Color Token | Hex (Reference) | သုံးရမည့်နေရာ |
|---|---|---|---|
| Leased / Occupied | Success Green | `#2E7D32` (bg tint `#E8F5E9`) | Badge, Card border, Icon |
| Available | Info Blue | `#1565C0` (bg tint `#E3F2FD`) | Badge, Card border, Icon |
| Under Maintenance | Warning Amber | `#EF6C00` (bg tint `#FFF3E0`) | Badge, Card border, Icon |
| Payment: Paid | Success Green | `#2E7D32` | Chip |
| Payment: Overdue | Error Red | `#C62828` (bg tint `#FFEBEE`) | Chip |
| Primary Brand | Deep Teal/Navy | `#0F4C5C` (custom) | AppBar, Primary button, Active chip |
| Neutral Background | Light Gray | `#F5F6F8` | Screen background |
| Surface (Card) | White | `#FFFFFF` | Card background |
| Text Primary | `#1A1D1F` | | Heading |
| Text Secondary | `#6B7280` | | Sub-text/labels |

> Dark mode ကိုလည်း token-based ဖြစ်အောင် ပြင်ဆင်ထားရန် (Surface → `#1E1E1E`, Background → `#121212`)

---

## ၃. Typography

| Style | Font Weight | Size | သုံးရမည့်နေရာ |
|---|---|---|---|
| Display/Metric Number | Bold (700) | 28-32sp | Dashboard metric card values |
| Heading 1 | SemiBold (600) | 20sp | Screen titles |
| Heading 2 | SemiBold (600) | 16sp | Card titles, Property name |
| Body | Regular (400) | 14sp | Description, address |
| Caption/Label | Medium (500) | 12sp | Badge text, metric labels |

Font: `Inter` သို့မဟုတ် Flutter default (`Roboto`/`SF Pro`) — Google Fonts package မလိုအပ်ဘူးဆိုရင် system font သုံးနိုင်တယ်။

---

## ၄. Screen-by-Screen Design Spec

### ၄.၁ Dashboard Screen (Home)

**Layout (top → bottom):**
1. AppBar — Title "Portfolio Dashboard" + (optional) profile icon
2. **Metric Cards Row** — 2x2 Grid (Phone) / 4-in-row (Tablet)
   - Card component: Icon + Label + Value (large number)
   - Total Properties (icon: 🏠 building), Occupancy Rate % (icon: pie-chart), Monthly Income (icon: currency), Vacant Units (icon: key/door)
3. **Filter Chips Row** — Horizontal scrollable `ChoiceChip` list: All / Occupied·Leased / Available / Maintenance
   - Selected chip → Primary color filled; Unselected → outlined
4. **Property List/Grid** — (Section ၄.၂ ကို embed)

**Interaction:**
- Metric card tap (optional) → auto-filter list ကို ဒီ status အလိုက် filter
- Pull down on list area → RefreshIndicator spinner

---

### ၄.၂ Property Portfolio List Screen/Section

**Layout:**
- Search bar (top, sticky) — placeholder: "Search by name, address, or tenant..."
- List/Grid of **Property Card**:
  - Phone: Single-column `ListTile`-style card (Row layout — thumbnail left, info right)
  - Tablet/Wide (>600dp): 2-3 column `GridView`

**Property Card Anatomy:**
```
┌─────────────────────────────────┐
│ [Image]  Property Name      [●Badge] │
│          Address, City               │
│          $Rent/mo   •  Tenant Name   │
└─────────────────────────────────┘
```
- Status Badge — pill-shaped, color per Section ၂ (Leased=green, Available=blue, Maintenance=amber)
- Card tap → Navigate to Detail Page (shared-axis transition)
- Empty state (Search/Filter result မရှိရင်) — Illustration + "No properties found" text

---

### ၄.၃ Property Detail Screen

**Common Header (all statuses):**
- Property image (hero animation from list)
- Property Name (H1) + Address (body, secondary color)
- Status Badge (large, top-right or under name)
- Monthly Rent (prominent, bold)

**Conditional Body:**

**A. If Occupied/Leased:**
```
┌ Tenant Info Card ───────────┐
│ 👤 Tenant Name               │
│ 📞 Phone   ✉️ Email          │
├──────────────────────────────┤
│ Lease End Date: DD/MM/YYYY   │
│ Payment Status: [Paid●/Overdue●] │
└──────────────────────────────┘
```

**B. If Available:**
```
┌ Market Activity Card ────────┐
│ 👥 Applicants: N              │
│ 📅 Days on Market: N days     │
├───────────────────────────────┤
│ [ Mark as Leased ]  (Primary Button, full-width) │
└───────────────────────────────┘
```

**C. If Maintenance:** (PRD implicit — status ၃ မျိုးထဲက တစ်ခု)
- Simplified card: "Under maintenance since [date]" + Note field (optional)

**Bottom/Persistent Element — Status Toggle Switch:**
- `SwitchListTile` သို့မဟုတ် Segmented control style:
  - Label: "Availability Status"
  - Switch ON = Available, OFF = Leased (သို့) Segmented button (Leased / Available / Maintenance) — 3-state ဖြစ်လို့ Segmented Button က ပိုသင့်တော်တယ်
- Toggle လုပ်ချင်းချင်း → Snackbar confirmation ("Status updated to Available") + Dashboard/List auto-sync

---

## ၅. Component Library (Reusable Widgets)

| Component | Description |
|---|---|
| `MetricCard` | Icon + label + value, elevation 1, rounded corner 12px |
| `StatusBadge` | Pill shape, color-coded by `PropertyStatus` enum |
| `FilterChip` (custom) | Selected/unselected state styling |
| `PropertyCard` | List/Grid item, adaptive layout |
| `StatusToggleSwitch` / `StatusSegmentedControl` | 3-state control for status change |
| `SearchField` | Debounced text input with clear button |
| `EmptyStateWidget` | Icon/illustration + message, reusable for empty list/search |

---

## ၆. Responsive Breakpoints

| Breakpoint | Width | Layout |
|---|---|---|
| Compact (Phone) | < 600dp | Metric cards 2x2, Property list single column |
| Medium (Small Tablet) | 600-840dp | Metric cards 4-in-row, Property grid 2 column |
| Expanded (Tablet/Landscape) | > 840dp | Metric cards 4-in-row, Property grid 3 column, Detail page as side-panel (optional master-detail) |

---

## ၇. Accessibility & UX Details

- Status ကို **color တစ်ခုတည်းအပေါ်** မမှီခိုစေရ — Badge မှာ text label ပါရမယ် ("Leased", "Available", "Maintenance") — color-blind user အတွက်
- Tap target minimum 48x48dp (Switch, Chip, Button)
- Loading state — Skeleton loader သို့မဟုတ် `CircularProgressIndicator` (Pull-to-refresh simulation အတွက်)
- Semantic labels — `Semantics` widget သုံးပြီး screen reader support (status badge, metric cards)

---

## ၈. Motion/Animation

- List → Detail navigation: Hero animation (Property image) + shared-axis transition
- Filter chip selection: 150-200ms color transition
- Status toggle: Switch animation + brief Snackbar (2s auto-dismiss)
- Pull-to-refresh: Standard Material `RefreshIndicator` spinner
