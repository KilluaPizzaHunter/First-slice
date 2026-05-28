import 'package:shared_preferences/shared_preferences.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../config/constants/app_constants.dart';

class LocalStorage {
  late final SharedPreferences _prefs;
  late final Box<dynamic> _userBox;
  late final Box<dynamic> _settingsBox;
  late final Box<dynamic> _cacheBox;
  late final Box<dynamic> _favoritesBox;

  Future<void> initialize() async {
    await Hive.initFlutter();
    
    _userBox = await Hive.openBox(AppConstants.userBox);
    _settingsBox = await Hive.openBox(AppConstants.settingsBox);
    _cacheBox = await Hive.openBox(AppConstants.cacheBox);
    _favoritesBox = await Hive.openBox(AppConstants.favoritesBox);
    
    _prefs = await SharedPreferences.getInstance();
  }

  // SharedPreferences methods
  Future<bool> setString(String key, String value) async {
    return await _prefs.setString(key, value);
  }

  String? getString(String key) {
    return _prefs.getString(key);
  }

  Future<bool> setBool(String key, bool value) async {
    return await _prefs.setBool(key, value);
  }

  bool? getBool(String key) {
    return _prefs.getBool(key);
  }

  Future<bool> setInt(String key, int value) async {
    return await _prefs.setInt(key, value);
  }

  int? getInt(String key) {
    return _prefs.getInt(key);
  }

  Future<bool> remove(String key) async {
    return await _prefs.remove(key);
  }

  Future<bool> clear() async {
    return await _prefs.clear();
  }

  // Hive methods
  Future<void> putToUserBox(String key, dynamic value) async {
    await _userBox.put(key, value);
  }

  dynamic getFromUserBox(String key) {
    return _userBox.get(key);
  }

  Future<void> putToSettingsBox(String key, dynamic value) async {
    await _settingsBox.put(key, value);
  }

  dynamic getFromSettingsBox(String key) {
    return _settingsBox.get(key);
  }

  Future<void> putToCacheBox(String key, dynamic value) async {
    await _cacheBox.put(key, value);
  }

  dynamic getFromCacheBox(String key) {
    return _cacheBox.get(key);
  }

  Future<void> addToFavorites(String id, dynamic data) async {
    await _favoritesBox.put(id, data);
  }

  Future<void> removeFromFavorites(String id) async {
    await _favoritesBox.delete(id);
  }

  bool isFavorite(String id) {
    return _favoritesBox.containsKey(id);
  }

  Map<dynamic, dynamic> getAllFavorites() {
    return _favoritesBox.toMap();
  }

  Future<void> clearCache() async {
    await _cacheBox.clear();
  }

  Future<void> close() async {
    await _userBox.close();
    await _settingsBox.close();
    await _cacheBox.close();
    await _favoritesBox.close();
  }
}
