import 'dart:convert';

import 'package:dermosense_demo/auth.dart';
import 'package:dermosense_demo/google_login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

class FakeGoogleLogin implements GoogleLoginProvider {
  final GoogleLoginCredentials? credentials;
  FakeGoogleLogin(this.credentials);
  @override
  bool get isConfigured => true;
  @override
  Future<GoogleLoginCredentials?> authenticate() async => credentials;
}

const credentials = GoogleLoginCredentials(
  idToken: 'header.payload.signature',
  email: 'test@example.com',
);
const serverSession = {
  'token': 'application-session',
  'user': {
    'id': '42',
    'email': 'test@example.com',
    'displayName': 'Saved profile',
  },
};

void main() {
  test(
    'Google API sends the ID token, then parses the server-owned identity',
    () async {
      final client = MockClient((request) async {
        expect(request.url.path, '/auth/google');
        expect(jsonDecode(request.body), {'idToken': credentials.idToken});
        return http.Response(jsonEncode(serverSession), 200);
      });
      final session = await AuthApi(client: client).google(credentials.idToken);
      expect(session.userId, '42');
      expect(session.displayName, 'Saved profile');
      client.close();
    },
  );

  test(
    'Existing-account link responses preserve their typed error code',
    () async {
      final client = MockClient((request) async {
        expect(jsonDecode(request.body)['password'], 'ExistingPassword-123');
        return http.Response(
          jsonEncode({
            'message': 'Verify your existing password',
            'code': 'GOOGLE_ACCOUNT_LINK_REQUIRED',
          }),
          409,
        );
      });
      await expectLater(
        AuthApi(client: client)
            .google(credentials.idToken, password: 'ExistingPassword-123'),
        throwsA(
          isA<AuthException>().having(
            (error) => error.code,
            'code',
            'GOOGLE_ACCOUNT_LINK_REQUIRED',
          ),
        ),
      );
      client.close();
    },
  );

  testWidgets(
    'Canceling the Google picker leaves the login form usable without calling the server',
    (tester) async {
      final client = MockClient(
        (_) async => fail('Canceled sign-in must not call the API'),
      );
      await tester.pumpWidget(
        MaterialApp(
          home: AuthPage(
            api: AuthApi(client: client),
            googleLogin: FakeGoogleLogin(null),
          ),
        ),
      );
      await tester.tap(find.text('Google ile devam et'));
      await tester.pumpAndSettle();
      expect(find.text('Google ile devam et'), findsOneWidget);
      expect(find.byType(TextFormField), findsNWidgets(2));
      expect(tester.takeException(), isNull);
      client.close();
    },
  );

  testWidgets(
    'Linking an existing account requires its password and returns the same server account',
    (tester) async {
      var requests = 0;
      AuthSession? signedIn;
      final client = MockClient((request) async {
        requests++;
        final body = jsonDecode(request.body) as Map;
        expect(body['idToken'], credentials.idToken);
        if (requests == 1) {
          expect(body.containsKey('password'), isFalse);
          return http.Response(
            jsonEncode({
              'message': 'Mevcut hesabının şifresini doğrula.',
              'code': 'GOOGLE_ACCOUNT_LINK_REQUIRED',
            }),
            409,
          );
        }
        expect(body['password'], 'ExistingPassword-123');
        return http.Response(jsonEncode(serverSession), 200);
      });
      await tester.pumpWidget(
        MaterialApp(
          home: Builder(
            builder: (context) => TextButton(
              onPressed: () async {
                signedIn = await Navigator.of(context).push<AuthSession>(
                  MaterialPageRoute(
                    builder: (_) => AuthPage(
                      api: AuthApi(client: client),
                      googleLogin: FakeGoogleLogin(credentials),
                    ),
                  ),
                );
              },
              child: const Text('Open login'),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Open login'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Google ile devam et'));
      await tester.pumpAndSettle();
      expect(find.text('Hesabımı Google’a bağla'), findsOneWidget);
      expect(signedIn, isNull);
      await tester.enterText(
        find.byType(TextFormField).last,
        'ExistingPassword-123',
      );
      await tester.ensureVisible(find.text('Hesabımı Google’a bağla'));
      await tester.tap(find.text('Hesabımı Google’a bağla'));
      await tester.pumpAndSettle();
      expect(requests, 2);
      expect(signedIn?.userId, '42');
      expect(tester.takeException(), isNull);
      client.close();
    },
  );
}
