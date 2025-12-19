import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import 'logger.dart';

class ExceptionHandler {
  static void handleException(
    BuildContext context,
    Object exception, [
    StackTrace? stackTrace,
  ]) {
    AppLogger.error('Exception caught', exception, stackTrace);

    String errorMessage = AppConstants.genericErrorMessage;

    if (exception is FirebaseAuthException) {
      errorMessage = _getFirebaseAuthErrorMessage(exception.code);
    } else if (exception is FirebaseException) {
      errorMessage = _getFirebaseErrorMessage(exception.code);
    } else if (exception is SocketException) {
      errorMessage = AppConstants.networkErrorMessage;
    } else {
      errorMessage = exception.toString();
    }

    _showErrorSnackBar(context, errorMessage);
  }

  static void showSnackBar(
    BuildContext context, {
    required String message,
    bool isError = false,
    Duration duration = const Duration(seconds: 2),
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
        duration: duration,
      ),
    );
  }

  static void _showErrorSnackBar(BuildContext context, String message) {
    showSnackBar(
      context,
      message: message,
      isError: true,
    );
  }

  static String _getFirebaseAuthErrorMessage(String code) {
    switch (code) {
      case 'user-not-found':
        return 'User not found. Please check your email.';
      case 'wrong-password':
        return 'Wrong password. Please try again.';
      case 'email-already-in-use':
        return 'Email is already in use.';
      case 'weak-password':
        return 'Password is too weak. Please use a stronger password.';
      case 'invalid-email':
        return 'Invalid email address.';
      case 'user-disabled':
        return 'User account has been disabled.';
      case 'too-many-requests':
        return 'Too many login attempts. Please try again later.';
      default:
        return AppConstants.genericErrorMessage;
    }
  }

  static String _getFirebaseErrorMessage(String code) {
    switch (code) {
      case 'permission-denied':
        return 'You do not have permission to perform this action.';
      case 'not-found':
        return 'The requested resource was not found.';
      case 'already-exists':
        return 'The resource already exists.';
      case 'network-error':
        return AppConstants.networkErrorMessage;
      default:
        return AppConstants.genericErrorMessage;
    }
  }
}

// Placeholder for Firebase exceptions
class FirebaseAuthException implements Exception {
  final String code;
  FirebaseAuthException({required this.code});
}

class FirebaseException implements Exception {
  final String code;
  FirebaseException({required this.code});
}

class SocketException implements Exception {
  final String message;
  SocketException(this.message);
}
