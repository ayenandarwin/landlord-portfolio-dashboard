# PRD (Product Requirements Document)
## Landlord Portfolio Dashboard — Flutter App

---

## ၁. ပရောဂျက် အနှစ်ချုပ်

Property owner (landlord) တွေအတွက် သူတို့ရဲ့ အိမ်ခြံမြေ ပိုင်ဆိုင်မှုများ (portfolio) ကို စီမံခန့်ခွဲနိုင်ဖို့၊ Occupancy status (Leased / Available / Under Maintenance) တွေကို စစ်ဆေးနိုင်ဖို့၊ Lease အသေးစိတ်အချက်အလက်တွေ ကြည့်နိုင်ဖို့ နဲ့ Property availability ကို real-time toggle လုပ်နိုင်ဖို့ Flutter mobile app တစ်ခု တည်ဆောက်ခြင်း ဖြစ်ပါတယ်။

**Target User:** အိမ်ခြံမြေအမြောက်အမြား ပိုင်ဆိုင်ပြီး Manage လုပ်နေတဲ့ Landlord/Property Owner များ

**Core Value Proposition:** Portfolio တစ်ခုလုံးရဲ့ status ကို တစ်နေရာတည်းမှာ လျင်မြန်စွာ ကြည့်နိုင်ခြင်း၊ Property တစ်ခုချင်းစီရဲ့ status ကို လွယ်ကူစွာ update လုပ်နိုင်ခြင်း။

---

## ၂. ပြဿနာ ဖော်ပြချက် (Problem Statement)

- Landlord တွေဟာ Property အများကြီးကို Manage လုပ်ရတဲ့အခါ ဘယ်အိမ်တွေက အငှားချထားပြီး၊ ဘယ်အိမ်တွေက ဗလာနေပြီး၊ ဘယ်အိမ်တွေက ပြုပြင်နေရသလဲဆိုတာကို လျင်မြန်စွာ မသိနိုင်ဘူး။
- Rent ရငွေ၊ Occupancy rate စတဲ့ high-level metrics တွေကို တစ်ခါတည်း စုစည်းကြည့်ဖို့ system မရှိဘူး။
- Tenant status (Paid/Overdue) ကို track လုပ်ဖို့ manual process ဖြစ်နေတယ်။
- Property status ကို update လုပ်ဖို့ (ဥပမာ - အငှားချပြီးသွားရင်) လွယ်ကူတဲ့ interface မရှိဘူး။

---

## ၃. Feature Requirements (Functional Scope)

### ၃.၁ Summary Dashboard & Overview
- **High-level Metrics** — screen ထိပ်ဆုံးမှာ ဖော်ပြရမယ့် metric cards ၄ ခု:
  - Total Properties (စုစုပေါင်း အိမ်အရေအတွက်)
  - Occupancy Rate (%) (အငှားချနိုင်မှု ရာခိုင်နှုန်း)
  - Monthly Income Collected (လစဉ်ရငွေ)
  - Vacant Units (ဗလာအိမ်အရေအတွက်)
- **Quick Filter Chips** — All, Occupied/Leased, Available, Maintenance ဆိုတဲ့ filter chip တွေနဲ့ list ကို filter လုပ်နိုင်ရမယ်။

### ၃.၂ Property Portfolio List
- Property တွေကို Responsive List/Grid layout နဲ့ ပြရမယ်။
- Status badge (Occupied vs Available vs Maintenance) ဖော်ပြရမယ်။
- Search bar — Property name, Address, Tenant name အလိုက် ရှာဖွေနိုင်ရမယ်။
- Pull-to-refresh — Mock data ကို simulate loading ပြန်လုပ်နိုင်ရမယ်။

### ၃.၃ Interactive Detail Page
- Property တစ်ခုစီကို tap လုပ်ရင် Detail page ဖွင့်ရမယ်။
- **Occupied Property ဆိုရင်:**
  - Tenant Details (နာမည်၊ ဆက်သွယ်ရန်)
  - Lease End Date
  - Monthly Rent
  - Payment Status (Paid / Overdue)
- **Available Property ဆိုရင်:**
  - Prospective Applicant Count
  - Days on Market
  - "Mark as Leased" quick action button
- **Status Toggle Switch** — Property ရဲ့ Availability/Status ကို manual ပြောင်းလို့ရတဲ့ Switch/Toggle တစ်ခု ပါဝင်ရမယ်။ ပြောင်းလိုက်ရင် Dashboard metrics တွေ (real-time) auto update ဖြစ်ရမယ်။

---

## ၄. User Stories

| # | User Story | Priority |
|---|---|---|
| 1 | Landlord အနေနဲ့ ကျွန်တော့် portfolio ရဲ့ overview metrics ကို ချက်ချင်းမြင်ချင်တယ် | Must-have |
| 2 | Landlord အနေနဲ့ Status အလိုက် Property list ကို filter လုပ်ချင်တယ် | Must-have |
| 3 | Landlord အနေနဲ့ Property/Tenant name/Address နဲ့ ရှာချင်တယ် | Must-have |
| 4 | Landlord အနေနဲ့ Property တစ်ခုချင်းစီရဲ့ Lease/Tenant အသေးစိတ်ကို ကြည့်ချင်တယ် | Must-have |
| 5 | Landlord အနေနဲ့ Property status ကို switch/button တစ်ခုတည်းနဲ့ update လုပ်ချင်တယ် | Must-have |
| 6 | Landlord အနေနဲ့ List ကို pull-to-refresh နဲ့ refresh လုပ်ချင်တယ် | Should-have |

---

## ၅. Success Metrics (Test/Demo အတွက်)

- Dashboard metrics တွေက Property data state အတိုင်း အမှန်ကန်ဆုံး ရေတွက်ပြသနိုင်ရမယ် (Total, Occupancy %, Income, Vacant)။
- Status toggle လုပ်လိုက်ရင် List, Detail page, Dashboard metrics သုံးခုစလုံး sync ဖြစ်ပြီး update ဖြစ်ရမယ်။
- Filter/Search တွေက accurate ဖြစ်ရမယ်။
- App UI က Responsive ဖြစ်ပြီး Phone/Tablet layout နှစ်မျိုးလုံးမှာ အဆင်ပြေရမယ်။

---

## ၆. Out of Scope (ဒီ version အတွက် မလုပ်တာများ)

- Backend/Real API integration (Mock data ဖြင့်သာ လုပ်ဆောင်မည်)
- Authentication/Login system
- Payment processing (Actual payment gateway)
- Push notification
- Multi-language support (Version ၁ အတွက် English UI)
