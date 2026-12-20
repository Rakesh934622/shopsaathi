import 'dart:convert';
import 'package:http/http.dart' as http;

/// Lightweight HTTP bridge to Serverpod API (/api) with graceful offline fallback.
class ServerpodClientProvider {
  final String baseUrl;
  final http.Client _http;

  ServerpodClientProvider({
    String? baseUrl,
    http.Client? httpClient,
  })  : baseUrl = baseUrl ?? const String.fromEnvironment('API_BASE_URL', defaultValue: 'http://localhost:8080'),
        _http = httpClient ?? http.Client();

  Future<Map<String, dynamic>?> postEndpoint(
    String endpoint,
    String method,
    Map<String, dynamic> body,
  ) async {
    try {
      final res = await _http
          .post(
            Uri.parse('$baseUrl/$endpoint/$method'),
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 4));
      if (res.statusCode >= 200 && res.statusCode < 300) {
        return jsonDecode(res.body) as Map<String, dynamic>;
      }
    } catch (_) {
      // Offline or backend not running; caller falls back to local queue.
    }
    return null;
  }
}
