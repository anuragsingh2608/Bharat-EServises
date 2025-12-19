import '../constants/app_constants.dart';

class Validators {
  /// Validates email format
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required.';
    }

    final regex = RegExp(AppConstants.emailRegex);
    if (!regex.hasMatch(value)) {
      return AppConstants.invalidEmailMessage;
    }

    return null;
  }

  /// Validates password strength
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required.';
    }

    if (value.length < AppConstants.minPasswordLength) {
      return AppConstants.shortPasswordMessage;
    }

    if (value.length > AppConstants.maxPasswordLength) {
      return 'Password must not exceed ${AppConstants.maxPasswordLength} characters.';
    }

    return null;
  }

  /// Validates password confirmation
  static String? validatePasswordConfirmation(
    String? value,
    String passwordValue,
  ) {
    if (value == null || value.isEmpty) {
      return 'Password confirmation is required.';
    }

    if (value != passwordValue) {
      return AppConstants.mismatchedPasswordMessage;
    }

    return null;
  }

  /// Validates username
  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Username is required.';
    }

    if (value.length < 3) {
      return 'Username must be at least 3 characters.';
    }

    if (value.length > 20) {
      return 'Username must not exceed 20 characters.';
    }

    return null;
  }

  /// Validates phone number
  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number is required.';
    }

    final phoneRegex = RegExp(r'^\+?[\d\s\-\(\)]{10,}$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Please enter a valid phone number.';
    }

    return null;
  }

  /// Validates non-empty field
  static String? validateRequired(String? value, {String fieldName = 'This field'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required.';
    }

    return null;
  }

  /// Validates minimum length
  static String? validateMinLength(
    String? value, {
    required int minLength,
    String fieldName = 'This field',
  }) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required.';
    }

    if (value.length < minLength) {
      return '$fieldName must be at least $minLength characters.';
    }

    return null;
  }

  /// Validates maximum length
  static String? validateMaxLength(
    String? value, {
    required int maxLength,
    String fieldName = 'This field',
  }) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required.';
    }

    if (value.length > maxLength) {
      return '$fieldName must not exceed $maxLength characters.';
    }

    return null;
  }
}
