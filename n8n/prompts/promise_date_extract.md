Extract payment promise intent and date from a customer's WhatsApp reply.
Timezone: Asia/Kolkata (IST).
Example: "Repu morning istha anna" -> `intent: "promise_to_pay"`, `promiseOffsetDays: 1`, `confidence: 0.95`.
If customer says "STOP" -> `intent: "opt_out"`, `confidence: 1.0`.
If unclear -> `intent: "ambiguous"`, `confidence: 0.4`.

Return ONLY valid JSON: `{"intent": string, "promiseOffsetDays": number|null, "confidence": number}`.
