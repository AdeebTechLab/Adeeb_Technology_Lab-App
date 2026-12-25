/// App-wide constants
abstract final class AppConstants {
  // Animation Durations
  static const Duration animationDuration = Duration(milliseconds: 1000);
  static const Duration staggerInterval = Duration(milliseconds: 100);
  static const Duration pageTransitionDuration = Duration(milliseconds: 300);
  static const Duration shimmerDuration = Duration(milliseconds: 1500);

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxRetries = 3;

  // Debounce
  static const Duration searchDebounce = Duration(milliseconds: 500);

  // Cache
  static const Duration cacheExpiry = Duration(hours: 24);
  static const int maxCacheSize = 50 * 1024 * 1024; // 50MB

  // Hero Banner
  static const double heroBannerHeight = 180.0;

  // Category Icon
  static const double categoryIconSize = 48.0;
  static const double categoryIconPadding = 16.0;

  // Video Player
  static const double videoAspectRatio = 16 / 9;

  // Image Cache
  static const int imageCacheWidth = 300;
  static const int imageCacheHeight = 300;

  // Notification Badge
  static const int maxNotificationCount = 99;
}
