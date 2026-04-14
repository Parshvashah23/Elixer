<div align="center">

<br/>

```
███████╗██╗     ██╗██╗  ██╗███████╗██████╗
██╔════╝██║     ██║╚██╗██╔╝██╔════╝██╔══██╗
█████╗  ██║     ██║ ╚███╔╝ █████╗  ██████╔╝
██╔══╝  ██║     ██║ ██╔██╗ ██╔══╝  ██╔══██╗
███████╗███████╗██║██╔╝ ██╗███████╗██║  ██║
╚══════╝╚══════╝╚═╝╚═╝  ╚═╝╚══════╝╚═╝  ╚═╝
```

### ⚡ Smart EV Charging Ecosystem

*Discover · Charge · Pay · Repeat*

<br/>

![Flutter](https://img.shields.io/badge/Flutter-3.10+-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-3.1+-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Firebase](https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)

![License](https://img.shields.io/badge/License-Educational-blueviolet?style=flat-square)
![Status](https://img.shields.io/badge/Status-Feature_Complete-success?style=flat-square)
![Platform](https://img.shields.io/badge/Platform-Android-success?style=flat-square)
![Version](https://img.shields.io/badge/Version-1.2.0-informational?style=flat-square)

<br/>

> **ELIXER** is a premium mobile application that redefines the Electric Vehicle charging experience —
> combining real-time station discovery, a smart wallet, instant QR-based session activation,
> and an EV model catalog, all wrapped in a distinctive *Glassmorphic Void* design language.

<br/>

---

</div>

## 📖 Table of Contents

- [Overview](#-overview)
- [Features](#-features)
- [Design System](#-design-system--glassmorphic-void)
- [Architecture](#-architecture)
- [Project Structure](#-project-structure)
- [Tech Stack](#-tech-stack)
- [Getting Started](#-getting-started)
- [Firebase Setup](#-firebase-setup)
- [Firestore Data Model](#-firestore-data-model)
- [Screen Walkthrough](#-screen-walkthrough)
- [Development Phases](#-development-phases)
- [Dependencies](#-dependencies)
- [Common Issues](#-common-issues--fixes)
- [Contributing](#-contributing)
- [License](#-license)

---

## 🌟 Overview

ELIXER transforms how EV owners interact with charging infrastructure. Instead of juggling multiple apps, calling ahead to check availability, or carrying multiple payment methods — ELIXER brings everything into one polished, fast, and intuitive experience.

**Version 1.2.0 (The Smart Network Update)** introduces intelligent rental suggestions based on group size, a robust coupon system for cost-effective charging, and significant under-the-hood optimizations to ensure a liquid-smooth experience across all interactive layers.

Built for the **Indian EV market**, it integrates deeply with UPI payment rails (PhonePe, Google Pay, Paytm), supports Indian connector standards (CCS2, CHAdeMO, GB/T, Type2), and is designed to work reliably on mid-range Android devices.

### What makes it different?

| Conventional EV Apps | ELIXER |
|---|---|
| Cluttered, utilitarian UI | Premium glassmorphic design |
| Manual payment flows | One-tap UPI wallet top-up |
| Separate navigation apps | Built-in live map + station discovery |
| No EV information | Full EV model catalog with specs |
| Generic loading spinners | Shimmer skeleton screens |
| Static station data | Real-time Firestore sync |

---

## ✨ Features

### 🗺️ Live Station Discovery
- **Persistent Mumbai Markers** — All charging hubs in Mumbai are statically pinpointed on launch for a complete network overview.
- **Background Data Sync** — Real-time Firestore logic offloaded to background listeners to maintain a constant **60fps** during map movement.
- **Interactive Google Map** with custom teal markers and professionally tuned Dark Mode styling.
- **Glowing Route Highlights** — When a journey is active, stations near your route glow in **Yellow/Gold** for easy discovery.
- **Real-time availability** — slots update instantly via Firestore streams.
- **GPS auto-locate** — centers map on your current position while maintaining regional visibility.

### 💳 Smart Wallet & Coupon System
- **In-app wallet** with balance stored securely in Firestore.
- **Recharge Coupons** — Support for static (`FIRST50`, `ELIXER20`) and manual coupon codes with instant discount calculation.
- **Quick top-up amounts** — ₹500, ₹1000, ₹2500, ₹5000 plan selections.
- **UPI deep links** — directly launches PhonePe, Google Pay, Paytm, or BHIM.
- **Full transaction history** — all credits and debits with timestamps.
- **Real-time balance updates** — streamed from Firestore, no refresh needed

### 📷 QR Scanner & Session Management
- **Full-screen QR scanner** with animated scan overlay
- **Instant session activation** — scan → confirm → charging starts
- **Live session timer** — tracks duration, kWh delivered, and real-time cost
- **Automatic slot management** — station availability decrements/increments in Firestore
- **Session history** stored per user

### 🏎️ EV Universe Catalog
- **Smart Suggested Rentals** — Prompt for passenger count during rental flow to suggest appropriate vehicle capacity (Hatchback/SUV/MPV).
- **Expanded EV catalog** with full specifications for 7+ modern EV models.
- **Categorization** — Filter and browse by segment: Hatchback, Sedan, SUV, Luxury, and high-capacity MPV.
- **Seat Visualization** — See passenger capacity icons on every vehicle card.
- **Detail pages** — range, battery capacity, 0–100 km/h, top speed, connector compatibility.
- **Range visualizer** — animated bar showing range relative to the best-in-class.

### 🔐 Authentication
- **Email + Password** sign-in and registration via Firebase Auth
- **Persistent sessions** — stays logged in across app restarts
- **Forgot password** — email reset flow
- **Auto-routing** — app navigates to the correct screen based on auth state

### 👤 Profile & Advanced User Data
- **Personal Information Management** — Detailed user data including **Age**, **Birth Date** (with date picker), and **Above 18 Validation**.
- **User profile** — display name, email, avatar with Material "lighting up" feedback.
- **Saved Locations** — fully dynamic management for Home, Work, and Custom spots with Firestore persistence.
- **My Vehicles** — add and remove personal or rental vehicles with real-time sync.
- **Stats dashboard** — total sessions, total kWh charged, wallet balance.
- **Professional Dark HUD** — search bar and HUD buttons standardized to deep gray (#111827) for premium aesthetics.
- **Logout** with confirmation dialog.

### 🎨 UI/UX Excellence
- **Animated splash screen** with staggered logo reveal
- **3-page onboarding** for first-time users (skippable)
- **Shimmer skeleton screens** on all async data loads
- **Page transition animations** between screens
- **Micro-interactions** on buttons, cards, and navigation
- **Offline state** — graceful error with retry action

---

## 🎨 Design System — *Glassmorphic Void*

ELIXER's visual identity is built around a concept called **Glassmorphic Void**: the feeling of futuristic technology floating in deep space, with frosted glass surfaces catching neon light.

### Color Palette

| Role | Hex | Usage |
|---|---|---|
| **Primary Teal** | `#2DD4BF` | CTAs, active states, accents, glows |
| **Primary Dark** | `#14B8A6` | Pressed states, gradient end |
| **Background Deep** | `#0A0F1E` | Deepest layer, behind gradients |
| **Background Base** | `#0F172A` | Main scaffold background |
| **Surface** | `#1E293B` | Cards, bottom sheets, nav bar |
| **Surface Elevated** | `#273548` | Raised cards, dropdowns |
| **Glass Fill** | `#FFFFFF0D` | Frosted glass card backgrounds |
| **Glass Border** | `#FFFFFF1A` | Subtle card borders |
| **Text Primary** | `#F1F5F9` | Headlines, body text |
| **Text Secondary** | `#94A3B8` | Labels, secondary content |
| **Text Muted** | `#475569` | Placeholders, disabled |
| **Success** | `#22C55E` | Available status, confirmations |
| **Warning** | `#F59E0B` | Busy status, caution alerts |
| **Error** | `#EF4444` | Offline status, form errors |

### Typography

| Style | Font | Weight | Size | Use |
|---|---|---|---|---|
| Display | Syne | ExtraBold 800 | 36px | Hero headings |
| Headline | Syne | Bold 700 | 22–28px | Screen titles |
| Body | DM Sans | Regular 400 | 14–16px | Content text |
| Label | DM Sans | SemiBold 600 | 14px | Buttons, chips |
| Caption | DM Sans | Medium 500 | 11px | Metadata, tags |

### Design Tokens (Dart)

```dart
// Glassmorphism card decoration
BoxDecoration(
  gradient: LinearGradient(
    colors: [Color(0x12FFFFFF), Color(0x05FFFFFF)],
  ),
  border: Border.all(color: Color(0x1AFFFFFF)),
  borderRadius: BorderRadius.circular(16),
  // Used with: BackdropFilter(filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12))
)

// Primary neon glow shadow
BoxShadow(color: Color(0x4D2DD4BF), blurRadius: 20, spreadRadius: -4)

// Page background gradient
LinearGradient(
  colors: [Color(0xFF0A0F1E), Color(0xFF0F172A), Color(0xFF0D1929)],
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
)
```

---

## 🏛️ Architecture

ELIXER follows a clean, layered architecture designed to be **readable**, **testable**, and **scalable**.

```
┌─────────────────────────────────────────────────────────┐
│                      PRESENTATION                        │
│           Screens  ←→  Widgets  ←→  Animations          │
└────────────────────────┬────────────────────────────────┘
                         │  reads / calls
┌────────────────────────▼────────────────────────────────┐
│                       SERVICES                           │
│    AuthService  ·  FirestoreService  ·  WalletService   │
└────────────────────────┬────────────────────────────────┘
                         │  uses
┌────────────────────────▼────────────────────────────────┐
│                        MODELS                            │
│         StationModel  ·  EVModel  ·  UserModel           │
└────────────────────────┬────────────────────────────────┘
                         │  backed by
┌────────────────────────▼────────────────────────────────┐
│                       FIREBASE                           │
│          Auth  ·  Cloud Firestore  ·  (Storage)         │
└─────────────────────────────────────────────────────────┘
```

### Layer Responsibilities

**Screens** (`lib/screens/`) — Pure UI. No business logic. Call service methods and display results via `StreamBuilder` or `setState`.

**Widgets** (`lib/widgets/`) — Reusable, composable UI components. `GlassCard`, `NeonButton`, `ElixerBottomNav` are the core building blocks used everywhere.

**Services** (`lib/services/`) — All Firebase interactions live here. Services return `Stream<T>` for real-time data or `Future<T>` for one-shot operations. Screens never touch Firebase directly.

**Models** (`lib/models/`) — Plain Dart data classes. `fromFirestore()` factory constructors handle deserialization; `toMap()` handles serialization. No side effects.

**Utils** (`lib/utils/`) — `AppTheme` provides the entire design system (colors, typography, `ThemeData`). `AppConstants` holds all magic strings, keys, and default values.

### State Management

ELIXER uses **Flutter's built-in reactive primitives** — no external state management library:

| Pattern | Used For |
|---|---|
| `StreamBuilder` | Real-time Firestore data (stations, wallet balance, transactions) |
| `StreamBuilder<User?>` | Auth state routing in `AppRouter` |
| `setState` | Local UI state (loading flags, form errors, toggle switches) |
| `SharedPreferences` | Onboarding completion flag, theme preference |

This is intentional for an educational project — it keeps data flow visible and traceable without abstraction overhead.

### Navigation

Uses Flutter's built-in `Navigator` with `MaterialPageRoute`. No named routes package — keeps flow transparent:

```
AppRouter
├── SplashScreen               (loading)
├── OnboardingScreen           (first launch only, SharedPreferences flag)
└── StreamBuilder<User?>
    ├── LoginScreen             (unauthenticated)
    │   └── RegisterScreen
    └── HomeScreen (shell)      (authenticated)
        ├── MapScreen           tab 0
        ├── ListPage            tab 1
        ├── QrScannerScreen     modal (full-screen dialog)
        ├── WalletScreen        tab 2
        └── ProfileScreen       tab 3
```

---

## 📁 Project Structure

```
elixer/
│
├── pubspec.yaml                         # All dependencies & asset declarations
│
├── android/
│   └── app/
│       ├── google-services.json         ← YOU ADD THIS (from Firebase Console)
│       └── src/main/
│           ├── AndroidManifest.xml      # Permissions, API keys, intent filters
│           └── res/values/
│               └── styles.xml           # Splash screen background
│
├── assets/
│   ├── images/                          # Static image assets (logos, placeholders)
│   ├── animations/                      # Lottie JSON animation files
│   └── fonts/
│       ├── Syne-Regular.ttf
│       ├── Syne-Bold.ttf
│       └── Syne-ExtraBold.ttf
│
└── lib/
    │
    ├── main.dart                        # Entry point, Firebase init, AppRouter
    │
    ├── utils/
    │   ├── app_theme.dart               # Colors, typography, ThemeData, gradients
    │   └── constants.dart               # Strings, Firestore keys, defaults, amounts
    │
    ├── models/
    │   ├── station_model.dart           # StationModel + fromFirestore() + seed data
    │   └── ev_model.dart                # EVModel + full 6-car catalog list
    │
    ├── services/
    │   ├── auth_service.dart            # Login, register, logout, password reset
    │   ├── firestore_service.dart       # Station streams, user data, sessions, transactions
    │   └── wallet_service.dart          # Balance management, UPI intents, top-up
    │
    ├── widgets/
    │   ├── glass_card.dart              # GlassCard (frosted) + NeonCard (glowing border)
    │   ├── neon_button.dart             # NeonButton (filled/outlined) + NeonIconButton
    │   └── bottom_nav_bar.dart          # Animated 5-tab nav with center scan FAB
    │
    └── screens/
        ├── splash_screen.dart           # Animated bolt logo + loading dots
        ├── onboarding_screen.dart       # 3-page swipeable onboarding with page dots
        │
        ├── auth/
        │   ├── login_screen.dart        # Email/password form + forgot password
        │   └── register_screen.dart     # Name + email + password + confirm
        │
        ├── home/
        │   ├── home_screen.dart         # Shell: bottom nav + animated screen switch
        │   └── map_screen.dart          # Google Maps + custom markers + locate me button
        │
        ├── stations/
        │   ├── list_page.dart           # Station list + filter chips + pull-to-refresh
        │   └── station_detail.dart      # Bottom sheet: connectors, price, slots, directions
        │
        ├── wallet/
        │   ├── wallet_screen.dart       # Balance card + recent transactions list
        │   └── topup_screen.dart        # Quick amounts + UPI app selector + confirm
        │
        ├── scanner/
        │   └── qr_scanner_screen.dart   # Camera + scan overlay + session activation
        │
        ├── ev_universe/
        │   ├── ev_list_screen.dart      # Grid of EV cards + segment filter chips
        │   └── ev_detail_screen.dart    # Full specs table + animated range bar + compare
        │
        └── profile/
            └── profile_screen.dart      # Avatar + stats + edit profile + settings + logout
```

---

## 🛠️ Tech Stack

| Layer | Technology | Version | Purpose |
|---|---|---|---|
| **Framework** | Flutter | 3.10+ | Multi-platform UI toolkit |
| **Language** | Dart | 3.1+ | Application logic |
| **Auth** | Firebase Auth | 4.17 | Email/password authentication |
| **Database** | Cloud Firestore | 4.15 | Real-time NoSQL database |
| **Maps** | Google Maps Flutter | 2.6 | Interactive charging station map |
| **Location** | Geolocator | 11.0 | GPS positioning |
| **Payments** | UPI India | 3.0 | UPI payment deep-link intents |
| **Scanner** | Flutter Barcode Scanner | 2.0 | QR code reading via camera |
| **Animation** | Flutter Animate | 4.5 | Declarative, chainable animations |
| **Loading** | Shimmer | 3.0 | Skeleton loading screens |
| **Fonts** | Google Fonts | 6.2 | Syne (headings) + DM Sans (body) |
| **Icons** | Iconsax | 0.0.8 | Modern rounded icon set |
| **Storage** | Shared Preferences | 2.2 | Local persistent key-value store |
| **Images** | Cached Network Image | 3.3 | Network image with disk caching |
| **Networking** | Connectivity Plus | 6.0 | Online/offline detection |

---

## 🚀 Getting Started

### Prerequisites

| Requirement | Minimum Version | Verify |
|---|---|---|
| Flutter SDK | 3.10.0 | `flutter --version` |
| Dart SDK | 3.1.0 | `dart --version` |
| Android Studio | Hedgehog (2023.1+) | About → version |
| Java JDK | 17 | `java --version` |
| Android SDK | API 33 (Android 13) | SDK Manager in AS |

### Step 1 — Clone the Repository

```bash
git clone https://github.com/your-username/elixer.git
cd elixer
```

### Step 2 — Install Dependencies

```bash
flutter pub get
```

Verify everything is healthy:
```bash
flutter doctor -v
# Fix any items marked [✗] before continuing
```

### Step 3 — Add Firebase Configuration

> ⚠️ **Required.** The app will not build or run without this file.

See the complete [Firebase Setup](#-firebase-setup) section below. Once done, place `google-services.json` at:

```
android/app/google-services.json
```

### Step 4 — Add Google Maps API Key

In `android/app/src/main/AndroidManifest.xml`, replace the placeholder:

```xml
<meta-data
    android:name="com.google.android.geo.API_KEY"
    android:value="PASTE_YOUR_KEY_HERE"/>
```

Get a free API key at [console.cloud.google.com](https://console.cloud.google.com) → Enable **Maps SDK for Android**.

### Step 5 — Update Firebase Options in main.dart

Open `lib/main.dart` and replace the placeholder values with your actual Firebase config (found in Firebase Console → Project Settings → Your Apps):

```dart
await Firebase.initializeApp(
  options: const FirebaseOptions(
    apiKey: 'YOUR_ACTUAL_API_KEY',
    appId: 'YOUR_ACTUAL_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'your-project-id',
    storageBucket: 'your-project-id.appspot.com',
  ),
);
```

### Step 6 — Create an Android Emulator

In Android Studio: **Tools → Device Manager → Create Device**

- **Device:** Pixel 6 Pro (recommended)
- **System Image:** API 33, Google APIs (x86_64)
- **RAM:** 2 GB minimum

### Step 7 — Run

```bash
flutter run
```

For a release APK:
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

---

## 🔥 Firebase Setup

### 1. Create a Firebase Project

1. Go to [console.firebase.google.com](https://console.firebase.google.com)
2. Click **Add Project** → Name: `elixer-ev`
3. Disable Google Analytics (not needed)
4. Click **Create Project**

### 2. Register Your Android App

1. Click **Add App** → Android icon
2. **Package name:** `com.elixer.app`
3. **App nickname:** `ELIXER Android`
4. Click **Register App**
5. Download `google-services.json`
6. Move it to `android/app/google-services.json`

### 3. Enable Authentication

1. Sidebar → **Authentication** → **Get Started**
2. **Sign-in method** tab → **Email/Password** → Toggle Enable → **Save**

### 4. Create Firestore Database

1. Sidebar → **Firestore Database** → **Create Database**
2. Choose **Start in test mode**
3. Select region: `asia-south1` (recommended for India)
4. Click **Enable**

### 5. Configure Security Rules

In **Firestore → Rules**, replace the default with:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {

    // Charging stations — any authenticated user can read
    match /stations/{stationId} {
      allow read: if request.auth != null;
      allow write: if false; // Admin only
    }

    // User profile + sub-collections
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;

      match /transactions/{txnId} {
        allow read, write: if request.auth != null && request.auth.uid == userId;
      }
    }

    // Charging sessions
    match /sessions/{sessionId} {
      allow read, write: if request.auth != null;
    }
  }
}
```

### 6. Seed Station Data

In **Firestore → Data → Start Collection**, create collection `stations` and add these documents:

**Station 1:**
```json
{
  "name": "Elixer Hub — Andheri East",
  "address": "Andheri East, Mumbai, MH 400069",
  "lat": 19.1136, "lng": 72.8697,
  "status": "available",
  "connectors": ["CCS2", "CHAdeMO", "Type2"],
  "pricePerUnit": 12.5,
  "totalSlots": 6, "availableSlots": 4,
  "rating": 4.7, "hasFastCharging": true
}
```

**Station 2:**
```json
{
  "name": "Elixer Hub — Bandra West",
  "address": "Bandra West, Mumbai, MH 400050",
  "lat": 19.0596, "lng": 72.8295,
  "status": "busy",
  "connectors": ["Type2", "CCS2"],
  "pricePerUnit": 11.0,
  "totalSlots": 4, "availableSlots": 0,
  "rating": 4.3, "hasFastCharging": false
}
```

**Station 3:**
```json
{
  "name": "Elixer Hub — Powai",
  "address": "Hiranandani Gardens, Powai, MH 400076",
  "lat": 19.1176, "lng": 72.9060,
  "status": "available",
  "connectors": ["CCS2", "GB/T", "Type2"],
  "pricePerUnit": 13.0,
  "totalSlots": 8, "availableSlots": 6,
  "rating": 4.9, "hasFastCharging": true
}
```

---

## 🗄️ Firestore Data Model

### `stations` Collection

```
stations/{stationId}
  name            : String    "Elixer Hub — Andheri East"
  address         : String    "Andheri East, Mumbai"
  lat             : Number    19.1136
  lng             : Number    72.8697
  status          : String    "available" | "busy" | "offline"
  connectors      : Array     ["CCS2", "CHAdeMO", "Type2"]
  pricePerUnit    : Number    12.5         (₹ per kWh)
  totalSlots      : Number    6
  availableSlots  : Number    4            (updated on session start/end)
  rating          : Number    4.7
  hasFastCharging : Boolean   true
  imageUrl        : String?   (optional)
```

### `users` Collection

```
users/{uid}
  name            : String    "Arjun Sharma"
  email           : String    "arjun@email.com"
  walletBalance   : Number    250.00
  age             : Number    24               (new in 1.2.0)
  birthDate       : Timestamp                  (new in 1.2.0)
  isAdult         : Boolean   true             (new in 1.2.0)
  totalSessions   : Number    12
  totalKwh        : Number    84.5
  createdAt       : Timestamp

  vehicles/{vehicleId}
    model         : String    "Nexon EV"
    brand         : String    "Tata"
    type          : String    "SUV"
    isRental      : Boolean   false

  saved_locations/{locId}
    name          : String    "Home"
    address       : String    "Andheri West, Mumbai"
    lat           : Number    19.1136
    lng           : Number    72.8697

  transactions/{txnId}
    type          : String    "credit" | "debit"
    amount        : Number    250.00
    description   : String    "Wallet Top-up via UPI"
    upiRef        : String?   (UPI transaction ID, for credits)
    sessionId     : String?   (Firestore session doc ID, for debits)
    timestamp     : Timestamp
```

### `sessions` Collection

```
sessions/{sessionId}
  userId          : String    (Firebase Auth UID)
  stationId       : String    (Firestore station document ID)
  startTime       : Timestamp
  endTime         : Timestamp? (null while active)
  status          : String    "active" | "completed"
  startBalance    : Number    (wallet balance at session start)
  kwhDelivered    : Number    (energy delivered, updated live)
  cost            : Number?   (final cost, set on session end)
```

---

## 📱 Screen Walkthrough

### Flow 1 — First Launch

```
App Start
  └─→ SplashScreen          (2s animated logo + loading dots)
        └─→ OnboardingScreen (3 swipeable feature pages)
              └─→ LoginScreen
```

### Flow 2 — Authentication

```
LoginScreen
  ├─→ [Forgot Password]  → password reset email → back to Login
  ├─→ [Sign In]          → HomeScreen (on success)
  └─→ [Sign Up]          → RegisterScreen → HomeScreen (auto-login)
```

### Flow 3 — Finding & Starting a Charge

```
HomeScreen → MapScreen
  └─→ [Tap station marker] → StationDetailSheet
        └─→ [Scan to Charge] → QrScannerScreen
              └─→ [QR detected] → SessionConfirmDialog
                    └─→ [Confirm + Pay] → ActiveSessionScreen
                          └─→ [Stop Charging] → SessionSummaryScreen
```

### Flow 4 — Topping Up the Wallet

```
HomeScreen → WalletScreen
  └─→ [+ Top Up] → TopUpScreen
        ├─→ Tap quick amount (₹100 / ₹250 / ₹500 / ₹1000)
        ├─→ Select UPI app (PhonePe / GPay / Paytm / BHIM)
        └─→ UPI app launches → payment → return → balance updated
```

### Flow 5 — Browsing the EV Catalog

```
HomeScreen → EV Universe tab
  └─→ EVListScreen          (grid + segment filters)
        └─→ EVDetailScreen  (specs + animated range bar)
              └─→ [Compare] → CompareScreen (2 cars side by side)
```

---

## 🗓️ Development Phases

### Phase 0 — Environment Setup
**Goal:** Flutter, Android Studio, Firebase, Google Maps all configured.
**Duration:** ½ day

### Phase 1 — Scaffold & Theme
**Goal:** Runnable app shell with splash, onboarding, and bottom navigation.
**Duration:** 1 day
**Files:** `main.dart`, `app_theme.dart`, `constants.dart`, all widgets, `splash_screen.dart`, `onboarding_screen.dart`

> ✅ **Milestone:** `flutter run` launches → animated splash → onboarding → login screen

### Phase 2 — Authentication
**Goal:** Full login / register / logout with Firebase Auth.
**Duration:** 1 day
**Files:** `auth_service.dart`, `login_screen.dart`, `register_screen.dart`

> ✅ **Milestone:** Register a user, see them in Firebase console, login, logout, restart app → stays logged in

### Phase 3 — Map & Station Discovery
**Goal:** Live map with station markers and a filterable list.
**Duration:** 1.5 days
**Files:** `map_screen.dart`, `list_page.dart`, `station_detail.dart`, `firestore_service.dart`, `station_model.dart`

> ✅ **Milestone:** Map loads with teal markers from Firestore, list shows stations, tapping marker opens detail sheet

### Phase 4 — Wallet & Payments
**Goal:** Working wallet balance and UPI top-up.
**Duration:** 1 day
**Files:** `wallet_screen.dart`, `topup_screen.dart`, `wallet_service.dart`

> ✅ **Milestone:** Balance visible, quick-amount buttons work, UPI intent launches on physical device, transaction in history

### Phase 5 — QR Scanner & Sessions
**Goal:** Camera QR scan triggers a live charging session.
**Duration:** ½ day
**Files:** `qr_scanner_screen.dart`

> ✅ **Milestone:** Camera opens, QR decoded → session timer starts → wallet deducted

### Phase 6 — EV Universe Catalog
**Goal:** Browsable EV grid with filters and detailed spec pages.
**Duration:** 1 day
**Files:** `ev_list_screen.dart`, `ev_detail_screen.dart`, `ev_model.dart`

> ✅ **Milestone:** 6 EV cards visible, segment filter chips work, animated range bar on detail page

### Phase 7 — Profile & Settings
**Goal:** User profile with stats, editable fields, and settings.
**Duration:** ½ day
**Files:** `profile_screen.dart`

> ✅ **Milestone:** Profile loads user data, name editable, logout works, stats display correctly

### Phase 8 — Polish & Testing
**Goal:** Zero-warning, demo-ready app tested on emulator and physical device.
**Duration:** 1 day

```bash
flutter analyze        # Zero warnings required
flutter test           # All tests pass
flutter build apk      # Release APK compiles successfully
```

> ✅ **Milestone:** App demoed end-to-end on physical Android device with UPI payment working

---

## 📦 Dependencies

```yaml
dependencies:
  # Firebase
  firebase_core: ^2.27.0          # Core Firebase initialization
  firebase_auth: ^4.17.0          # Email/password authentication
  cloud_firestore: ^4.15.0        # Real-time NoSQL database

  # Maps & Location
  google_maps_flutter: ^2.6.0     # Embedded interactive map
  geolocator: ^11.0.0             # GPS current location
  geocoding: ^3.0.0               # Coordinate → address lookup

  # Payments
  upi_india: ^3.0.0               # UPI payment deep-link intents (PhonePe, GPay, Paytm)

  # QR Scanning
  flutter_barcode_scanner: ^2.0.0 # Camera-based QR and barcode scanner

  # UI & Animation
  flutter_animate: ^4.5.0         # Declarative, composable animation API
  shimmer: ^3.0.0                 # Skeleton/shimmer loading effect
  page_transition: ^2.1.0         # Named screen transition animations
  lottie: ^3.1.0                  # Lottie JSON animation player
  glassmorphism: ^3.0.0           # Glassmorphic container helper widget

  # Fonts & Icons
  google_fonts: ^6.2.1            # Syne (display) + DM Sans (body) via CDN
  iconsax: ^0.0.8                 # 500+ modern rounded icons

  # Utilities
  shared_preferences: ^2.2.3      # Persistent local key-value storage
  cached_network_image: ^3.3.1    # Network images with disk cache
  intl: ^0.19.0                   # Date, number, and currency formatting (₹)
  url_launcher: ^6.2.5            # Open URLs, maps, and email links
  permission_handler: ^11.3.0     # Runtime permission requests
  connectivity_plus: ^6.0.3       # Network connectivity state detection
```

---

## 🔧 Common Issues & Fixes

| Symptom | Likely Cause | Fix |
|---|---|---|
| `google-services.json not found` | File missing | Download from Firebase Console → place in `android/app/` |
| Map shows grey / blank tiles | Missing or invalid Maps API key | Add your key to `AndroidManifest.xml` at `com.google.android.geo.API_KEY` |
| `FirebaseApp not initialized` | Wrong config values | Copy all values from Firebase Console → Project Settings → SDK config |
| `No UPI apps found` | Running on emulator | UPI only works on a physical Android device with UPI apps installed |
| `Firestore permission denied` | Security rules too strict | Use the rules in [Firebase Setup Step 5](#5-configure-security-rules) |
| Station list empty | No Firestore data | Manually add station documents per [Step 6](#6-seed-station-data) |
| `MissingPluginException` | Plugin not linked | `flutter clean && flutter pub get && flutter run` |
| `flutter pub get` fails | Outdated Flutter SDK | `flutter upgrade` then retry. Requires ≥ 3.10.0 |
| Gradle build fails | Cache corruption | Android Studio → File → **Invalidate Caches → Restart** |
| Emulator very slow | Insufficient RAM | Allocate 2 GB+ to AVD; enable hardware acceleration (HAXM) in BIOS |
| Map not centering on location | Location denied on emulator | Emulator menu `...` → Location → set to Mumbai: `19.0760, 72.8777` |
| Camera black screen | Permission not granted | Ensure `CAMERA` permission is in `AndroidManifest.xml` and granted at runtime |

---

## 🤝 Contributing

Contributions, bug reports, and feature suggestions are welcome!

### Bug Reports
Open an issue with label `bug`. Include:
- Flutter version (`flutter --version`)
- Device / emulator details
- Steps to reproduce
- Full error output / stack trace

### Feature Requests
Open an issue with label `enhancement`. Describe the feature and how it improves the EV charging experience.

### Pull Requests
1. Fork the repo
2. Create a branch: `git checkout -b feature/your-feature`
3. Follow existing patterns — use `GlassCard` and `NeonButton` for all UI
4. `flutter analyze` must show **zero issues**
5. Open a PR with a clear title and description

### Code Style Conventions
- Use `const` constructors wherever possible
- All async methods must `try/catch` Firebase exceptions
- Never use magic numbers — reference `AppTheme` and `AppConstants`
- Prefer `StreamBuilder` over `FutureBuilder` for Firestore data
- Services never import screens; screens freely import services

---

## 📄 License

```
ELIXER — Smart EV Charging Ecosystem
Copyright (c) 2024 ELIXER Team

Created for educational and developmental purposes as part of a
Mobile Application Development (MAD) course.

Not intended for commercial deployment. All Firebase and Google
Maps usage is subject to their respective Terms of Service and
applicable free-tier usage limits.
```

---

<div align="center">

<br/>

**Built with ⚡ by the ELIXER Team**

*Flutter · Firebase · Google Maps · UPI India*

<br/>

[![Flutter](https://img.shields.io/badge/Made_with-Flutter-02569B?style=flat-square&logo=flutter)](https://flutter.dev)
[![Firebase](https://img.shields.io/badge/Powered_by-Firebase-FFCA28?style=flat-square&logo=firebase&logoColor=black)](https://firebase.google.com)

<br/>

**[⬆ Back to Top](#-elixer--smart-ev-charging-ecosystem)**

</div>
