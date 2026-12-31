import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:dermosense_demo/auth.dart';
import 'package:dermosense_demo/community.dart';
import 'package:dermosense_demo/ingredient_care.dart';

const session = AuthSession(
  token: 'TEST_ONLY_TOKEN',
  userId: '1',
  email: 'test@example.com',
  displayName: 'Test',
);
http.Response jsonResponse(Map<String, dynamic> body, [int status = 200]) =>
    http.Response.bytes(utf8.encode(jsonEncode(body)), status);

void main() {
  testWidgets(
    'Private reports show explicit type and note with authentication',
    (tester) async {
      final client = MockClient((request) async {
        expect(request.url.path, '/me/ingredient-reactions');
        expect(request.headers['Authorization'], 'Bearer TEST_ONLY_TOKEN');
        return jsonResponse({
          'reactions': [
            {
              'id': '1',
              'ingredientId': '7',
              'ingredientName': 'Parfum',
              'type': 'reported_sensitivity',
              'note': 'Yalnızca kendi notum',
              'source': 'user_report',
            },
          ],
        });
      });
      addTearDown(client.close);
      await tester.pumpWidget(
        MaterialApp(
          home: IngredientReactionsPage(
            api: CommunityApi(client: client),
            session: session,
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Parfum'), findsOneWidget);
      expect(find.textContaining('Hassasiyet bildirimim'), findsOneWidget);
      expect(find.textContaining('Yalnızca kendi notum'), findsOneWidget);
      expect(find.textContaining('Henüz içerik bildirmedin'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Comparison labels user reports separately from historical overlaps',
    (tester) async {
      tester.view.physicalSize = const Size(900, 2200);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final client = MockClient((request) async {
        expect(request.url.path, '/products/10/ingredient-signals');
        return jsonResponse({
          'ingredientListStatus': 'incomplete',
          'reportedMatches': [
            {
              'ingredientName': 'Parfum',
              'type': 'reported_allergy',
              'source': 'user_report',
            },
          ],
          'experienceMatches': [
            {
              'productName': 'Önceki ürün',
              'ingredientListStatus': 'complete',
              'source': 'negative_product_overlap',
              'ingredients': [
                {'id': '8', 'name': 'Glycerin'},
              ],
            },
          ],
          'warning': 'Eşleşme bulunmaması güvenlik garantisi değildir.',
        });
      });
      addTearDown(client.close);
      await tester.pumpWidget(
        MaterialApp(
          home: IngredientComparisonPage(
            api: CommunityApi(client: client),
            session: session,
            productId: '10',
            productName: 'Yeni ürün',
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Bildirdiğin içeriklerle eşleşenler'), findsOneWidget);
      expect(find.text('Alerji bildirimim'), findsOneWidget);
      expect(
        find.text('Olumsuz deneyimlerinle ortak içerikler'),
        findsOneWidget,
      );
      expect(find.text('Ortak içerikler: Glycerin'), findsOneWidget);
      expect(
        find.textContaining('eksik veya doğrulanmamış olabilir'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Comparison failure is not presented as no matches or a safety result',
    (tester) async {
      final client = MockClient(
        (_) async => jsonResponse({'message': 'Sunucuya ulaşılamadı.'}, 503),
      );
      addTearDown(client.close);
      await tester.pumpWidget(
        MaterialApp(
          home: IngredientComparisonPage(
            api: CommunityApi(client: client),
            session: session,
            productId: '10',
            productName: 'Ürün',
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Sunucuya ulaşılamadı.'), findsOneWidget);
      expect(find.text('Tekrar dene'), findsOneWidget);
      expect(find.text('Bildirdiğin içeriklerle eşleşenler'), findsNothing);
      expect(find.textContaining('eşleşme bulunamadı'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
