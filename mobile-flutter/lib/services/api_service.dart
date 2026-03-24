import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8080'; // Android emulator → localhost
  // For physical device, use your machine's IP: 'http://192.168.x.x:8080'

  // ---- Auth ---------------------------------------------------------------

  static Future<Map<String, dynamic>?> login(String username, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/auth/signin'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'password': password}),
    );
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('token', data['token']);
      await prefs.setString('username', data['username']);
      return data;
    }
    return null;
  }

  static Future<bool> register(String username, String email, String password) async {
    final res = await http.post(
      Uri.parse('$baseUrl/api/auth/signup'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'username': username, 'email': email, 'password': password}),
    );
    return res.statusCode == 200;
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('token');
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('token');
    await prefs.remove('username');
  }

  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  // ---- Authenticated requests --------------------------------------------

  static Future<Map<String, String>> _authHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  // ---- AI Identify -------------------------------------------------------

  static Future<Map<String, dynamic>?> identifyMaterial(String filePath) async {
    final token = await getToken();
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$baseUrl/api/ai/identify'),
    );
    request.headers['Authorization'] = 'Bearer ${token ?? ''}';
    request.files.add(await http.MultipartFile.fromPath('image', filePath));
    final streamed = await request.send();
    final res = await http.Response.fromStream(streamed);
    if (res.statusCode == 200) return jsonDecode(res.body);
    return null;
  }

  // ---- Contents ----------------------------------------------------------

  static Future<List<dynamic>> getContents() async {
    final headers = await _authHeaders();
    try {
      final res = await http.get(Uri.parse('$baseUrl/api/contents'), headers: headers);
      if (res.statusCode == 200) return jsonDecode(res.body);
    } catch (_) {}
    return [];
  }

  // ---- Community ---------------------------------------------------------

  static Future<List<dynamic>> getFeed() async {
    final headers = await _authHeaders();
    try {
      final res = await http.get(Uri.parse('$baseUrl/api/community/feed'), headers: headers);
      if (res.statusCode == 200) return jsonDecode(res.body);
    } catch (_) {}
    return [];
  }

  // ---- Leaderboard -------------------------------------------------------

  static Future<List<dynamic>> getLeaderboard() async {
    final headers = await _authHeaders();
    try {
      final res = await http.get(Uri.parse('$baseUrl/api/gamification/leaderboard'), headers: headers);
      if (res.statusCode == 200) return jsonDecode(res.body);
    } catch (_) {}
    return [];
  }

  // ---- Impact Report -----------------------------------------------------

  static Future<Map<String, dynamic>?> getImpactReport(double lat, double lon) async {
    final headers = await _authHeaders();
    try {
      final res = await http.get(
        Uri.parse('$baseUrl/api/location/impact-report?lat=$lat&lon=$lon'),
        headers: headers,
      );
      if (res.statusCode == 200) return jsonDecode(res.body);
    } catch (_) {}
    return null;
  }
}
