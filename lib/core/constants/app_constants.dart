class AppConstants {
  // App Info
  static const String appName = 'Virtual Try-On';
  static const String appVersion = '1.0.0';
  static const String appBuild = '1';

  // API Constants
  static const String baseApiUrl = 'https://api.virtualtry-on.com';
  static const String virtualTryOnEndpoint = '/v1/try-on';
  static const String uploadImageEndpoint = '/v1/upload';

  // Firestore Collections
  static const String usersCollection = 'users';
  static const String tryOnHistoryCollection = 'try_on_history';
  static const String garmentsCollection = 'garments';
  static const String subscriptionsCollection = 'subscriptions';

  // Firestore Storage
  static const String profileImagesPath = 'profile_images/';
  static const String tryOnImagesPath = 'try_on_images/';
  static const String garmentImagesPath = 'garment_images/';

  // Subscription Plans
  static const String freePlan = 'free';
  static const String premiumPlan = 'premium';

  // Free Plan Limits
  static const int freeTriesPerDay = 5;
  static const int freeStorageGB = 1;

  // Premium Plan Features
  static const int premiumTriesPerDay = 999;
  static const int premiumStorageGB = 100;
  static const bool premiumHDDownloads = true;
  static const bool premiumFasterProcessing = true;

  // Image Constraints
  static const int maxImageSize = 10 * 1024 * 1024; // 10 MB
  static const double maxImageDimension = 2048;
  static const double minImageDimension = 512;

  // Processing Timeouts
  static const Duration uploadTimeout = Duration(minutes: 5);
  static const Duration processingTimeout = Duration(minutes: 10);

  // UI Constants
  static const double defaultPadding = 24.0;
  static const double defaultRadius = 12.0;
  static const double defaultBorderWidth = 1.5;

  // Animation Durations
  static const Duration shortAnimationDuration = Duration(milliseconds: 300);
  static const Duration mediumAnimationDuration = Duration(milliseconds: 500);
  static const Duration longAnimationDuration = Duration(milliseconds: 800);

  // Garment Categories
  static const List<String> garmentCategories = [
    'Varsity Jackets',
    'Hoodies',
    'T-Shirts',
    'Leather Jackets',
    'Shirts',
    'Streetwear',
  ];
}

class ApiEndpoints {
  static const String baseUrl = 'https://api.virtualtry-on.com';

  // Auth Endpoints
  static const String register = '$baseUrl/auth/register';
  static const String login = '$baseUrl/auth/login';
  static const String refreshToken = '$baseUrl/auth/refresh';

  // Virtual Try-On Endpoints
  static const String generateTryOn = '$baseUrl/v1/try-on/generate';
  static const String uploadImage = '$baseUrl/v1/images/upload';

  // User Endpoints
  static const String getUserProfile = '$baseUrl/v1/user/profile';
  static const String updateUserProfile = '$baseUrl/v1/user/profile/update';

  // History Endpoints
  static const String getUserHistory = '$baseUrl/v1/history';
  static const String deleteHistoryItem = '$baseUrl/v1/history';
}

class ErrorMessages {
  static const String noInternet = 'No internet connection. Please check your network.';
  static const String serverError = 'Server error. Please try again later.';
  static const String invalidEmail = 'Invalid email address.';
  static const String passwordTooShort = 'Password must be at least 6 characters.';
  static const String passwordMismatch = 'Passwords do not match.';
  static const String emailAlreadyExists = 'This email is already registered.';
  static const String userNotFound = 'User not found.';
  static const String incorrectPassword = 'Incorrect password.';
  static const String fileTooLarge = 'File size exceeds 10 MB limit.';
  static const String invalidImageDimensions = 'Image dimensions must be between 512 and 2048 pixels.';
  static const String tryOnFailed = 'Virtual try-on generation failed. Please try again.';
  static const String uploadFailed = 'Image upload failed. Please try again.';
  static const String unknownError = 'An unknown error occurred. Please try again.';
}

class SuccessMessages {
  static const String registrationSuccessful = 'Registration successful. Welcome aboard!';
  static const String loginSuccessful = 'Login successful. Welcome back!';
  static const String passwordResetSent = 'Password reset link sent to your email.';
  static const String profileUpdated = 'Profile updated successfully.';
  static const String tryOnSaved = 'Try-on saved to history.';
  static const String imageBrokenDeleted = 'Try-on deleted successfully.';
  static const String imageDownloaded = 'Image downloaded successfully.';
}
