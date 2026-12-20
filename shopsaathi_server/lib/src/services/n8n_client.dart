import 'dart:convert';
import 'dart:io' show Platform;
import 'package:http/http.dart' as http;

/// Reads a runtime environment variable with a compile-time define fallback.
String readEnv(String key) {
  final runtime = Platform.environment[key];
  if (runtime != null && runtime.isNotEmpty) return runtime;
  return switch (key) {
    'N8N_BASE_URL' => const String.fromEnvironment('N8N_BASE_URL'),
    'WHATSAPP_ACCESS_TOKEN' => const String.fromEnvironment('WHATSAPP_ACCESS_TOKEN'),
    'WHATSAPP_PHONE_NUMBER_ID' => const String.fromEnvironment('WHATSAPP_PHONE_NUMBER_ID'),
    _ => '',
  };
}

/// HTTP client for calling n8n AI automation webhooks (W1–W5).
/// AI only extracts intent or drafts text; Serverpod owns all arithmetic and state.
class N8nClient {
  final String baseUrl;
  final http.Client _http;

  N8nClient({String? baseUrl, http.Client? httpClient})
      : baseUrl = baseUrl ??
            (readEnv('N8N_BASE_URL').isNotEmpty
                ? readEnv('N8N_BASE_URL')
                : 'http://n8n:5678'),
        _http = httpClient ?? http.Client();

  Future<Map<String, dynamic>> postWebhook(String path, Map<String, dynamic> payload) async {
    final uri = Uri.parse('$baseUrl/webhook/$path');
    final response = await _http
        .post(
          uri,
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(payload),
        )
        .timeout(const Duration(seconds: 8));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('n8n webhook $path failed (${response.statusCode}): ${response.body}');
    }
    return jsonDecode(response.body) as Map<String, dynamic>;
  }
}
