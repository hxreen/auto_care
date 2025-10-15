# 🚗 AutoCare – Vehicle Maintenance & Expense Tracker

**AutoCare** is a cross-platform **Flutter** mobile application designed to help users effortlessly manage and track their **vehicle service, fuel, and maintenance expenses**.  
It uses **Firebase Firestore** for cloud data storage and integrates **local notifications** for due-date reminders, making it practical for real-world vehicle management.

---

## 🌟 Key Features

✅ **Add Service & Fuel Records**
- Record fuel costs, maintenance expenses, and service details  
- Save them locally and sync with Firebase Cloud Firestore  

✅ **Dashboard Overview**
- View total monthly costs and fuel expenses  
- Quick summary cards for upcoming maintenance reminders  

✅ **History Tracking**
- View detailed list of all past entries  
- Delete or update records easily  

✅ **Due-Date Notifications**
- Local notifications via `flutter_local_notifications`  
- Firebase Cloud Messaging for remote reminders *(optional)*  

✅ **Cross-Platform Support**
- Runs on **iOS**, **Android**, **macOS**, **Web**, and **Windows**

---

## 🧠 Tech Stack

| Layer | Technologies Used |
|:------|:------------------|
| **Frontend** | Flutter (Dart), Material 3 |
| **Backend / Cloud** | Firebase Firestore, Firebase Cloud Messaging |
| **Local Storage** | Hive |
| **Utilities** | Intl (Date formatting), Flutter Local Notifications |

---

## 📱 Screenshots (Placeholder)

| Dashboard | Add Record | History |
|------------|-------------|----------|
| ![Dashboard](screenshots/dashboard.png) | ![Add Record](screenshots/add_record.png) | ![History](screenshots/history.png) |

> *(Add your screenshots later from your simulator or iPhone Preview app.)*

---

## ⚙️ Installation & Setup

### Prerequisites
- Flutter SDK ≥ 3.16  
- Xcode (for iOS) or Android Studio (for Android)
- Firebase CLI & FlutterFire CLI installed

### 1️⃣ Clone the Repository
```bash
git clone https://github.com/hxreen/auto_care.git
cd auto_care

### 2️⃣ Install Dependencies
flutter pub get

### 3️⃣ Configure Firebase
flutterfire configure

This generates your lib/firebase_options.dart file.

### 4️⃣ Run the App

For iOS Simulator:
flutter run -d "iPhone 16 Pro"

auto_care/
│
├── lib/
│   ├── main.dart                  # App entry point
│   ├── firebase_options.dart      # Firebase config
│   ├── models/
│   │   ├── record_model.dart
│   │   └── record_model.g.dart
│   ├── screens/
│   │   ├── dashboard_screen.dart
│   │   ├── add_record_screen.dart
│   │   └── history_screen.dart
│   └── widgets/                   # (optional future components)
│
├── pubspec.yaml                   # Dependencies
├── android/, ios/, macos/         # Platform-specific code
└── README.md

🔥 Firebase Integration
Service	Purpose
Firestore	Store all fuel/service records in real-time
Cloud Messaging (FCM)	Send maintenance reminders
Analytics	Track usage events (optional)
📦 Dependencies

Make sure these are in your pubspec.yaml:

dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  intl: ^0.18.1
  hive: ^2.2.3
  hive_flutter: ^1.1.0
  firebase_core: ^3.6.0
  cloud_firestore: ^5.4.4
  flutter_local_notifications: ^17.2.2
  firebase_messaging: ^15.1.3


Then run:

flutter pub get

🚀 Future Enhancements

🔐 Firebase Authentication (Google & Email Sign-in)

📊 Graphs for expense trends

📍 Location-based fuel price insights

🌙 Dark mode UI

🔁 Cloud backup and sync

👨‍💻 Author

👤 Hareen Weerasooriya
📍 Melbourne, Australia
💼 GitHub
 • LinkedIn

🪪 License

This project is licensed under the MIT License.
You’re free to use, modify, and distribute with attribution.

🧭 Keywords

Flutter • Firebase • Firestore • Vehicle Tracker • Expense Manager • Mobile App Development

🚀 AutoCare is designed as a showcase project demonstrating Flutter development, Firebase integration, and local notification handling in real-world mobile apps.


---