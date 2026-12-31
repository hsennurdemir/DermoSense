import 'package:flutter/material.dart';

import 'auth.dart';
import 'community.dart';

/// Highlights explicit owner reports only. Product-history overlaps are separate.
class ProductIngredientList extends StatefulWidget {
  final List<String> ingredients;
  final CommunityApi api;
  final AuthSession? session;
  final int revision;
  const ProductIngredientList({
    super.key,
    required this.ingredients,
    required this.api,
    this.session,
    this.revision = 0,
  });
  @override
  State<ProductIngredientList> createState() => _ProductIngredientListState();
}

class _ProductIngredientListState extends State<ProductIngredientList> {
  final Map<String, Set<String>> reported = {};
  bool loading = false;
  String? error;
  int generation = 0;
  String normalize(String text) => text.trim().toLowerCase();

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  void didUpdateWidget(covariant ProductIngredientList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.session?.token != widget.session?.token ||
        oldWidget.revision != widget.revision ||
        oldWidget.api != widget.api) {
      load();
    }
  }

  Future<void> load() async {
    final request = ++generation;
    final session = widget.session;
    setState(() {
      reported.clear();
      error = null;
      loading = session != null;
    });
    if (session == null) return;
    try {
      final data = await widget.api.request(
        'GET',
        '/me/ingredient-reactions',
        session: session,
      );
      if (!mounted || request != generation) return;
      final matches = <String, Set<String>>{};
      for (final row in data['reactions'] as List) {
        final type = row['type'];
        if (type != 'reported_allergy' && type != 'reported_sensitivity') {
          continue;
        }
        matches
            .putIfAbsent(
              normalize(row['ingredientName'] as String),
              () => <String>{},
            )
            .add(type as String);
      }
      setState(() => reported.addAll(matches));
    } catch (e) {
      if (mounted && request == generation) {
        setState(
          () => error = e is AuthException
              ? e.message
              : 'İçerik bildirimlerin yüklenemedi.',
        );
      }
    } finally {
      if (mounted && request == generation) setState(() => loading = false);
    }
  }

  String label(Set<String> types) => types.length > 1
      ? 'Alerji ve hassasiyet bildirimin'
      : types.contains('reported_allergy')
      ? 'Alerji bildirimin'
      : 'Hassasiyet bildirimin';

  @override
  Widget build(BuildContext context) {
    const emphasis = Color(0xFF93422E);
    final matches = widget.ingredients
        .where((name) => reported.containsKey(normalize(name)))
        .toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (loading) ...[
          const LinearProgressIndicator(),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'İçerik bildirimlerin kontrol ediliyor…',
              style: TextStyle(fontSize: 11),
            ),
          ),
        ],
        if (error != null) ...[
          Text(
            'Bildirimlerin kontrol edilemedi: $error',
            style: const TextStyle(fontSize: 12, color: emphasis),
          ),
          TextButton(onPressed: load, child: const Text('Yeniden kontrol et')),
        ],
        Wrap(
          spacing: 7,
          runSpacing: 5,
          children: widget.ingredients.map((name) {
            final types = reported[normalize(name)];
            final marked = types != null;
            final chip = Chip(
              avatar: marked
                  ? const Icon(
                      Icons.priority_high_rounded,
                      size: 17,
                      color: emphasis,
                    )
                  : null,
              backgroundColor: marked ? const Color(0xFFFCE7DE) : null,
              side: marked
                  ? const BorderSide(color: emphasis)
                  : BorderSide.none,
              label: Text(
                name,
                style: marked
                    ? const TextStyle(
                        color: emphasis,
                        fontWeight: FontWeight.w700,
                        decoration: TextDecoration.underline,
                        decorationColor: emphasis,
                        decorationThickness: 2,
                      )
                    : null,
              ),
            );
            return marked
                ? Tooltip(
                    message: '$name — ${label(types)}',
                    child: Semantics(
                      label: '$name, ${label(types)} ile eşleşiyor',
                      excludeSemantics: true,
                      child: chip,
                    ),
                  )
                : chip;
          }).toList(),
        ),
        if (matches.isNotEmpty) ...[
          const SizedBox(height: 10),
          const Text(
            'Altı çizili içerikler kendi alerji veya hassasiyet bildiriminle eşleşiyor.',
            style: TextStyle(fontSize: 12, color: emphasis),
          ),
          for (final name in matches)
            Text(
              '$name — ${label(reported[normalize(name)]!)}',
              style: const TextStyle(fontSize: 11, color: emphasis),
            ),
          const SizedBox(height: 6),
          const Text(
            'Bu işaretleme kullanıcı beyanına dayanır; tıbbi tanı değildir.',
            style: TextStyle(fontSize: 11),
          ),
        ],
      ],
    );
  }
}
