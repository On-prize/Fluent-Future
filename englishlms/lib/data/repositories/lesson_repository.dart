import 'dart:convert';
import '../../core/services/api_service.dart';
import '../../core/services/local_storage_service.dart';
import '../models/lesson_model.dart';

class LessonRepository {
  Future<List<String>> getLevels() async {
    final token = await LocalStorageService.getToken();
    if (token == null) return [];

    final response = await ApiService.getLevels(token);
    if (response['status'] == 'success') {
      return List<String>.from(response['data'] ?? []);
    }
    return [];
  }

  Future<List<DayModel>> getLevelData(String levelName) async {
    final token = await LocalStorageService.getToken();
    if (token == null) {
      print("REPO ERROR: No token found in LocalStorageService");
      return [];
    }

    // 1. Try to load from cache first for instant UI response
    final cachedData = await LocalStorageService.getCachedLevelData(levelName);
    if (cachedData != null) {
      try {
        final jsonData = jsonDecode(cachedData);
        final List days = jsonData['days'] as List? ?? [];
        print(
          "REPO: Loading level '$levelName' from CACHE (${days.length} days)",
        );

        // Return cached data immediately
        final cachedModels = days.map((d) => DayModel.fromJson(d)).toList();

        // Check if cache is old (> 1 hour) to trigger a background refresh
        final isCacheOld = !await LocalStorageService.isCacheValid(
          levelName,
          expiry: const Duration(hours: 1),
        );

        if (isCacheOld) {
          print("REPO: Cache is old, triggering background refresh...");
          _refreshCache(token, levelName);
        }

        return cachedModels;
      } catch (e) {
        print("REPO WARNING: Error parsing cached data: $e");
      }
    }

    // 2. Fetch from network if no cache or error
    print("REPO: Fetching level '$levelName' from NETWORK...");
    return await _refreshCache(token, levelName);
  }

  Future<List<DayModel>> _refreshCache(String token, String levelName) async {
    try {
      var response = await ApiService.getLevelData(token, levelName);

      // Fallback: If error and has spaces, try hyphen-separated slug
      if (response['status'] == 'error' && levelName.contains(' ')) {
        final slug = levelName.toLowerCase().replaceAll(' ', '-');
        response = await ApiService.getLevelData(token, slug);
      }

      if (response['status'] == 'success' && response['data'] != null) {
        final jsonData = response['data'];

        // Save to local storage for next time
        await LocalStorageService.saveLevelData(
          levelName,
          jsonEncode(jsonData),
        );

        final List days = jsonData['days'] as List? ?? [];
        return days.map((d) => DayModel.fromJson(d)).toList();
      } else {
        print(
          "REPO ERROR: API response unsuccessful: ${response['message'] ?? 'No message'}",
        );
      }
    } catch (e) {
      print("REPO ERROR: Exception during _refreshCache: $e");
    }
    return [];
  }

  Future<bool> syncProgress({
    required String levelName,
    required int day,
    required bool isCompleted,
    int? score,
  }) async {
    final token = await LocalStorageService.getToken();
    if (token == null) return false;

    final response = await ApiService.updateProgress(
      token: token,
      levelName: levelName,
      day: day,
      isCompleted: isCompleted,
      score: score,
    );
    return response['status'] == 'success';
  }
}
