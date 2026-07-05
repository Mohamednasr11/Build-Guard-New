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
📖 Overview
BuildGuard is an AI-powered structural safety and preventive home maintenance platform built using Flutter.
🏠 The Challenge
Structural degradation—such as wall cracks, concrete spalling, moisture cavities, and rust—often goes unnoticed until it's too late. When left untreated, these minor defects can evolve into hazardous structural failures and result in highly expensive emergency repairs. Most homeowners lack the technical expertise to identify high-risk safety threats or know which trusted professional to contact.
🛡️ The Solution
BuildGuard bridges the gap between computer vision AI and certified civil engineering. By simply capturing a photo, homeowners get instant clarity on their building's health, professional inspection reports, and access to a trusted network of nearby certified engineers to address issues before they escalate.
⚡ Key Value Propositions
Instant AI Diagnostics: Vision analysis that detects and classifies structural defects on the spot.
Preventive Risk Intelligence: Evaluates hazard severity (Low, Medium, High) with visual highlighting to prevent catastrophic failure.
Seamless Service Ecosystem: Generate professional PDF reports and book local certified structural engineers instantly.
✨ Features
🤖 AI Structural Inspection
AI-powered image analysis
Automatic detection of cracks, rust, concrete spalling, cavity, and graffiti
Risk Score assessment (0–100) with Low / Medium / High classification
Highlighted defect zones overlaid on the analyzed image
📑 Smart Reports
Instant digital inspection report generation
Saved historical inspection logs
Easy filtering, sorting, and management of reports
Clean PDF exports to share with authorities or engineers
👷 Verified Engineers
Map-based location listing of verified structural engineers nearby
Detailed engineer profiles featuring ratings, reviews, and a previous work gallery
Real-time chat integration to consult engineers instantly
📅 Appointment Booking
Interactive scheduling for home maintenance visits
Support for urgent dispatch bookings
Direct attachment of local AI inspection reports to booking requests
Accurate Google Maps address integration
Interactive real-time slot selection and live booking tracking
🔔 Notifications & Alerts
Push notifications via Firebase Cloud Messaging (FCM)
Local notification scheduling for maintenance reminders
Real-time updates on appointment status and incoming engineer chat messages
🌎 Multi-language Support
Arabic 🇪🇬
English 🇺🇸
🚀 User Flow
Text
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
<table align="center">
  <tr>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Build-guard.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>🚀 Splash Banner</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Home.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>🏠 Home Screen</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Scan.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>📷 Scan Dashboard</b></sub>
    </td>
  </tr>
</table>
🤖 AI Structural Inspection & Risk Assessment
<table align="center">
  <tr>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Analyzing%20_Image.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>🔍 AI Analysis</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Lowrisk.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>🟢 Low Risk</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Mediumrisk.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>🟡 Medium Risk</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/High_risk.jpg" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>🔴 High Risk</b></sub>
    </td>
  </tr>
</table>
🛠️ Maintenance & Reports Library
<table align="center">
  <tr>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/RepairSteps.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>🛠️ Repair Steps</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Great_Job_Issue_Resolved.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>✅ Issue Resolved</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/ReportsLibrary.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>📚 Reports v1</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/ReportsLibrary_1.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>📚 Reports v2</b></sub>
    </td>
  </tr>
</table>
📑 Save & Filter Results
<table align="center">
  <tr>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Filter_Sort_Reports.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>🔽 Filter & Sort</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/save_the_result.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>💾 Save Result</b></sub>
    </td>
  </tr>
</table>
📅 Booking & Document Attachment
<table align="center">
  <tr>
    <td align="center" style="padding: 10px;">
      <img src="screenshots/Book_Appointment.png" width="160" style="border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>📅 Book v1</b></sub>
    </td>
    <td align="center" style="padding: 10px;">
      <img src="screenshots/BookAppointment.png" width="160" style="border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>📅 Book v2</b></sub>
    </td>
    <td align="center" style="padding: 10px;">
      <img src="screenshots/SelectReporttoAttach.png" width="160" style="border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>📎 Select Report</b></sub>
    </td>
    <td align="center" style="padding: 10px;">
      <img src="screenshots/Attachmentmodal.png" width="160" style="border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>📎 Attach v1</b></sub>
    </td>
    <td align="center" style="padding: 10px;">
      <img src="screenshots/Attachment%20_modal.png" width="160" style="border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>📎 Attach v2</b></sub>
    </td>
  </tr>
</table>
👷 Certified Engineers Network
<table align="center">
  <tr>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/ProvidersistScreen.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>👷 Providers List</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/ProviderProfile.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>👤 Profile v1</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Provider_1_Profile.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>👤 Profile v2</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Provider_Profile_Previous_work.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>🖼️ Work Gallery</b></sub>
    </td>
  </tr>
</table>
💬 Communication & Utilities
<table align="center">
  <tr>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Chat.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>💬 Chat</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Notifications.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>🔔 Notifications</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Settings.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>⚙️ Settings</b></sub>
    </td>
    <td align="center" style="padding: 12px;">
      <img src="screenshots/Log_Out.png" width="220" style="border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>🚪 Log Out</b></sub>
    </td>
  </tr>
</table>
👤 Profile & Request Tracking
<table align="center">
  <tr>
    <td align="center" style="padding: 10px;">
      <img src="screenshots/Profile.png" width="160" style="border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>👤 Profile</b></sub>
    </td>
    <td align="center" style="padding: 10px;">
      <img src="screenshots/Personal_Details.png" width="160" style="border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>📝 Details</b></sub>
    </td>
    <td align="center" style="padding: 10px;">
      <img src="screenshots/MyRequests.png" width="160" style="border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>📋 Requests</b></sub>
    </td>
    <td align="center" style="padding: 10px;">
      <img src="screenshots/MyRequests_Active.png" width="160" style="border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>⚡ Active</b></sub>
    </td>
    <td align="center" style="padding: 10px;">
      <img src="screenshots/My_Requests_History.png" width="160" style="border-radius: 12px; box-shadow: 0 4px 16px rgba(0,0,0,0.15); transition: all 0.3s ease;"/><br/>
      <sub><b>📜 History</b></sub>
    </td>
  </tr>
</table>
🛠 Tech Stack
Table
Category	Technologies
Framework	Flutter
Language	Dart
Architecture	Clean Architecture (Data, Domain, Presentation)
State Management	flutter_bloc, Provider
Networking	Dio, Retrofit
Dependency Injection	GetIt
Backend & Auth	Firebase Suite (Auth, Cloud Firestore, Storage, Cloud Messaging)
Maps & Location	Google Maps API, geolocator
Local Storage	SharedPreferences, Flutter Secure Storage
Localization	easy_localization
PDF Generation	pdf package
Code Generation	Freezed, Freezed Annotation, Retrofit Generator
👨‍💻 My Contribution
As the freelance Flutter developer, I developed this complete mobile application from scratch.
Responsibilities
Architected and implemented a scalable Clean Architecture codebase.
Standardized reliable reactive flows utilizing BLoC State Management.
Structured modern UI components with dynamic localization support.
Fully integrated Firebase services (Authentication, Firestore Database, Storage, and Real-time Messaging).
Connected and integrated external AI-powered image analysis APIs.
Designed and built the service provider flow, including profile galleries, chat modules, and interactive maps.
Engineered precise PDF report generation and exportation.
Implemented and optimized system alerts using Firebase Cloud Messaging and local schedulers.
Patched Android exact-alarm permission configurations to secure hassle-free Google Play Store policy compliance.
🚀 Getting Started
bash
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
Fully integrated In-App Payments (Stripe, Paymob, etc.)
AI-driven Predictive Home Maintenance Reminders
Interactive Video Consultation with Engineers
Automatic Dark Mode optimization
Support for companion wearable alert apps (Wear OS / watchOS)
📫 Contact
Mohamed Nasr Eldeen
Flutter Developer
📧 Email: medonasr326@gmail.com
💼 LinkedIn: LinkedIn Profile
🐙 GitHub: GitHub Profile
