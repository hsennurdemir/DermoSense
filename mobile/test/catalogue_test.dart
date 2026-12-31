import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dermosense_demo/main.dart';

void main() {
  test('Catalogue preserves Turkish text, IDs and ingredient order', () async {
    final client = MockClient((request) async {
      expect(request.url.path, '/products');
      return http.Response.bytes(
        utf8.encode(
          jsonEncode({
            'products': [
              {
                'id': '42',
                'name': 'İçerik Testi',
                'brand': 'Örnek',
                'category': 'cleanser',
                'ingredients': ['Aqua', 'Glycerin', 'Parfum'],
                'skinTypes': ['dry', 'normal'],
              },
            ],
            'total': 1,
          }),
        ),
        200,
      );
    });
    final products = await fetchCatalogue(
      client: client,
      baseUrl: 'http://localhost:3000',
    );
    expect(products.single.id, '42');
    expect(products.single.name, 'İçerik Testi');
    expect(products.single.category, 'Temizleyici');
    expect(products.single.skinTypes, ['dry', 'normal']);
    expect(products.single.ingredients, ['Aqua', 'Glycerin', 'Parfum']);
    client.close();
  });

  test(
    'Server failures are not turned into an empty or fictional catalogue',
    () async {
      final client = MockClient((_) async => http.Response('{}', 503));
      await expectLater(fetchCatalogue(client: client), throwsException);
      client.close();
    },
  );

  testWidgets(
    'Failed catalogue can be retried without mixing old demo records',
    (tester) async {
      SharedPreferences.setMockInitialValues({
        'dermosense.v1': jsonEncode({
          'name': 'Eski Demo Kullanıcısı',
          'history': {'p1': false},
        }),
      });
      var attempts = 0;
      await tester.pumpWidget(
        DermoSenseApp(
          catalogueLoader: () async {
            attempts++;
            if (attempts == 1) throw Exception('Offline');
            return [
              const Product(
                '42',
                'Gerçek Katalog Ürünü',
                'Test',
                'Nemlendirici',
                ['Aqua'],
                Colors.green,
              ),
            ];
          },
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining('Ürünlere bağlanılamadı'), findsOneWidget);
      final retry = find.text('Tekrar dene');
      await tester.ensureVisible(retry);
      await tester.tap(retry);
      await tester.pumpAndSettle();
      expect(attempts, 2);
      expect(find.textContaining('Ürünlere bağlanılamadı'), findsNothing);
      final product = find.text('Gerçek Katalog Ürünü');
      await tester.ensureVisible(product);
      expect(product, findsOneWidget);
      expect(find.textContaining('Eski Demo Kullanıcısı'), findsNothing);
      expect(find.text('Nazik Yüz Temizleyici'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );
}
