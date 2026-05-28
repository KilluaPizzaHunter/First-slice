class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Wallpaper App';
  static const String appVersion = '1.0.0';

  // API Endpoints
  static const String baseUrl = 'https://api.wallpapers.com';
  static const String apiVersion = 'v1';

  // Firebase Collections
  static const String usersCollection = 'users';
  static const String wallpapersCollection = 'wallpapers';
  static const String categoriesCollection = 'categories';
  static const String favoritesCollection = 'favorites';
  static const String downloadsCollection = 'downloads';

  // Storage Buckets
  static const String wallpapersBucket = 'wallpapers';
  static const String thumbnailsBucket = 'thumbnails';

  // Hive Boxes
  static const String userBox = 'user_box';
  static const String settingsBox = 'settings_box';
  static const String cacheBox = 'cache_box';
  static const String favoritesBox = 'favorites_box';

  // Shared Preferences Keys
  static const String onboardingKey = 'onboarding_completed';
  static const String themeModeKey = 'theme_mode';
  static const String userIdKey = 'user_id';
  static const String authTokenKey = 'auth_token';

  // Image Quality
  static const String qualityLow = 'low';
  static const String qualityMedium = 'medium';
  static const String qualityHigh = 'high';
  static const String qualityOriginal = 'original';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 50;

  // Cache Duration
  static const Duration cacheDuration = Duration(hours: 24);
  static const Duration imageCacheDuration = Duration(days: 7);

  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Image Dimensions
  static const int thumbnailWidth = 400;
  static const int thumbnailHeight = 600;
  static const int previewWidth = 1080;
  static const int previewHeight = 1920;

  // Download Settings
  static const int maxDownloadAttempts = 3;
  static const int concurrentDownloads = 3;

  // Analytics Events
  static const String eventWallpaperView = 'wallpaper_view';
  static const String eventWallpaperDownload = 'wallpaper_download';
  static const String eventWallpaperFavorite = 'wallpaper_favorite';
  static const String eventCategorySelect = 'category_select';
  static const String eventSearch = 'search';
}
