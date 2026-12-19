import 'dart:convert';
import 'package:http/http.dart' as http;

class N8nService {
  /// Production Webhook URL from n8n Cloud.
  static String webhookUrl =
      'https://rakesh005.app.n8n.cloud/webhook/shopsaathi';

  /// Allows injecting a custom HTTP client for unit tests.
  static http.Client? testClient;

  /// Sends an action payload to the live ShopSaathi n8n webhook.
  /// Supported actions: 'chat_order', 'approve_restock', 'send_reminder'.
  static Future<Map<String, dynamic>> sendAction({
    required String action,
    required Map<String, dynamic> payload,
    Duration timeout = const Duration(seconds: 20),
  }) async {
    final client = testClient ?? http.Client();
    final shouldClose = testClient == null;
    try {
      final response = await client
          .post(
            Uri.parse(webhookUrl),
            headers: const {'Content-Type': 'application/json'},
            body: jsonEncode({
              'action': action,
              'timestamp': DateTime.now().toIso8601String(),
              ...payload,
            }),
          )
          .timeout(timeout);

      if (response.statusCode == 200) {
        final rawBody = response.body.trim();
        if (rawBody.isEmpty) {
          return {'status': 'ok'};
        }
        final decoded = jsonDecode(rawBody);
        if (decoded is Map<String, dynamic>) {
          return decoded;
        }
        return {'status': 'ok', 'data': decoded};
      } else {
        return {
          'status': 'error',
          'http_status': response.statusCode,
          'message':
              'Server returned HTTP ${response.statusCode}. Tap to retry.',
          'retry_allowed': true,
        };
      }
    } catch (e) {
      return {
        'status': 'error',
        'message':
            'Could not reach ShopSaathi automation. Check internet and retry.',
        'retry_allowed': true,
      };
    } finally {
      if (shouldClose) {
        client.close();
      }
    }
  }
}
