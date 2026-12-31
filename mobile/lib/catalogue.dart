import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Product {
  final String id, name, brand, category;
  final List<String> ingredients;
  final List<String> skinTypes;
  final Color color;
  final String? imageUrl;
  final bool userConfirmedPhoto;
  final String sourceKind;
  final String? sourceUrl;
  const Product(
    this.id,
    this.name,
    this.brand,
    this.category,
    this.ingredients,
    this.color, {
    this.imageUrl,
    this.userConfirmedPhoto = false,
    this.sourceKind = 'catalogue',
    this.sourceUrl,
    this.skinTypes = const [],
  });
}

// Varsayılan bağlantı buluttaki API'dir. Yerel geliştirmede API_BASE_URL değiştirilebilir.
const apiBaseUrl = String.fromEnvironment(
  'API_BASE_URL',
  defaultValue: 'https://dermosense-api-331728448156.us-east1.run.app',
);

Future<List<Product>> fetchCatalogue({
  http.Client? client,
  String baseUrl = apiBaseUrl,
}) async {
  final connection = client ?? http.Client();
  try {
    final response = await connection
        .get(Uri.parse('$baseUrl/products'))
        .timeout(const Duration(seconds: 10));
    if (response.statusCode != 200) throw Exception('Katalog yüklenemedi.');
    final body =
        jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
    final rows = body['products'] as List;
    const labels = {
      'cleanser': 'Temizleyici',
      'moisturizer': 'Nemlendirici',
      'sunscreen': 'Güneş koruyucu',
    };
    const colors = {
      'cleanser': Color(0xFFE1EAF3),
      'moisturizer': Color(0xFFD9EDE7),
      'sunscreen': Color(0xFFF6E6CB),
    };
    return rows.map((value) {
      final row = value as Map<String, dynamic>;
      final category = row['category'] as String;
      if (!labels.containsKey(category)) {
        throw const FormatException('Ürün kategorisi geçersiz.');
      }
      return Product(
        row['id'] as String,
        row['name'] as String,
        row['brand'] as String,
        labels[category]!,
        List<String>.from(row['ingredients'] as List),
        colors[category]!,
        skinTypes: List<String>.unmodifiable(
          List<String>.from(row['skinTypes'] as List? ?? const []),
        ),
        userConfirmedPhoto: (row['sourceKind'] as String? ?? '').startsWith(
          'user_confirmed_',
        ),
        sourceKind: row['sourceKind'] as String? ?? 'catalogue',
        sourceUrl: row['sourceUrl'] as String?,
        imageUrl: row['imageUrl'] == null
            ? null
            : Uri.parse(baseUrl).resolve(row['imageUrl'] as String).toString(),
      );
    }).toList();
  } finally {
    if (client == null) connection.close();
  }
}
