import 'dart:convert';
import 'package:crypto/crypto.dart';

/// Verifies HMAC-SHA256 signatures on inbound n8n / WhatsApp webhooks.
class WebhookAuth {
  const WebhookAuth._();

  static bool verifyHmacSignature({
    required String payload,
    required String? signatureHeader,
    required String secret,
  }) {
    if (secret.isEmpty || signatureHeader == null || signatureHeader.isEmpty) {
      return false;
    }
    final expected = Hmac(sha256, utf8.encode(secret))
        .convert(utf8.encode(payload))
        .toString()
        .toLowerCase();
    final provided = signatureHeader.replaceFirst('sha256=', '').trim().toLowerCase();
    if (expected.length != provided.length) return false;
    var diff = 0;
    for (var i = 0; i < expected.length; i++) {
      diff |= expected.codeUnitAt(i) ^ provided.codeUnitAt(i);
    }
    return diff == 0;
  }
}
