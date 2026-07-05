<p align="center">
  <img src="screenshots/Build-guard.png" alt="BuildGuard Banner" width="100%">
</p>

<h1 align="center">🛡️ BuildGuard</h1>

<p align="center">
AI-Powered Home Structural Safety & Maintenance Platform
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white"/>
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white"/>
  <img src="https://img.shields.io/badge/Firebase-FFCA28?style=for-the-badge&logo=firebase&logoColor=black"/>
  <img src="https://img.shields.io/badge/BLoC-State%20Management-blue?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Clean-Architecture-success?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Android%20%26%20iOS-Supported-green?style=for-the-badge"/>
</p>

---

# 📖 Overview

BuildGuard is an AI-powered Flutter application that helps homeowners detect structural issues before they become dangerous or expensive.

Using AI image analysis, the app scans walls and structures, identifies visible defects, calculates a structural risk score, generates professional inspection reports, and allows users to instantly book verified repair engineers.

The goal is to make structural inspection simple, accessible, and preventive.

---

# ✨ Features

### 🤖 AI Structural Inspection

- AI-powered image analysis
- Automatic crack detection
- Rust detection
- Concrete spalling detection
- Cavity detection
- Graffiti detection
- Risk Score (0–100)
- Low / Medium / High risk classification
- Defect locations highlighted on image

---

### 📑 Smart Reports

- Generate inspection reports
- Save reports
- Browse previous reports
- Filter & Sort reports
- Export PDF reports

---

### 👷 Verified Engineers

- Browse nearby engineers
- Provider profile
- Previous work gallery
- Ratings & reviews
- Chat with engineer

---

### 📅 Appointment Booking

- Schedule maintenance visit
- Urgent booking
- Attach inspection report
- Google Maps location picker
- Live available time slots
- Booking confirmation

---

### 🔔 Notifications

- Firebase Cloud Messaging
- Local notifications
- Appointment reminders
- Status updates

---

### 🌎 Localization

- Arabic 🇪🇬
- English 🇺🇸

---

# 🚀 User Flow

```text
Take Photo
      │
      ▼
AI Analysis
      │
      ▼
Risk Assessment
      │
      ▼
Repair Recommendation
      │
      ▼
Generate Report
      │
      ▼
Find Engineer
      │
      ▼
Book Appointment
      │
      ▼
Track Request

📱 Application Screens

🏠 Home

| Splash                                               | Home                                          | Scan                                          |
| ---------------------------------------------------- | --------------------------------------------- | --------------------------------------------- |
| <img src="screenshots/Build-guard.png" width="220"/> | <img src="screenshots/Home.png" width="220"/> | <img src="screenshots/Scan.png" width="220"/> |

🤖 AI Inspection

| AI Analysis                                               | Low Risk                                         | Medium Risk                                         |
| --------------------------------------------------------- | ------------------------------------------------ | --------------------------------------------------- |
| <img src="screenshots/Analyzing _Image.png" width="220"/> | <img src="screenshots/Lowrisk.png" width="220"/> | <img src="screenshots/Mediumrisk.png" width="220"/> |

| High Risk                                          | Repair Steps                                         | Issue Resolved                                                    |
| -------------------------------------------------- | ---------------------------------------------------- | ----------------------------------------------------------------- |
| <img src="screenshots/High_risk.jpg" width="220"/> | <img src="screenshots/RepairSteps.png" width="220"/> | <img src="screenshots/Great_Job_Issue_Resolved.png" width="220"/> |

📑 Reports

| Reports Library                                         | Reports Library (Alt)                                     | Filter Reports                                               | Save Result                                              |
| ------------------------------------------------------- | --------------------------------------------------------- | ------------------------------------------------------------ | -------------------------------------------------------- |
| <img src="screenshots/ReportsLibrary.png" width="180"/> | <img src="screenshots/ReportsLibrary_1.png" width="180"/> | <img src="screenshots/Filter_Sort_Reports.png" width="180"/> | <img src="screenshots/save_the_result.png" width="180"/> |

📅 Booking

| Appointment (v1)                                          | Appointment (v2)                                         | Attach Report                                                 | Attachment Modal (v1)                                    | Attachment Modal (v2)                                      |
| --------------------------------------------------------- | -------------------------------------------------------- | ------------------------------------------------------------- | -------------------------------------------------------- | ---------------------------------------------------------- |
| <img src="screenshots/Book_Appointment.png" width="150"/> | <img src="screenshots/BookAppointment.png" width="150"/> | <img src="screenshots/SelectReporttoAttach.png" width="150"/> | <img src="screenshots/Attachmentmodal.png" width="150"/> | <img src="screenshots/Attachment _modal.png" width="150"/> |

👷 Engineers

| Providers                                                   | Provider Profile (v1)                                    | Provider Profile (v2)                                       | Previous Work                                                           |
| ----------------------------------------------------------- | -------------------------------------------------------- | ----------------------------------------------------------- | ----------------------------------------------------------------------- |
| <img src="screenshots/ProvidersistScreen.png" width="180"/> | <img src="screenshots/ProviderProfile.png" width="180"/> | <img src="screenshots/Provider_1_Profile.png" width="180"/> | <img src="screenshots/Provider_Profile_Previous_work.png" width="180"/> |

💬 Communication

| Chat                                          | Notifications                                          |
| --------------------------------------------- | ------------------------------------------------------ |
| <img src="screenshots/Chat.png" width="220"/> | <img src="screenshots/Notifications.png" width="220"/> |

👤 Profile

| Profile                                          | Personal Details                                          | Settings                                          | Log Out                                          |
| ------------------------------------------------ | --------------------------------------------------------- | ------------------------------------------------- | ------------------------------------------------ |
| <img src="screenshots/Profile.png" width="180"/> | <img src="screenshots/Personal_Details.png" width="180"/> | <img src="screenshots/Settings.png" width="180"/> | <img src="screenshots/Log_Out.png" width="180"/> |

📦 Requests

| My Requests                                         | Active                                                     | History                                                      |
| --------------------------------------------------- | ---------------------------------------------------------- | ------------------------------------------------------------ |
| <img src="screenshots/MyRequests.png" width="220"/> | <img src="screenshots/MyRequests_Active.png" width="220"/> | <img src="screenshots/My_Requests_History.png" width="220"/> |

🛠 Tech Stack

| Category             | Technologies                      |
| -------------------- | --------------------------------- |
| Framework            | Flutter                           |
| Language             | Dart                              |
| Architecture         | Clean Architecture                |
| State Management     | flutter\_bloc, Provider           |
| Networking           | Dio, Retrofit                     |
| Dependency Injection | GetIt                             |
| Backend              | Firebase                          |
| Database             | Cloud Firestore                   |
| Authentication       | Firebase Auth, Google Sign-In     |
| Notifications        | Firebase Messaging                |
| Storage              | Firebase Storage                  |
| Local Storage        | SharedPreferences, Secure Storage |
| Maps                 | Google Maps                       |
| Camera               | Camera, Image Picker              |
| AI                   | External AI API                   |
| Localization         | easy\_localization                |
| PDF                  | pdf package                       |
| Code Generation      | Freezed, Retrofit Generator       |

📂 Project Structure

lib
│
├── core
│   ├── networking
│   ├── services
│   ├── di
│   ├── widgets
│   └── utils
│
├── features
│   ├── authentication
│   ├── home
│   ├── scan
│   ├── ai_analysis
│   ├── reports
│   ├── booking
│   ├── providers
│   ├── profile
│   ├── notifications
│   └── chat
│
└── main.dart

👨‍💻 My Contribution

As the freelance Flutter developer, I developed the complete mobile application
from scratch.

Responsibilities

  - Designed scalable Clean Architecture
  - Implemented BLoC State Management
  - Built complete UI
  - Integrated Firebase Authentication
  - Integrated Cloud Firestore
  - Integrated Firebase Storage
  - Implemented Google Sign-In
  - Connected external AI image analysis API
  - Built appointment booking flow
  - Integrated Google Maps
  - Implemented provider profiles
  - Built in-app chat
  - Generated PDF inspection reports
  - Integrated Firebase Cloud Messaging
  - Implemented Local Notifications
  - Added Arabic & English localization
  - Optimized app performance
  - Fixed Android exact-alarm permission policy for Google Play compliance

🚀 Getting Started

git clone https://github.com/Mohamednasr11/Build-Guard-New.git

cd Build-Guard-New

flutter pub get

flutter packages pub run build_runner build --delete-conflicting-outputs

flutter run

📌 Future Improvements

  - Online Payments
  - Voice Assistant
  - AI Predictive Maintenance
  - Video Consultation
  - Dark Mode
  - Wear OS Support

📫 Contact

Mohamed Nasr Eldeen

Flutter Developer

📧 Email: YOUR_EMAIL

💼 LinkedIn

https://www.linkedin.com/in/mohamed-nasr-eldeen-3057b8240/

🐙 GitHub

https://github.com/Mohamednasr11

⭐ If you found this project interesting, consider giving it a star.
