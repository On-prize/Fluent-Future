import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://fluentfuture.online/api";

  static Future<Map<String, dynamic>> login(
    String email,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"email": email, "password": password}),
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> getPlans(String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/plans"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> register(
    String name,
    String email,
    String password,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/register"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"name": name, "email": email, "password": password}),
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> getProfile(String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/profile"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> getLevels(String token) async {
    final url = "$baseUrl/levels";
    print("API REQUEST: GET $url");
    print("API AUTH: Bearer ${token.substring(0, 5)}...");

    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    print("API RESPONSE STATUS: ${response.statusCode}");
    print("API RESPONSE BODY: ${response.body}");

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> getLevelData(
    String token,
    String levelName,
  ) async {
    final encodedLevel = Uri.encodeComponent(levelName);
    final url = "$baseUrl/levels/$encodedLevel";
    print("API REQUEST: GET $url");
    print("API AUTH: Bearer ${token.substring(0, 5)}...");

    final response = await http.get(
      Uri.parse(url),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    print("API RESPONSE STATUS: ${response.statusCode}");
    print("API RESPONSE BODY: ${response.body}");

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> updateProgress({
    required String token,
    required String levelName,
    required int day,
    required bool isCompleted,
    int? score,
  }) async {
    final response = await http.post(
      Uri.parse("$baseUrl/progress"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({
        "level_name": levelName,
        "day": day,
        "is_completed": isCompleted,
        "score": score,
      }),
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> getProgress(String token) async {
    final response = await http.get(
      Uri.parse("$baseUrl/progress"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> upgradePlan(
    String token,
    int planId,
  ) async {
    final response = await http.post(
      Uri.parse("$baseUrl/plans/upgrade"),
      headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $token",
      },
      body: jsonEncode({"subscription_plan_id": planId}),
    );

    return jsonDecode(response.body);
  }
}
