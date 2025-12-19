# My Application

A cross-platform mobile application built with Flutter following Clean Architecture principles.

## Project Overview

This Flutter application provides a modern, responsive user experience across iOS and Android platforms using Firebase for backend services.

## Features

- **Authentication**: Firebase authentication with email and password
- **Clean Architecture**: Organized with Domain, Data, and Presentation layers
- **Responsive Design**: Support for various device sizes (iPhone to Android tablets)
- **Dark Mode Support**: Full Material 3 theme with light and dark variants
- **Accessibility**: Meets accessibility guidelines with 48x48pt touch targets

## Technical Stack

- **Framework**: Flutter 3.x with Dart 3.x
- **State Management**: Provider / Riverpod
- **Backend**: Firebase (Auth, Firestore, Storage)
- **Design System**: Material 3
- **Testing**: Unit & Widget Tests

## Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart          # App-wide constants
│   ├── theme/
│   │   └── app_theme.dart               # Theme configuration
│   └── utils/
│       ├── logger.dart                  # Logging utility
│       ├── validators.dart              # Input validators
│       └── exception_handler.dart        # Error handling
├── features/
│   └── auth/
│       ├── domain/
│       │   └── entities/                # Business logic entities
│       ├── data/
│       │   ├── models/                  # Data models
│       │   └── repositories/            # Data repositories
│       └── presentation/
│           ├── screens/                 # UI screens
│           ├── widgets/                 # Feature-specific widgets
│           └── providers/               # State management
├── widgets/
│   ├── custom_button.dart               # Reusable button
│   └── custom_text_field.dart           # Reusable text field
└── main.dart                            # App entry point
```

## Getting Started

### Prerequisites

- Flutter SDK >= 3.0.0
- Dart 3.x
- Firebase project setup

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd my_application
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Firebase**
   ```bash
   flutterfire configure
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## Configuration

### Firebase Setup

1. Create a Firebase project on [Firebase Console](https://console.firebase.google.com)
2. Add iOS, Android, and Web apps to your project
3. Run `flutterfire configure` to set up credentials
4. Update `lib/firebase_options.dart` with your project details

## Naming Conventions

- **Classes/Widgets**: `PascalCase` (e.g., `LoginScreen`)
- **Files/Assets**: `snake_case` (e.g., `login_screen.dart`)
- **Functions/Variables**: `camelCase` (e.g., `getUserData()`)

## Coding Standards

- Always use `const` constructors when possible
- Handle all exceptions with try-catch and show user feedback
- Never hardcode strings or API keys
- Add `Semantics` tags for accessibility
- Use a proper logging utility instead of `print()`

## Testing

Run tests with:
```bash
flutter test
```

## Build & Deployment

### iOS
```bash
flutter build ios
```

### Android
```bash
flutter build apk
flutter build appbundle
```

### Web
```bash
flutter build web
```

## Contributing

Please follow the project structure and coding standards outlined above when contributing.

## License

This project is licensed under the MIT License - see LICENSE file for details.

## Support

For issues and questions, please create an issue on the repository.
