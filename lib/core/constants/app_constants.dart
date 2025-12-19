class AppConstants {
  // App Info
  static const String appName = 'My Application';
  static const String appVersion = '1.0.0';

  // Timeout Durations
  static const Duration apiTimeout = Duration(seconds: 30);
  static const Duration shortAnimationDuration = Duration(milliseconds: 300);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 500);
  static const Duration longAnimationDuration = Duration(milliseconds: 800);

  // Validation
  static const String emailRegex = 
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 128;

  // Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userIdKey = 'user_id';
  static const String userEmailKey = 'user_email';
  static const String isDarkModeKey = 'is_dark_mode';

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String postsCollection = 'posts';
  static const String commentsCollection = 'comments';
  static const String servicesCollection = 'services';
  static const String bookingsCollection = 'bookings';
  static const String paymentsCollection = 'payments';
  static const String messagesCollection = 'messages';

  // Service Categories
  static const List<String> serviceCategories = [
    'Home Cleaning',
    'Plumbing',
    'Electrical',
    'Carpentry',
    'Painting',
    'Appliances',
    'Tutoring',
    'Other',
  ];

  // Error Messages
  static const String genericErrorMessage = 'Something went wrong. Please try again.';
  static const String networkErrorMessage = 'Network error. Please check your connection.';
  static const String invalidEmailMessage = 'Please enter a valid email address.';
  static const String shortPasswordMessage = 'Password must be at least $minPasswordLength characters.';
  static const String mismatchedPasswordMessage = 'Passwords do not match.';

  // Success Messages
  static const String loginSuccessMessage = 'Logged in successfully!';
  static const String signupSuccessMessage = 'Account created successfully!';
  static const String logoutSuccessMessage = 'Logged out successfully!';
}

class AppDimensions {
  // Padding & Margin
  static const double paddingXSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  // Border Radius
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 16.0;
  static const double radiusXLarge = 24.0;

  // Icon Sizes
  static const double iconSmall = 16.0;
  static const double iconMedium = 24.0;
  static const double iconLarge = 32.0;
  static const double iconXLarge = 48.0;

  // Touch Target Size (Accessibility - Minimum 48x48)
  static const double minTouchSize = 48.0;

  // Button Sizes
  static const double buttonHeight = 48.0;
  static const double buttonHeightSmall = 40.0;
}
