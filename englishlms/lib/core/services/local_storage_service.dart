import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String _tokenKey = "token";
  static const String _levelKey = "selected_level";
  static const String _profileKey = "user_profile";
  static const String _levelDataPrefix = "cached_level_";
  static const String _lastAdDateKey = "last_ad_date";

  // =========================================================
  // TOKEN
  // =========================================================

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }

  // =========================================================
  // LEVEL
  // =========================================================

  static Future<void> saveLevel(String level) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_levelKey, level);
  }

  static Future<String?> getLevel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_levelKey);
  }

  // =========================================================
  // LEVEL DATA CACHING
  // =========================================================

  static Future<void> saveLevelData(String levelName, String jsonData) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("$_levelDataPrefix$levelName", jsonData);
    await prefs.setInt(
      "${_levelDataPrefix}${levelName}_time",
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  static Future<String?> getCachedLevelData(String levelName) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString("$_levelDataPrefix$levelName");
  }

  static Future<bool> isCacheValid(
    String levelName, {
    Duration expiry = const Duration(hours: 24),
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final timestamp = prefs.getInt("${_levelDataPrefix}${levelName}_time");
    if (timestamp == null) return false;

    final cacheTime = DateTime.fromMillisecondsSinceEpoch(timestamp);
    return DateTime.now().difference(cacheTime) < expiry;
  }

  // =========================================================
  // USER PROFILE
  // =========================================================

  static Future<void> saveProfile({
    required String name,
    required String email,
    String? avatar,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final profile = {"name": name, "email": email, "avatar": avatar};

    await prefs.setString(_profileKey, jsonEncode(profile));
  }

  static Future<void> saveUserModel(Map<String, dynamic> userJson) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_profileKey, jsonEncode(userJson));
  }

  static Future<Map<String, dynamic>?> getUserModel() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_profileKey);
    if (data == null) return null;
    return jsonDecode(data);
  }

  static Future<Map<String, dynamic>?> getProfile() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_profileKey);
    if (data == null) return null;
    return jsonDecode(data);
  }

  static Future<void> clearProfile() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_profileKey);
  }

  // =========================================================
  // CURRENT DAY PER LEVEL
  // =========================================================

  static Future<void> saveCurrentDay(int levelId, int dayId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt("current_day_level_$levelId", dayId);
  }

  static Future<int> getCurrentDay(int levelId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt("current_day_level_$levelId") ?? 1;
  }

  // =========================================================
  // COMPLETED LESSONS PER LEVEL
  // =========================================================

  static Future<Set<String>> getCompletedLessons(int levelId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'completed_lessons_level_$levelId';
    final list = prefs.getStringList(key) ?? [];
    return list.toSet();
  }

  static Future<void> markLessonCompleted(int levelId, String lessonId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'completed_lessons_level_$levelId';
    final list = prefs.getStringList(key) ?? [];

    if (!list.contains(lessonId)) {
      list.add(lessonId);
      await prefs.setStringList(key, list);
    }
  }

  // =========================================================
  // COMPLETED DAYS
  // =========================================================

  static Future<void> markDayCompleted(int levelId, int dayId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'completed_days_level_$levelId';
    final list = prefs.getStringList(key) ?? [];

    if (!list.contains(dayId.toString())) {
      list.add(dayId.toString());
      await prefs.setStringList(key, list);
    }
  }

  static Future<Set<int>> getCompletedDays(int levelId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'completed_days_level_$levelId';
    final list = prefs.getStringList(key) ?? [];
    return list.map((e) => int.parse(e)).toSet();
  }

  // =========================================================
  // TEST COMPLETION PER DAY
  // =========================================================

  static Future<void> markTestCompleted(int levelId, int dayId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("test_completed_level_${levelId}_day_$dayId", true);
  }

  static Future<bool> isTestCompleted(int levelId, int dayId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("test_completed_level_${levelId}_day_$dayId") ?? false;
  }

  // =========================================================
  // RESET LEVEL PROGRESS
  // =========================================================

  static Future<void> resetLevelProgress(int levelId) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.remove('completed_lessons_level_$levelId');
    await prefs.remove('completed_days_level_$levelId');
    await prefs.remove('current_day_level_$levelId');
  }

  // =========================================================
  // CLEAR ALL USER DATA (LOGOUT)
  // =========================================================

  static Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }

  // =========================================================
  // ADVERTISEMENT TRACKING
  // =========================================================

  static Future<void> saveLastAdDate(String date) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_lastAdDateKey, date);
  }

  static Future<String?> getLastAdDate() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_lastAdDateKey);
  }
}
