import 'dart:convert';
import 'package:http/http.dart' as http;

class SupportService {
  static const String _endpoint = 'https://formspree.io/f/abcdwxyz'; // 🔴 вставь свой

  static Future<bool> sendMessage({
    required String username,
    required String message,
  }) async {
    final response = await http.post(
      Uri.parse(_endpoint),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'username': username,
        'message': message,
      }),
    );

    return response.statusCode == 200;
  }
}
