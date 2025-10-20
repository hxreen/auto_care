# 🚗 AutoCare — Vehicle Maintenance Tracker

**AutoCare** is a Flutter-based mobile application designed to help vehicle owners track their expenses, fuel usage, and service history.  
The app integrates with **Firebase Firestore** for real-time cloud storage and **Local Notifications** for service reminders — making car maintenance simple, organized, and smart.  

---

## 🧭 Features

### 🔧 Core Features
- **Add Vehicle Records:** Log fuel, service, and maintenance expenses.
- **Service Tracking:** Record current odometer, next service odometer, and next service date.
- **Expense Summary:** Dashboard displays total expenses and recent activities.
- **Odometer Logs:** Keep track of distance intervals between services.
- **History Screen:** View all past records with odometer and cost details.
- **Reminders:** Get due date notifications for next service (Firebase + Local Notifications).

---

## 📱 Screens Overview

| Screen | Description |
|--------|--------------|
| **Dashboard** | Displays total expenses, vehicle list, and latest records |
| **Add Record** | Allows users to add details like vehicle, type (Fuel/Service), odometer, cost, and next service details |
| **History** | Chronological list of all recorded expenses and maintenance logs |

---

## 🛠️ Technologies Used

| Category | Technology |
|-----------|-------------|
| **Frontend Framework** | Flutter (Dart) |
| **Database** | Firebase Firestore |
| **Backend Integration** | Firebase Core / Cloud Firestore |
| **Notifications** | flutter_local_notifications, timezone |
| **Date Formatting** | intl |
| **Platform Support** | Android, iOS, macOS, Web, Windows |

---

## 📂 Folder Structure

lib/
│
├── models/
│ └── record_model.dart
│
├── screens/
│ ├── add_record_screen.dart
│ ├── dashboard_screen.dart
│ ├── history_screen.dart
│ └── vehicle_details_screen.dart
│
├── firebase_options.dart
└── main.dart

yaml
Copy code

---

## ⚙️ Setup Instructions

### 1️⃣ Clone Repository
```bash
git clone https://github.com/hxreen/auto_care.git
cd auto_care
2️⃣ Install Dependencies
bash
Copy code
flutter pub get
3️⃣ Firebase Setup
Go to Firebase Console

Create a new Firebase project.

Add iOS and Android apps (use your package names from android/app/build.gradle and ios/Runner.xcodeproj).

Download and place:

google-services.json → android/app/

GoogleService-Info.plist → ios/Runner/

Then run:

bash
Copy code
flutterfire configure
4️⃣ Run the App
bash
Copy code
flutter run
📦 Dependencies
Add these to your pubspec.yaml (already configured in this repo):

yaml
Copy code
dependencies:
  flutter:
    sdk: flutter
  firebase_core: ^3.5.0
  cloud_firestore: ^5.4.4
  firebase_messaging: ^15.1.2
  flutter_local_notifications: ^17.2.2
  intl: ^0.19.0
  timezone: ^0.9.4
🔔 Notifications Setup
Initialize local notifications in main.dart using:

dart
Copy code
FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
Schedule reminders based on next service date:

dart
Copy code
tz.TZDateTime.from(nextServiceDate, tz.local);
Optionally integrate Firebase Cloud Messaging (FCM) for push notifications.

📸 Future Enhancements
✅ Vehicle-specific dashboard view
✅ Data export to CSV / PDF
✅ Analytics and graphs (monthly fuel cost trends)
✅ Multi-user sync with Firebase Auth
✅ iOS/Android push notification scheduling

🧑‍💻 Author
Developed by: Hareen Weerasooriya
Flutter | Firebase | Mobile App Development | UI/UX | System Design

📜 License
This project is open source and available under the MIT License.

💬 Support
If you like this project, please ⭐ the repo and share feedback via GitHub Issues.

yaml
Copy code

---

Would you like me to add a **section with screenshots** (e.g., Dashboard, Add Record, History) to the README layout — ready for upload once you take simulator screenshots?







