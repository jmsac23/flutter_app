import 'dart:convert';
import 'package:http/http.dart' as http;

class LoginApiService {
  static const String _baseUrl = 'https://reqres.in/api';
  final String apiKey;

  LoginApiService({required this.apiKey});

  Future<Map<String, dynamic>> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/login'),
        headers: {'Content-Type': 'application/json', 'x-api-key': apiKey},
        body: jsonEncode({'email': email, 'password': password}),
      );

      final body = jsonDecode(response.body);

      return {'statusCode': response.statusCode, 'body': body};
    } catch (e) {
      throw Exception('Failed to login: $e');
    }
  }
}
