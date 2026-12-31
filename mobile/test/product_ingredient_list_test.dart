import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:dermosense_demo/auth.dart';
import 'package:dermosense_demo/community.dart';
import 'package:dermosense_demo/product_ingredient_list.dart';

const owner = AuthSession(
  token: 'TEST_TOKEN',
  userId: '1',
  email: 'test@example.com',
  displayName: 'Test',
);
http.Response reactionResponse() => http.Response.bytes(
  utf8.encode(
    jsonEncode({
      'reactions': [
        {'ingredientName': 'Parfum', 'type': 'reported_sensitivity'},
      ],
    }),
  ),
  200,
);

void main() {
  testWidgets(
    'Only an explicitly reported exact ingredient gets underline and a label',
    (tester) async {
      final client = MockClient((request) async {
        expect(request.url.path, '/me/ingredient-reactions');
        expect(request.headers['Authorization'], 'Bearer TEST_TOKEN');
        return reactionResponse();
      });
      addTearDown(client.close);
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: ProductIngredientList(
              ingredients: const ['Aqua', 'Parfum', 'Parfum Extract'],
              api: CommunityApi(client: client),
              session: owner,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(
        tester.widget<Text>(find.text('Parfum')).style?.decoration,
        TextDecoration.underline,
      );
      expect(
        tester.widget<Text>(find.text('Aqua')).style?.decoration,
        isNot(TextDecoration.underline),
      );
      expect(
        tester.widget<Text>(find.text('Parfum Extract')).style?.decoration,
        isNot(TextDecoration.underline),
      );
      expect(find.text('Parfum — Hassasiyet bildirimin'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'A late response from a signed out account cannot highlight guest ingredients',
    (tester) async {
      final response = Completer<http.Response>();
      final client = MockClient((_) => response.future);
      final api = CommunityApi(client: client);
      addTearDown(client.close);
      Widget screen(AuthSession? session) => MaterialApp(
        home: Scaffold(
          body: ProductIngredientList(
            ingredients: const ['Parfum'],
            api: api,
            session: session,
          ),
        ),
      );
      await tester.pumpWidget(screen(owner));
      await tester.pump();
      await tester.pumpWidget(screen(null));
      response.complete(reactionResponse());
      await tester.pumpAndSettle();
      expect(
        tester.widget<Text>(find.text('Parfum')).style?.decoration,
        isNot(TextDecoration.underline),
      );
      expect(find.text('Parfum — Hassasiyet bildirimin'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
