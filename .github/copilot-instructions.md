# GitHub Copilot Instructions: Cross-Platform Mobile Development

## 1. Project Context
- **Framework:** Flutter (Standard for iOS/Android).
- **State Management:** Provider/Riverpod (Change based on your preference).
- **Backend:** Firebase (Auth, Firestore, Storage).
- **Architecture:** Clean Architecture (Domain, Data, and Presentation layers).

## 2. Technical Standards
- **Language:** Strictly Dart 3.x with Null Safety.
- **Project Structure:** - `lib/core`: Common utilities, constants, and themes.
    - `lib/features`: Organized by feature name (e.g., `lib/features/auth`).
    - `lib/widgets`: Shared UI components.
- **Naming Rules:**
    - Classes/Widgets: `PascalCase` (e.g., `LoginScreen`).
    - Files/Assets: `snake_case` (e.g., `user_profile.dart`).
    - Functions/Variables: `camelCase` (e.g., `getUserData()`).

## 3. UI & UX Guidelines (Native Feel)
- **Responsive Layouts:** Use `LayoutBuilder` and `MediaQuery` to ensure the app works on iPhone 13 Mini, iPhone 16 Pro Max, and Android tablets.
- **Design System:** - Use **Material 3** widgets for Android.
    - Use **Cupertino** icons/pickers for iOS where appropriate.
- **Accessibility:** - Minimum touch target size: 48x48 pixels.
    - Ensure `Semantics` tags are added for screen readers.
    - Support Dark and Light modes using `ThemeData`.

## 4. Coding "Dos" and "Don'ts"
- **DO:** Use `const` constructors whenever possible for better performance.
- **DO:** Handle all exceptions with `try-catch` and show a `SnackBar` to the user.
- **DON'T:** Ever hardcode strings; always use a localization file or a constant.
- **DON'T:** Hardcode API keys or Firebase secrets in the code.
- **DON'T:** Use `print()` statements in production; use a proper logging utility.

## 5. Interaction Instructions
- **Response Style:** Be direct and concise. Provide the full code block for the requested widget/function.
- **Refactoring:** If I ask to "clean up" code, look for repeated logic and suggest a shared widget or a helper function.
- **Testing:** When writing logic, always suggest a corresponding Unit Test or Widget Test.