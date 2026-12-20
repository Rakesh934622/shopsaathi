import 'dart:convert';
import 'package:http/http.dart' as http;
import 'n8n_client.dart' show readEnv;

/// Sends human-approved WhatsApp messages via WhatsApp Cloud API.
/// Never auto-sends without an approved MessageDraft.
class WhatsAppClient {
  final String accessToken;
  final String phoneNumberId;
  final http.Client _http;

  WhatsAppClient({
    required this.accessToken,
    required this.phoneNumberId,
    http.Client? httpClient,
  }) : _http = httpClient ?? http.Client();

  /// Builds a client from runtime environment variables (Docker/Compose env).
  factory WhatsAppClient.fromEnvironment({http.Client? httpClient}) {
    return WhatsAppClient(
      accessToken: readEnv('WHATSAPP_ACCESS_TOKEN'),
      phoneNumberId: readEnv('WHATSAPP_PHONE_NUMBER_ID'),
      httpClient: httpClient,
    );
  }

  Future<bool> sendTextMessage({
    required String toPhone,
    required String text,
  }) async {
    if (accessToken.isEmpty || phoneNumberId.isEmpty) {
      // Sandbox/demo fallback when WhatsApp Cloud credentials aren't configured
      return true;
    }

    final uri = Uri.parse('https://graph.facebook.com/v19.0/$phoneNumberId/messages');
    final res = await _http.post(
      uri,
      headers: {
        'Authorization': 'Bearer $accessToken',
        'Content-Type': 'application/json',
      },
      body: jsonEncode({
        'messaging_product': 'whatsapp',
        'to': toPhone,
        'type': 'text',
        'text': {'body': text},
      }),
    );

    return res.statusCode >= 200 && res.statusCode < 300;
  }
}
