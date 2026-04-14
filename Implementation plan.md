# ⚡ ELIXER — Smart EV Charging Ecosystem

> A premium Flutter application for discovering, managing, and paying for EV charging stations — built with a **Glassmorphic Void** design language.

![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?logo=flutter)
![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?logo=dart)
![Firebase](https://img.shields.io/badge/Firebase-Auth%20%2B%20Firestore-FFCA28?logo=firebase)
![Platform](https://img.shields.io/badge/Platform-Android-3DDC84?logo=android)

---

## 🎨 Design System

| Token | Value |
|---|---|
| Primary Accent | `#2DD4BF` (Teal) |
| Background | `#0F172A` (Dark Slate) |
| Surface | `#1E293B` |
| Glass Layer | `rgba(255,255,255,0.05)` |
| Error | `#EF4444` |
| Font | `Syne` (headings) + `DM Sans` (body) |

---

## 📁 Project Structure

```
elixer/
├── pubspec.yaml
├── android/
│   └── app/
│       ├── src/main/AndroidManifest.xml     ← permissions + Maps key configured
│       └── google-services.json             ⚠️ YOU MUST ADD THIS
├── assets/
│   ├── images/
│   ├── animations/
│   └── fonts/
│       ├── Syne-Regular.ttf                 ⚠️ YOU MUST ADD THIS
│       ├── Syne-Bold.ttf                    ⚠️ YOU MUST ADD THIS
│       └── Syne-ExtraBold.ttf               ⚠️ YOU MUST ADD THIS
└── lib/
    ├── main.dart                            ⚠️ Add your Firebase config values here
    ├── utils/
    │   ├── app_theme.dart
    │   └── constants.dart
    ├── models/
    │   ├── station_model.dart
    │   └── ev_model.dart
    ├── services/
    │   ├── auth_service.dart
    │   └── firestore_service.dart
    ├── widgets/
    │   ├── glass_card.dart
    │   ├── neon_button.dart
    │   └── bottom_nav_bar.dart
    └── screens/
        ├── splash_screen.dart
        ├── onboarding_screen.dart
        ├── auth/
        │   ├── login_screen.dart
        │   └── register_screen.dart
        └── home/
            └── home_screen.dart
```

---

## ⚠️ What You Must Provide

Before running the app, you need to supply **4 things**:

### 1. 🔥 Firebase `google-services.json`
This file connects the app to Firebase (Authentication + Firestore).

**Steps:**
1. Go to [https://console.firebase.google.com](https://console.firebase.google.com)
2. Create a project named `elixer-ev`
3. Click **"Add app"** → select **Android**
4. Enter package name: `com.elixer.elixer`
5. Click **"Register app"** → download `google-services.json`
6. Place it in: `android/app/google-services.json`

### 2. 🔑 Firebase Config Values (in `lib/main.dart`)
After creating the Firebase project, get your config values:
1. In Firebase Console → Project Settings → Your apps → SDK setup and configuration
2. Open `lib/main.dart` and replace the placeholder values on lines 32–36:

```dart
await Firebase.initializeApp(
  options: const FirebaseOptions(
    apiKey: 'YOUR_API_KEY',            // ← replace
    appId: 'YOUR_APP_ID',              // ← replace
    messagingSenderId: 'YOUR_SENDER_ID', // ← replace
    projectId: 'elixer-ev',
    storageBucket: 'elixer-ev.appspot.com',
  ),
);
```

### 3. 🗺️ Google Maps API Key
For the map screen to display stations.

**Steps:**
1. Go to [https://console.cloud.google.com](https://console.cloud.google.com)
2. Select/create a project → Enable **Maps SDK for Android**
3. Go to **APIs & Services** → **Credentials** → **Create Credentials** → **API Key**
4. Open `android/app/src/main/AndroidManifest.xml` and replace on line 20:
```xml
android:value="YOUR_GOOGLE_MAPS_API_KEY"
```

### 4. 🔤 Syne Font Files
The app uses the **Syne** font family.

**Steps:**
1. Go to [https://fonts.google.com/specimen/Syne](https://fonts.google.com/specimen/Syne)
2. Click **"Download family"**
3. Extract and copy these 3 files into `assets/fonts/`:
   - `Syne-Regular.ttf`
   - `Syne-Bold.ttf`
   - `Syne-ExtraBold.ttf`

---

## 🚀 Running in Android Studio (Step-by-Step)

### Prerequisites
- ✅ Android Studio (Flamingo or newer)
- ✅ Flutter SDK at `C:\src\flutter`
- ✅ Flutter & Dart plugins installed in Android Studio
- ✅ An Android device or emulator (API 30+, Android 11+)

---

### Step 1 — Enable Developer Mode (Windows)
Flutter requires Developer Mode for symlinks.
1. Press `Win + I` → **Privacy & Security** → **Developer Mode**
2. Toggle **Developer Mode** to **On**
3. Restart your terminal / Android Studio

---

### Step 2 — Open the Project in Android Studio
1. Open Android Studio
2. Click **"Open"**
3. Navigate to this folder: `C:\Users\parsh\OneDrive\Documents\MAD\Project 2`
4. Click **OK**
5. Wait for Gradle sync to complete (bottom status bar)

---

### Step 3 — Enable Firebase Services
In the Firebase Console, enable these for your `elixer-ev` project:
1. **Authentication** → Sign-in method → Enable **Email/Password**
2. **Firestore Database** → Create database → **Start in test mode** → choose a region → Enable

---

### Step 4 — Seed Firestore Test Data
To see stations on the map, add a test document:
1. In Firebase Console → **Firestore Database** → **Start collection**
2. Collection ID: `stations`
3. Add a document with this data:

```json
{
  "name": "Elixer Hub - Connaught Place",
  "address": "Connaught Place, New Delhi",
  "lat": 28.6315,
  "lng": 77.2167,
  "status": "available",
  "connectors": ["CCS2", "CHAdeMO", "Type2"],
  "pricePerUnit": 12.5,
  "totalSlots": 6,
  "availableSlots": 4,
  "rating": 4.7
}
```

---

### Step 5 — Get Dependencies & Run
Open the **Terminal** tab at the bottom of Android Studio and run:

```bash
# Install all packages
flutter pub get

# Check everything is set up correctly
flutter doctor

# Run the app on your connected device / emulator
flutter run
```

> **Tip:** To select a specific device, use `flutter run -d <device-id>`.
> List available devices with: `flutter devices`

---

### Step 6 — Select a Device
1. In Android Studio, click the **device dropdown** in the top toolbar
2. Either:
   - Select an existing **emulator** (create one via **Tools → Device Manager** if none exist — recommend Pixel 7, API 34)
   - Connect a **physical Android phone** via USB with USB Debugging enabled

---

## 🔧 Common Issues & Fixes

| Issue | Fix |
|---|---|
| `google-services.json not found` | Add the file from Firebase Console to `android/app/` |
| `Maps not loading / blank map` | Replace `YOUR_GOOGLE_MAPS_API_KEY` in `AndroidManifest.xml` |
| `Firebase initialization failed` | Replace config values in `lib/main.dart` |
| `Font not found: Syne` | Add font `.ttf` files to `assets/fonts/` |
| `UPI apps not found` | Test on a physical device, not emulator |
| `Firestore permission denied` | Set Firestore rules to `allow read, write: if true;` in test mode |
| `Camera permission denied` | Grant camera permission at runtime on first QR scan |
| `Gradle build fails` | File → **Invalidate Caches** → Restart |
| `Developer Mode error` | Enable Developer Mode in Windows Settings |
| `flutter pub get fails` | Ensure Flutter SDK is at `C:\src\flutter` and in your PATH |

---

## 📦 Dependencies Overview

```yaml
# Firebase
firebase_core: ^2.27.0
firebase_auth: ^4.17.0
cloud_firestore: ^4.15.0

# Maps & Location
google_maps_flutter: ^2.6.0
geolocator: ^11.0.0
geocoding: ^3.0.0

# Payments
upi_india: ^3.0.0

# QR Scanner
flutter_barcode_scanner: ^2.0.0

# UI & Animations
flutter_animate: ^4.5.0
shimmer: ^3.0.0
lottie: ^3.1.0
glassmorphism: ^3.0.0

# Fonts & Icons
google_fonts: ^6.2.1
iconsax: ^0.0.8

# Utils
shared_preferences: ^2.2.3
cached_network_image: ^3.3.1
permission_handler: ^11.3.0
connectivity_plus: ^6.0.3
```

---

## ✨ Key Features

| Feature | Description |
|---|---|
| **Glassmorphic UI** | Premium frosted-glass design across all screens |
| **Auth Flow** | Email/Password login + register with Firebase |
| **Interactive Map** | Google Maps with real-time station markers |
| **Wallet & UPI** | In-app wallet with UPI payment deep links |
| **QR Scanner** | Scan station QR codes to activate charging |
| **EV Catalog** | Browse EV models with specs & comparison |
| **Onboarding** | 3-page animated first-run experience |
| **Shimmer Loading** | Skeleton screens during data fetches |
| **Offline State** | Graceful offline messages with retry |

---

## 📄 License

Educational project — MAD (Mobile Application Development). Not for commercial use.

---

*Built with ⚡ by the ELIXER team*
