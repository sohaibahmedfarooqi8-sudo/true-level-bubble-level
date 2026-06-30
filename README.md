# 🔵 True Level – Bubble Level App

<p align="center">
</p>
<img src="https://github.com/user-attachments/assets/8f3e267f-165b-4886-bced-a40ab2522d80" width="180" />
<p align="center">
  <strong>A professional multi-tool measurement app built with Flutter</strong><br/>
  Bubble Level · Plumb Level · Protractor · Ruler · Altitude · Light Meter · Laser Level · Pendulum · Notes
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-3.x-blue?logo=flutter" />
  <img src="https://img.shields.io/badge/Dart-3.x-blue?logo=dart" />
  <img src="https://img.shields.io/badge/GetX-State%20Management-purple" />
  <img src="https://img.shields.io/badge/Firebase-Remote%20Config-orange?logo=firebase" />
  <img src="https://img.shields.io/badge/AdMob-Monetized-green?logo=google" />
  <img src="https://img.shields.io/badge/Platform-Android-brightgreen?logo=android" />
</p>

---

## 📱 Screenshots

### Onboarding & Splash
<p align="center">
   <img src="https://github.com/user-attachments/assets/255422f1-24ed-4b7a-8595-e52459eedf0e" width="180" />
  <img src="https://github.com/user-attachments/assets/e2037131-9bf8-4687-9563-349b1f7879e5" width="180" />
  <img src="https://github.com/user-attachments/assets/daf2d316-6da0-4656-b28b-579328bdc544" width="180" />
   <img src="https://github.com/user-attachments/assets/c276f8a7-dc69-4c1a-95f0-87c1a1db426d" width="180" />

 
</p>

### Home & Language
<p align="center">
    <img src="https://github.com/user-attachments/assets/c7dcd07e-6bdf-4ed6-a84e-4325c5bf39e6" width="180" />
   <img src="https://github.com/user-attachments/assets/06050d52-27d4-4a26-ac51-401c8e4f612f" width="180" />
</p>

### Core Features
<p align="center">
  <img src="https://github.com/user-attachments/assets/c8b1e99b-2e3a-4c97-930e-5f4d04234a0e" width="180" />
  <img src="https://github.com/user-attachments/assets/e60c69ff-f3c3-4220-8427-a73f5220f142" width="180" />
  <img src="https://github.com/user-attachments/assets/53738e93-2718-4254-b99b-4b0376e4bda6" width="180" />
    <img src="https://github.com/user-attachments/assets/ce042e7b-b68d-4696-a5e2-e8c6e4142e39" width="180" />

  
</p>

### More Features
<p align="center">
  <img src="https://github.com/user-attachments/assets/7cce13fc-720c-43bf-992a-59b10157140b" width="180" />
  <img src="https://github.com/user-attachments/assets/c3340006-0988-4e28-9f04-468f27e471d7" width="180" />
    <img src="https://github.com/user-attachments/assets/97a1a0ca-5282-453e-81f0-68bd7f2b00fc" width="180" />

  <img src="https://github.com/user-attachments/assets/25702d8d-48de-4c23-aeda-245af4b9a88e" width="180" />
</p>

### Pro & Notes
<p align="center">
  <img src="https://github.com/user-attachments/assets/fdb854c8-de98-4427-8999-0d019fa7a727" width="180" />
    <img src="https://github.com/user-attachments/assets/dfcfedfe-a6cb-4fca-b110-817b208a377c" width="180" />
    <img src="https://github.com/user-attachments/assets/7cce13fc-720c-43bf-992a-59b10157140b" width="180" alt="App Icon"/>

</p>

---

## ✨ Features

| Feature | Description |
|---|---|
| 🫧 **Bubble Level** | Measure and align surfaces with real-time tilt detection |
| 📏 **Plumb Level** | Pendulum-style vertical alignment using accelerometer |
| 📐 **Protractor** | Drag-based 360° angle measurement tool |
| 📏 **Ruler** | Scroll-based linear measurement in cm and inches |
| 🏔️ **Altitude** | Real-time GPS altitude, latitude & longitude display |
| 💡 **Light Meter** | Ambient light measurement in lux with animated gauge |
| 🔴 **Laser Level** | Camera-based crosshair level with freeze & calibrate |
| 🎯 **Pendulum** | Accelerometer-based swing deviation indicator |
| 📝 **Notes** | Color-tagged notes with full local persistence |
| 👑 **Pro Screen** | Subscription/upgrade screen with pricing plans |

---

## 🏗️ Architecture

This project follows **Clean Architecture** with **MVVM** pattern using **GetX**:

```
lib/
├── core/
│   ├── ads/                    # AdMob banner, interstitial, remote config
│   ├── constants/              # App colors, assets, routes
│   └── services/               # Firebase Remote Config service
├── modules/
│   ├── splash/                 # Splash screen with animated progress bar
│   ├── onboarding/             # 4-page onboarding with swipeable carousel
│   ├── language/               # Language selection screen
│   ├── home/                   # Home screen with feature grid
│   ├── bubble_level/           # Bubble level feature
│   ├── plumb_level/            # Plumb level / pendulum
│   ├── protractor/             # Draggable 360° protractor
│   ├── ruler/                  # Scroll ruler with unit toggle
│   ├── altitude/               # GPS altitude tracker
│   ├── light_meter/            # Ambient light sensor gauge
│   ├── laser_level/            # Camera + gyroscope laser level
│   ├── pendulum/               # Pendulum swing indicator
│   ├── notes/                  # Local note-taking with persistence
│   ├── pro/                    # Pro/subscription screen
│   └── menu/                   # Side menu / drawer
└── routes/
    ├── app_routes.dart         # All named route strings
    └── app_pages.dart          # GetPage route registration
```

Each module follows the same structure:
```
module/
├── bindings/      # GetX dependency injection
├── controllers/   # Business logic (GetxController)
├── models/        # Data models
├── view/          # UI screens (GetView)
└── widgets/       # Reusable sub-widgets
```

---

## 🛠️ Tech Stack

| Technology | Purpose |
|---|---|
| **Flutter 3.x** | Cross-platform UI framework |
| **Dart 3.x** | Programming language |
| **GetX** | State management, navigation, dependency injection |
| **Firebase Remote Config** | Remotely control ad visibility per screen |
| **Firebase Core** | Firebase SDK initialization |
| **Google Mobile Ads** | Banner + interstitial ad monetization |
| **sensors_plus** | Accelerometer data for level/plumb/pendulum features |
| **geolocator** | GPS coordinates and altitude |
| **location** | Native location service enable dialog |
| **camera** | Camera feed for Laser Level feature |
| **ambient_light** | Light sensor data for Light Meter |
| **shared_preferences** | Local persistence for Notes |
| **permission_handler** | Runtime permission requests |
| **vibration** | Haptic feedback when device is level |
| **lottie** | Lottie animation support |

---

## 🚀 Getting Started

### Prerequisites

- Flutter SDK `>=3.0.0`
- Dart SDK `>=3.0.0`
- Android Studio or VS Code
- Android device or emulator (API 21+)
- A Firebase project with Remote Config enabled
- An AdMob account (for live ad revenue)

### Installation

**1. Clone the repository**
```bash
git clone https://github.com/YOUR_USERNAME/bubble_level_app.git
cd bubble_level_app
```

**2. Install dependencies**
```bash
flutter pub get
```

**3. Firebase setup**

- Create a Firebase project at [console.firebase.google.com](https://console.firebase.google.com)
- Run FlutterFire CLI to generate `firebase_options.dart`:
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```
- Place your `google-services.json` in `android/app/`

**4. Remote Config parameters**

In Firebase Console → Remote Config, create these boolean parameters (default `true`):

```
banner_ad_splash · banner_ad_onboarding · banner_ad_language
banner_ad_home · banner_ad_menu · banner_ad_pro
banner_ad_ruler · banner_ad_notes · banner_ad_altitude
banner_ad_protractor · banner_ad_light_meter · banner_ad_plumb_level
banner_ad_laser_level · banner_ad_pendulum · banner_ad_bubble_level
```

**5. AdMob setup**

Replace test ad unit IDs in `lib/core/ads/ad_constants.dart` with your real AdMob IDs before publishing.

**6. Run the app**
```bash
flutter run
```

---

## 🔥 Firebase Remote Config

This app uses Firebase Remote Config to control ad visibility per screen remotely — no app update required to change ad behavior.

| Parameter | Type | Default | Effect |
|---|---|---|---|
| `banner_ad_home` | Boolean | `true` | Shows/hides banner on Home |
| `banner_ad_ruler` | Boolean | `true` | Shows/hides banner on Ruler |
| ... | ... | ... | One switch per screen |

Change any value in Firebase Console → Publish → all installed apps pick up the change on next launch.

---

## 📦 Key Dependencies

```yaml
dependencies:
  get: ^4.7.3
  firebase_core: ^3.8.0
  firebase_remote_config: ^5.1.3
  google_mobile_ads: ^9.0.0
  sensors_plus: ^7.0.0
  geolocator: ^13.0.2
  location: ^7.0.1
  camera: any
  ambient_light: any
  shared_preferences: ^2.5.5
  permission_handler: ^12.0.3
  vibration: ^3.2.0
  lottie: ^3.3.3
```

---

## 📁 Package Name

```
com.markalytics.bubblelevel
```

---

## ⚠️ Important Notes

- **Test ads:** The app ships with Google's official test ad unit IDs. Replace with real AdMob IDs before publishing to earn revenue.
- **Google Play Billing:** In-app purchases (PRO subscription) are planned for a future update using Google Play Billing — Stripe or other external gateways are not used for in-app digital goods per Play Store policy.
- **Permissions:** The app requests `CAMERA`, `ACCESS_FINE_LOCATION`, and `ACCESS_COARSE_LOCATION` at runtime. All are optional — the relevant feature gracefully handles denied permissions with an in-app prompt.

---

## 👨‍💻 Developer

Built by **Sohaib Ahmed Farooqi**

---

## 📄 License

This project is for Real World user. All rights reserved © 2026 Elyrion Tecnology.
