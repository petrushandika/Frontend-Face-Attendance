# Face Attendance — Frontend (Flutter)

A modern, fast, and secure AI-powered face recognition attendance mobile application built with Flutter & Dart.

## Tech Stack
- **Framework:** [Flutter](https://flutter.dev) (v3.41.4+)
- **State Management:** [Provider](https://pub.dev/packages/provider) (InheritedWidget wrapper)
- **Routing:** [GoRouter](https://pub.dev/packages/go_router) (Declarative routing)
- **HTTP Client:** [Dio](https://pub.dev/packages/dio) (with interceptors for authentication and logging)
- **Live Camera Stream:** [Camera Plugin](https://pub.dev/packages/camera)
- **Storage:** [Flutter Secure Storage](https://pub.dev/packages/flutter_secure_storage) (for JWT access/refresh tokens)
- **Linter:** [Very Good Analysis](https://pub.dev/packages/very_good_analysis) (strict code quality rules)
- **Code Generation:** [Freezed](https://pub.dev/packages/freezed) & [JSON Serializable](https://pub.dev/packages/json_serializable)

## Project Structure
The project follows a suffix-free, clean 1-word naming convention for folders and files inside `lib/`:

```
lib/
├── config/           # Theme, constants, environment configurations (env.dart)
├── router/           # GoRouter route mapping (router.dart)
├── models/           # Generic API response and Freezed models
├── providers/        # State management (auth.dart, attend.dart, user.dart, etc.)
├── services/         # Infrastructure layers (api.dart, auth.dart, websocket.dart, camera.dart)
├── screens/          # Core screens (login.dart, attend.dart, enroll.dart, etc.)
├── widgets/          # Small, reusable widgets (feed.dart, box.dart, status.dart, etc.)
└── utils/            # Shared utilities (validators.dart, formatters.dart)
```

## Getting Started

### 1. Prerequisites
Make sure you have Flutter installed on your machine.
```bash
flutter --version
```

### 2. Fetch Dependencies
Install packages listed in `pubspec.yaml`:
```bash
flutter pub get
```

### 3. Generate Freezed Models
This project uses Freezed for immutable data classes. Run code generation:
```bash
flutter pub run build_runner build
```

### 4. Code Quality & Analysis
Run the linter to verify code cleanliness:
```bash
flutter analyze
```

### 5. Running the App
Run the app on a connected emulator or physical device:
```bash
flutter run
```
