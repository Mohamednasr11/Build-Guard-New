لقد قمت بصياغة وصف كامل وواضح للمشروع باللغة الإنجليزية في قسم Overview ليوضح
فكرة التطبيق وحجم المشكلة التي يحلها (الوقاية وحماية المنازل باستخدام الذكاء
الاصطناعي)، مع تنظيم كافة الصور الـ 31 المتبقية في جداول منسقة حتى تظهر جميعها
في صفحة المشروع [1].

إليك كود ملف الـ README.md المحدّث بالكامل:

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

**BuildGuard** is an AI-powered structural safety and preventive home maintenance platform built using Flutter. 

### 🏠 The Challenge
Structural degradation—such as wall cracks, concrete spalling, moisture cavities, and rust—often goes unnoticed until it's too late. When left untreated, these minor defects can evolve into hazardous structural failures and result in highly expensive emergency repairs. Most homeowners lack the technical expertise to identify high-risk safety threats or know which trusted professional to contact.

### 🛡️ The Solution
BuildGuard bridges the gap between computer vision AI and certified civil engineering. By simply capturing a photo, homeowners get instant clarity on their building's health, professional inspection reports, and access to a trusted network of nearby certified engineers to address issues before they escalate.

### ⚡ Key Value Propositions
- **Instant AI Diagnostics:** Vision analysis that detects and classifies structural defects on the spot.
- **Preventive Risk Intelligence:** Evaluates hazard severity (Low, Medium, High) with visual highlighting to prevent catastrophic failure.
- **Seamless Service Ecosystem:** Generate professional PDF reports and book local certified structural engineers instantly.

---

# ✨ Features

### 🤖 AI Structural Inspection
- AI-powered image analysis
- Automatic detection of cracks, rust, concrete spalling, cavity, and graffiti
- Risk Score assessment (0–100) with Low / Medium / High classification
- Highlighted defect zones overlaid on the analyzed image

### 📑 Smart Reports
- Instant digital inspection report generation
- Saved historical inspection logs
- Easy filtering, sorting, and management of reports
- Clean PDF exports to share with authorities or engineers

### 👷 Verified Engineers
- Map-based location listing of verified structural engineers nearby
- Detailed engineer profiles featuring ratings, reviews, and a previous work gallery
- Real-time chat integration to consult engineers instantly

### 📅 Appointment Booking
- Interactive scheduling for home maintenance visits
- Support for urgent dispatch bookings
- Direct attachment of local AI inspection reports to booking requests
- Accurate Google Maps address integration
- Interactive real-time slot selection and live booking tracking

### 🔔 Notifications & Alerts
- Push notifications via Firebase Cloud Messaging (FCM)
- Local notification scheduling for maintenance reminders
- Real-time updates on appointment status and incoming engineer chat messages

### 🌎 Multi-language Support
- Arabic 🇪🇬
- English 🇺🇸

---

# 🚀 User Flow

```text
Capture/Upload Photo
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
 Generate PDF Report
        │
        ▼
 Find Local Engineer
        │
        ▼
 Book Appointment
        │
        ▼
 Track Maintenance

📱 Application Screens

🏠 Core App Flow

| Splash / Banner                                      | Home Screen                                   | Scan Dashboard                                |
| :--------------------------------------------------: | :-------------------------------------------: | :-------------------------------------------: |
| <img src="screenshots/Build-guard.png" width="220"/> | <img src="screenshots/Home.png" width="220"/> | <img src="screenshots/Scan.png" width="220"/> |

🤖 AI Structural Inspection & Risk Assessment

| AI Analysis Interface                                     | Low Risk Diagnostic                              | Medium Risk Diagnostic                              | High Risk Warning                                  |
| :-------------------------------------------------------: | :----------------------------------------------: | :-------------------------------------------------: | :------------------------------------------------: |
| <img src="screenshots/Analyzing _Image.png" width="220"/> | <img src="screenshots/Lowrisk.png" width="220"/> | <img src="screenshots/Mediumrisk.png" width="220"/> | <img src="screenshots/High_risk.jpg" width="220"/> |

🛠️ Maintenance & Reports Library

| Repair Steps Guide                                   | Issue Resolved                                                    | Reports Library (v1)                                    | Reports Library (v2)                                      |
| :--------------------------------------------------: | :---------------------------------------------------------------: | :-----------------------------------------------------: | :-------------------------------------------------------: |
| <img src="screenshots/RepairSteps.png" width="220"/> | <img src="screenshots/Great_Job_Issue_Resolved.png" width="220"/> | <img src="screenshots/ReportsLibrary.png" width="220"/> | <img src="screenshots/ReportsLibrary_1.png" width="220"/> |

📑 Save & Filter Results

| Filter & Sort Reports                                        | Save Diagnostic Result                                   |
| :----------------------------------------------------------: | :------------------------------------------------------: |
| <img src="screenshots/Filter_Sort_Reports.png" width="220"/> | <img src="screenshots/save_the_result.png" width="220"/> |

📅 Booking & Document Attachment

| Book Appointment (v1)                                     | Book Appointment (v2)                                    | Select Report                                                 | Attach Modal (v1)                                        | Attach Modal (v2)                                          |
| :-------------------------------------------------------: | :------------------------------------------------------: | :-----------------------------------------------------------: | :------------------------------------------------------: | :--------------------------------------------------------: |
| <img src="screenshots/Book_Appointment.png" width="160"/> | <img src="screenshots/BookAppointment.png" width="160"/> | <img src="screenshots/SelectReporttoAttach.png" width="160"/> | <img src="screenshots/Attachmentmodal.png" width="160"/> | <img src="screenshots/Attachment _modal.png" width="160"/> |

👷 Certified Engineers Network

| Providers List                                              | Provider Profile (v1)                                    | Provider Profile (v2)                                       | Previous Work Gallery                                                   |
| :---------------------------------------------------------: | :------------------------------------------------------: | :---------------------------------------------------------: | :---------------------------------------------------------------------: |
| <img src="screenshots/ProvidersistScreen.png" width="220"/> | <img src="screenshots/ProviderProfile.png" width="220"/> | <img src="screenshots/Provider_1_Profile.png" width="220"/> | <img src="screenshots/Provider_Profile_Previous_work.png" width="220"/> |

💬 Communication & Utilities

| Real-time Chat                                | System Notifications                                   | Settings                                          | Log Out                                          |
| :-------------------------------------------: | :----------------------------------------------------: | :-----------------------------------------------: | :----------------------------------------------: |
| <img src="screenshots/Chat.png" width="220"/> | <img src="screenshots/Notifications.png" width="220"/> | <img src="screenshots/Settings.png" width="220"/> | <img src="screenshots/Log_Out.png" width="220"/> |

👤 Profile & Request Tracking

| Profile Hub                                      | Personal Details                                          | My Requests                                         | Active Requests                                            | Request History                                              |
| :----------------------------------------------: | :-------------------------------------------------------: | :-------------------------------------------------: | :--------------------------------------------------------: | :----------------------------------------------------------: |
| <img src="screenshots/Profile.png" width="160"/> | <img src="screenshots/Personal_Details.png" width="160"/> | <img src="screenshots/MyRequests.png" width="160"/> | <img src="screenshots/MyRequests_Active.png" width="160"/> | <img src="screenshots/My_Requests_History.png" width="160"/> |

🛠 Tech Stack

| Category                 | Technologies                                                     |
| :----------------------- | :--------------------------------------------------------------- |
| **Framework**            | Flutter                                                          |
| **Language**             | Dart                                                             |
| **Architecture**         | Clean Architecture (Data, Domain, Presentation)                  |
| **State Management**     | flutter\_bloc, Provider                                          |
| **Networking**           | Dio, Retrofit                                                    |
| **Dependency Injection** | GetIt                                                            |
| **Backend & Auth**       | Firebase Suite (Auth, Cloud Firestore, Storage, Cloud Messaging) |
| **Maps & Location**      | Google Maps API, geolocator                                      |
| **Local Storage**        | SharedPreferences, Flutter Secure Storage                        |
| **Localization**         | easy\_localization                                               |
| **PDF Generation**       | pdf package                                                      |
| **Code Generation**      | Freezed, Freezed Annotation, Retrofit Generator                  |

👨‍💻 My Contribution

As the freelance Flutter developer, I developed this complete mobile application
from scratch.

Responsibilities

  - Architected and implemented a scalable Clean Architecture codebase.
  - Standardized reliable reactive flows utilizing BLoC State Management.
  - Structured modern UI components with dynamic localization support.
  - Fully integrated Firebase services (Authentication, Firestore Database,
    Storage, and Real-time Messaging).
  - Connected and integrated external AI-powered image analysis APIs.
  - Designed and built the service provider flow, including profile galleries,
    chat modules, and interactive maps.
  - Engineered precise PDF report generation and exportation.
  - Implemented and optimized system alerts using Firebase Cloud Messaging and
    local schedulers.
  - Patched Android exact-alarm permission configurations to secure hassle-free
    Google Play Store policy compliance.

🚀 Getting Started

# Clone the repository
git clone https://github.com/Mohamednasr11/Build-Guard-New.git

# Navigate to project directory
cd Build-Guard-New

# Retrieve dependencies
flutter pub get

# Generate local data models and API services
flutter packages pub run build_runner build --delete-conflicting-outputs

# Execute app
flutter run

📌 Future Improvements

  - Fully integrated In-App Payments (Stripe, Paymob, etc.)
  - AI-driven Predictive Home Maintenance Reminders
  - Interactive Video Consultation with Engineers
  - Automatic Dark Mode optimization
  - Support for companion wearable alert apps (Wear OS / watchOS)

📫 Contact

Mohamed Nasr Eldeen
Flutter Developer

📧 Email: [medonasr326@gmail.com]
💼 LinkedIn: LinkedIn Profile
🐙 GitHub: GitHub Profile
