Currency Rate Calculator

A Flutter app built with BLoC architecture, Firebase authentication, and a responsive UI.
It converts currencies using a REST API, supports offline caching, and shows a simple 5-day trend (mocked).

Setup Instructions
1️Requirements

Flutter: >= 3.19.0

Dart: >= 3.3.0

Firebase Project with Email/Password Authentication enabled



2️Firebase Setup

Create a Firebase project in the Firebase Console.

Enable Email/Password Authentication.

Download Firebase config files:

google-services.json → android/app/

GoogleService-Info.plist → ios/Runner/

Add firebase_core and firebase_auth dependencies (already included in pubspec.yaml).

Run:

flutter pub get



3️Running the App

Real API Mode

Update the API credentials and run:

flutter run --dart-define=BASE_URL=https://api.exconvert.com --dart-define=ACCESS_KEY=270ca084-96a82de7-ae4aff0f-60b941d9

 Ensure internet connectivity.

Architecture
+-------------------+         +-----------------+
|    Presentation   | <-----> |     BLoC        |
| (UI Widgets)      |         | (State Mgmt)    |
+-------------------+         +-----------------+
           |                           |
           v                           v
+-------------------+         +-----------------+
|  Repository       | <-----> |   Data Sources  |
| (Business Logic)  |         | (API)   |
+-------------------+         +-----------------+

Folder Structure
lib/
│
├── core/               # Common utils, constants, router
├── features/
│   ├── auth/           # Authentication (Login/Signup + Bloc)
│   └── home/           # Currency Conversion + Bloc           
├── main.dart           



Features

Firebase Authentication (Email/Password)

Currency conversion with API 

Animated splash & transitions

Shimmer loading states

BLoC for clean state management
