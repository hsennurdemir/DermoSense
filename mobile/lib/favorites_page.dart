import 'package:flutter/material.dart';

import 'auth.dart';
import 'catalogue.dart';
import 'community.dart';

class FavoritesPage extends StatefulWidget {
  final AuthSession session;
  final CommunityApi api;
  final Future<List<Product>> Function() loadProducts;
  final ValueChanged<Set<String>> onFavoritesChanged;
  final Future<void> Function(BuildContext, Product) openProduct;

  const FavoritesPage({
    super.key,
    required this.session,
    required this.api,
    required this.loadProducts,
    required this.onFavoritesChanged,
    required this.openProduct,
  });

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  final ids = <String>{}, removing = <String>{};
  List<Product> products = [];
  bool loading = true;
  String? error;

  @override
  void initState() {
    super.initState();
    reload();
  }

  Future<void> reload() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final data = await Future.wait<Object>([
        widget.api.request('GET', '/me/favorites', session: widget.session),
        widget.loadProducts(),
      ]);
      if (!mounted) return;
      final saved = data[0] as Map<String, dynamic>;
      final catalogue = data[1] as List<Product>;
      final orderedIds = List<String>.from(saved['productIds'] as List);
      final byId = {for (final p in catalogue) p.id: p};
      setState(() {
        ids
          ..clear()
          ..addAll(orderedIds);
        products = [
          for (final id in orderedIds)
            if (byId[id] != null) byId[id]!,
        ];
      });
      widget.onFavoritesChanged(Set.unmodifiable(ids));
    } catch (e) {
      if (mounted) {
        setState(
          () => error = e is AuthException ? e.message : 'Favorilerin yüklenemedi. İnternet bağlantını kontrol edip tekrar dene.',
        );
      }
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> remove(Product product) async {
    if (removing.contains(product.id)) return;
    setState(() => removing.add(product.id));
    try {
      await widget.api.request(
        'DELETE',
        '/me/favorites/${product.id}',
        session: widget.session,
      );
      if (!mounted) return;
      setState(() {
        ids.remove(product.id);
        products.removeWhere((p) => p.id == product.id);
      });
      widget.onFavoritesChanged(Set.unmodifiable(ids));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Favorilerinden kaldırıldı.')),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              e is AuthException
                  ? e.message
                  : 'Favori kaldırılamadı. Tekrar dene.',
            ),
          ),
        );
      }
    } finally {
      if (mounted) setState(() => removing.remove(product.id));
    }
  }

  Widget placeholder(Product product) => ColoredBox(
    color: product.color,
    child: const Center(
      child: Icon(Icons.spa_outlined, color: Color(0xFF416554)),
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFFAF8F3),
    appBar: AppBar(
      title: const Text('Favorilerim'),
      actions: [
        IconButton(
          tooltip: 'Favorileri yenile',
          onPressed: loading ? null : reload,
          icon: const Icon(Icons.refresh_rounded),
        ),
      ],
    ),
    body: loading
        ? const Center(child: CircularProgressIndicator())
        : error != null
        ? Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cloud_off_outlined, size: 40),
                  const SizedBox(height: 16),
                  Text(error!, textAlign: TextAlign.center),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: reload,
                    child: const Text('Tekrar dene'),
                  ),
                ],
              ),
            ),
          )
        : RefreshIndicator(
            onRefresh: reload,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(22),
              children: [
                Text(
                  '${products.length} kayıtlı ürün',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Favorilerin burada bir arada. Keşfet ekranındaki filtreler bu listeyi etkilemez.',
                ),
                const SizedBox(height: 20),
                if (products.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 50),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.favorite_border_rounded,
                          size: 54,
                          color: Color(0xFFAA6E59),
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Henüz favori ürünün yok.',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Katalogdaki kalp simgesine dokunarak ürünleri buraya ekleyebilirsin.',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 18),
                        OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Ürünleri keşfet'),
                        ),
                      ],
                    ),
                  ),
                for (final product in products)
                  Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(12),
                      leading: SizedBox(
                        width: 64,
                        height: 76,
                        child: product.imageUrl == null
                            ? placeholder(product)
                            : Image.network(
                                product.imageUrl!,
                                fit: BoxFit.contain,
                                errorBuilder: (_, _, _) => placeholder(product),
                              ),
                      ),
                      title: Text(
                        product.name,
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text('${product.brand} · ${product.category}'),
                      trailing: IconButton(
                        tooltip: 'Favorilerimden kaldır',
                        onPressed: removing.contains(product.id)
                            ? null
                            : () => remove(product),
                        icon: removing.contains(product.id)
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(
                                Icons.favorite_rounded,
                                color: Color(0xFFAA6E59),
                              ),
                      ),
                      onTap: () async {
                        await widget.openProduct(context, product);
                        if (mounted) await reload();
                      },
                    ),
                  ),
              ],
            ),
          ),
  );
}
