class ApiEndpoints {
  ApiEndpoints._();

  static const String auth = '/auth';
  static const String login = '$auth/login';
  static const String register = '$auth/register';
  static const String logout = '$auth/logout';
  static const String refreshToken = '$auth/refresh';

  static const String wallpapers = '/wallpapers';
  static const String wallpapersFeatured = '$wallpapers/featured';
  static const String wallpapersTrending = '$wallpapers/trending';
  static const String wallpapersRecent = '$wallpapers/recent';
  static String wallpaperDetail(String id) => '$wallpapers/$id';
  static String wallpaperDownload(String id) => '$wallpapers/$id/download';

  static const String categories = '/categories';
  static String categoryWallpapers(String categoryId) => '$categories/$categoryId/wallpapers';

  static const String search = '/search';
  static String searchWallpapers(String query) => '$search?q=$query';

  static const String users = '/users';
  static const String userFavorites = '$users/favorites';
  static const String userDownloads = '$users/downloads';
}
