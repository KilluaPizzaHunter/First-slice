import 'package:dio/dio.dart';
import '../../../core/network/dio/dio_client.dart';
import '../../../core/network/dio/api_endpoints.dart';

class ApiService {
  final DioClient _dioClient;

  ApiService(this._dioClient);

  Dio get _dio => _dioClient.dio;

  // Wallpapers
  Future<Response> getFeaturedWallpapers({int page = 1, int limit = 20}) async {
    return await _dio.get(
      ApiEndpoints.wallpapersFeatured,
      queryParameters: {'page': page, 'limit': limit},
    );
  }

  Future<Response> getTrendingWallpapers({int page = 1, int limit = 20}) async {
    return await _dio.get(
      ApiEndpoints.wallpapersTrending,
      queryParameters: {'page': page, 'limit': limit},
    );
  }

  Future<Response> getRecentWallpapers({int page = 1, int limit = 20}) async {
    return await _dio.get(
      ApiEndpoints.wallpapersRecent,
      queryParameters: {'page': page, 'limit': limit},
    );
  }

  Future<Response> getWallpaperDetail(String id) async {
    return await _dio.get(ApiEndpoints.wallpaperDetail(id));
  }

  Future<Response> searchWallpapers(String query, {int page = 1, int limit = 20}) async {
    return await _dio.get(
      ApiEndpoints.searchWallpapers(query),
      queryParameters: {'page': page, 'limit': limit},
    );
  }

  // Categories
  Future<Response> getCategories() async {
    return await _dio.get(ApiEndpoints.categories);
  }

  Future<Response> getCategoryWallpapers(String categoryId, {int page = 1, int limit = 20}) async {
    return await _dio.get(
      ApiEndpoints.categoryWallpapers(categoryId),
      queryParameters: {'page': page, 'limit': limit},
    );
  }

  // User
  Future<Response> addToFavorites(String wallpaperId) async {
    return await _dio.post(ApiEndpoints.userFavorites, data: {'wallpaperId': wallpaperId});
  }

  Future<Response> removeFromFavorites(String wallpaperId) async {
    return await _dio.delete('${ApiEndpoints.userFavorites}/$wallpaperId');
  }

  Future<Response> getFavorites({int page = 1, int limit = 20}) async {
    return await _dio.get(
      ApiEndpoints.userFavorites,
      queryParameters: {'page': page, 'limit': limit},
    );
  }

  Future<Response> recordDownload(String wallpaperId) async {
    return await _dio.post(ApiEndpoints.userDownloads, data: {'wallpaperId': wallpaperId});
  }
}
