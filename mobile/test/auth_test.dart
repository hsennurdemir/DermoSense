import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:dermosense_demo/auth.dart';

void main() {
  test(
    'Registration posts credentials and parses server-owned account identity',
    () async {
      final client = MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.url.path, '/auth/register');
        final data = jsonDecode(request.body) as Map;
        expect(data['displayName'], 'Şennur');
        expect(data['email'], 'test@example.com');
        expect(data['password'], ' Password123 ');
        return http.Response.bytes(
          utf8.encode(
            jsonEncode({
              'token': 'abc',
              'user': {
                'id': '7',
                'email': 'test@example.com',
                'displayName': 'Şennur',
              },
            }),
          ),
          201,
        );
      });
      final session = await AuthApi(client: client)
          .register(' Şennur ', ' test@example.com ', ' Password123 ');
      expect(session.userId, '7');
      expect(session.displayName, 'Şennur');
      client.close();
    },
  );

  test('Wrong-password response preserves the server error message', () async {
    final client = MockClient(
      (_) async => http.Response.bytes(
        utf8.encode(jsonEncode({'message': 'E-posta veya şifre hatalı.'})),
        401,
      ),
    );
    await expectLater(
      AuthApi(client: client).login('test@example.com', 'WrongPassword'),
      throwsA(
        isA<AuthException>().having(
          (e) => e.message,
          'message',
          'E-posta veya şifre hatalı.',
        ),
      ),
    );
    client.close();
  });

  test(
    'Logout uses bearer header rather than exposing the token in a URL',
    () async {
      final client = MockClient((request) async {
        expect(request.headers['Authorization'], 'Bearer test-token');
        expect(request.url.query, isEmpty);
        return http.Response('{}', 200);
      });
      await AuthApi(client: client).logout(
        const AuthSession(
          token: 'test-token',
          userId: '1',
          email: 'a@example.com',
          displayName: 'A',
        ),
      );
      client.close();
    },
  );
}
