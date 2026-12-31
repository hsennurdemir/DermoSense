import 'dart:io';

import 'package:dermosense_demo/discovery_filter.dart';

void main() {
  final products = [
    (
      name: 'Kuru Krem',
      brand: 'Avène',
      category: 'Nemlendirici',
      skins: ['dry'],
    ),
    (
      name: 'Yağlı Jel',
      brand: 'Avène',
      category: 'Nemlendirici',
      skins: ['oily'],
    ),
    (
      name: 'Ortak Güneş',
      brand: 'Bioderma',
      category: 'Güneş koruyucu',
      skins: ['dry', 'oily', 'combination', 'normal'],
    ),
    (
      name: 'Etiketsiz',
      brand: 'Test',
      category: 'Temizleyici',
      skins: <String>[],
    ),
  ];
  List<String> find({
    String? skin,
    String category = 'Tümü',
    String query = '',
  }) => products
      .where(
        (p) => matchesDiscoveryProduct(
          name: p.name,
          brand: p.brand,
          category: p.category,
          skinTypes: p.skins,
          skinType: skin,
          selectedCategory: category,
          query: query,
        ),
      )
      .map((p) => p.name)
      .toList();
  void check(bool value, String message) {
    if (!value) throw StateError(message);
  }

  check(
    find(skin: 'dry').join('|') == 'Kuru Krem|Ortak Güneş',
    'Dry must exclude oily-only and untagged products.',
  );
  check(
    find(skin: 'oily').join('|') == 'Yağlı Jel|Ortak Güneş',
    'Multi-skin products must appear in either group once.',
  );
  check(
    find(skin: 'dry', category: 'Nemlendirici', query: '  AVÈNE  ').single ==
        'Kuru Krem',
    'Skin, category and brand filters must combine.',
  );
  check(
    find(skin: 'dry', category: 'Temizleyici').isEmpty,
    'No matches must stay empty.',
  );
  check(
    find().length == 4,
    'All-products/guest mode must not apply an assumed skin type.',
  );
  check(
    find(skin: 'normal').single == 'Ortak Güneş',
    'Normal profile must use the normal tag.',
  );
  check(
    find(skin: 'combination').single == 'Ortak Güneş',
    'Combination profile must use its own tag.',
  );
  stdout.writeln('7 discovery filter checks passed.');
}
