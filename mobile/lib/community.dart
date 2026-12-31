import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import 'auth.dart';
import 'catalogue.dart';

class CommunityApi {
  final String baseUrl;
  final http.Client? client;
  CommunityApi({this.baseUrl = apiBaseUrl, this.client});

  Future<Map<String, dynamic>> request(
    String method,
    String path, {
    AuthSession? session,
    Map<String, dynamic>? body,
  }) async {
    final connection = client ?? http.Client();
    try {
      final request = http.Request(method, Uri.parse('$baseUrl$path'));
      request.headers['Content-Type'] = 'application/json';
      if (session != null) {
        request.headers['Authorization'] = 'Bearer ${session.token}';
      }
      if (body != null) request.body = jsonEncode(body);
      final response = await (() async => http.Response.fromStream(
        await connection.send(request),
      ))().timeout(const Duration(seconds: 15));
      final data =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw AuthException(
          data['message'] as String? ?? 'İşlem tamamlanamadı.',
        );
      }
      return data;
    } on TimeoutException {
      throw const AuthException(
        'Sunucu yanıt vermedi. Bağlantını kontrol edip tekrar dene.',
      );
    } on http.ClientException {
      throw const AuthException(
        'Sunucuya bağlanılamadı. Backend ve Wi-Fi bağlantısını kontrol et.',
      );
    } on FormatException {
      throw const AuthException('Sunucudan geçersiz yanıt geldi.');
    } finally {
      if (client == null) connection.close();
    }
  }
}
