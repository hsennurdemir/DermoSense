import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dermosense_demo/main.dart';

Future<void> startDemo(
  WidgetTester tester, {
  Map<String, dynamic>? data,
}) async {
  SharedPreferences.setMockInitialValues({
    if (data != null) 'dermosense.v1': jsonEncode(data),
  });
  await tester.pumpWidget(const DermoSenseApp(useDemoCatalogue: true));
  await tester.pumpAndSettle();
}

Future<void> tapText(WidgetTester tester, String text) async {
  final target = find.text(text, findRichText: true).first;
  await tester.ensureVisible(target);
  await tester.tap(target);
  await tester.pumpAndSettle();
}

Future<void> openProduct(WidgetTester tester, String name) async {
  await tapText(tester, 'Keşfet');
  await tester.enterText(find.byType(TextField).first, name);
  await tester.pumpAndSettle();
  await tapText(tester, name);
}

Future<Map<String, dynamic>> savedData() async {
  final prefs = await SharedPreferences.getInstance();
  return jsonDecode(prefs.getString('dermosense.v1')!) as Map<String, dynamic>;
}

Finder experienceComment() => find.byWidgetPredicate(
  (widget) =>
      widget is TextField && widget.decoration?.labelText == 'Deneyim yorumun',
);

void main() {
  testWidgets('Catalogue search handles empty results on a narrow screen', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await startDemo(tester);
    await tester.enterText(find.byType(TextField).first, 'Olmayan ürün');
    await tester.pumpAndSettle();
    expect(find.textContaining('Ürün bulunamadı.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Private experience notes persist without becoming product reviews',
    (tester) async {
      await startDemo(tester);
      await tapText(tester, 'Ürün geçmişim');
      await tapText(tester, 'Nazik Yüz Temizleyici');
      expect(find.text('Deneyimini kaydet'), findsOneWidget);
      await tester.enterText(
        experienceComment(),
        'Yalnızca kendime sakladığım not.',
      );
      await tapText(tester, 'Kaydet');

      final data = await savedData();
      expect((data['history'] as Map)['p1'], isTrue);
      expect(
        (data['experienceNotes'] as Map)['p1'],
        'Yalnızca kendime sakladığım not.',
      );
      expect(data['reviews'] as List, isEmpty);

      await openProduct(tester, 'Nazik Yüz Temizleyici');
      expect(find.text('Yalnızca kendime sakladığım not.'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Shared negative experience becomes one review with profile and outcome',
    (tester) async {
      await startDemo(tester, data: {'skin': 'Karma'});
      await tapText(tester, 'Ürün geçmişim');
      await tapText(tester, 'Günlük Nemlendirici');
      await tapText(tester, 'Olumsuz deneyim');
      await tapText(tester, 'Yorumumu paylaş');
      expect(
        tester
            .widget<FilledButton>(
              find.widgetWithText(FilledButton, 'Kaydet ve paylaş'),
            )
            .onPressed,
        isNull,
      );
      await tester.enterText(
        experienceComment(),
        'Demo: kullanım sonrasında rahatsızlık hissettim.',
      );
      await tapText(tester, 'Kaydet ve paylaş');

      final data = await savedData();
      expect((data['history'] as Map)['p2'], isFalse);
      final reviews = data['reviews'] as List;
      expect(reviews, hasLength(1));
      expect(reviews.single, containsPair('skin', 'Karma'));
      expect(reviews.single, containsPair('positive', false));
      expect(reviews.single, containsPair('fromExperience', true));

      await openProduct(tester, 'Günlük Nemlendirici');
      expect(
        find.text('Demo: kullanım sonrasında rahatsızlık hissettim.'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Similar-profile filter excludes other profiles and all-reviews restores them',
    (tester) async {
      await startDemo(
        tester,
        data: {
          'skin': 'Karma',
          'reviews': [
            {
              'product': 'p1',
              'skin': 'Karma',
              'text': 'Karma profil için paylaşılan deneyim.',
            },
            {
              'product': 'p1',
              'skin': 'Kuru',
              'text': 'Kuru profil için paylaşılan deneyim.',
            },
          ],
        },
      );
      await openProduct(tester, 'Nazik Yüz Temizleyici');
      expect(
        find.text('Karma profil için paylaşılan deneyim.'),
        findsOneWidget,
      );
      expect(find.text('Kuru profil için paylaşılan deneyim.'), findsNothing);
      await tapText(tester, 'Tüm yorumlar');
      expect(
        find.text('Karma profil için paylaşılan deneyim.'),
        findsOneWidget,
      );
      expect(find.text('Kuru profil için paylaşılan deneyim.'), findsOneWidget);
      await tapText(tester, 'Benzer ciltler');
      expect(find.text('Kuru profil için paylaşılan deneyim.'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'Unsharing an experience removes public copy and retains the private note',
    (tester) async {
      await startDemo(
        tester,
        data: {
          'skin': 'Karma',
          'history': {'p1': true},
          'experienceNotes': {
            'p1': 'Daha sonra özel tutmak istediğim deneyim.',
          },
          'reviews': [
            {
              'product': 'p1',
              'skin': 'Karma',
              'text': 'Daha sonra özel tutmak istediğim deneyim.',
              'fromExperience': true,
              'positive': true,
            },
          ],
        },
      );
      await tapText(tester, 'Ürün geçmişim');
      await tapText(tester, 'Nazik Yüz Temizleyici');
      await tapText(tester, 'Yorumumu paylaş');
      await tapText(tester, 'Kaydet');
      final data = await savedData();
      expect(
        (data['experienceNotes'] as Map)['p1'],
        'Daha sonra özel tutmak istediğim deneyim.',
      );
      expect(data['reviews'] as List, isEmpty);
      expect((data['history'] as Map)['p1'], isTrue);
    },
  );

  testWidgets('Ingredient comparison uses the saved experience history', (
    tester,
  ) async {
    await startDemo(
      tester,
      data: {
        'skin': 'Karma',
        'history': {'p1': true},
      },
    );
    await openProduct(tester, 'Günlük Nemlendirici');
    await tapText(tester, 'İçerikleri incele');
    expect(
      find.textContaining('Ortak içerikler: Aqua, Glycerin, Panthenol'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
