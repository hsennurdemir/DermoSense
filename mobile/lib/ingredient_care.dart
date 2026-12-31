import 'dart:async';

import 'package:flutter/material.dart';

import 'auth.dart';
import 'community.dart';

String _error(Object error) => error is AuthException
    ? error.message
    : 'İşlem tamamlanamadı. Tekrar dene.';
String _reactionLabel(String type) =>
    type == 'reported_allergy' ? 'Alerji bildirimim' : 'Hassasiyet bildirimim';

class IngredientReactionsPage extends StatefulWidget {
  final CommunityApi api;
  final AuthSession session;
  const IngredientReactionsPage({
    super.key,
    required this.api,
    required this.session,
  });
  @override
  State<IngredientReactionsPage> createState() =>
      _IngredientReactionsPageState();
}

class _IngredientReactionsPageState extends State<IngredientReactionsPage> {
  List<Map<String, dynamic>> records = [];
  bool loading = true, busy = false;
  String? error;
  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    setState(() {
      loading = true;
      error = null;
    });
    try {
      final data = await widget.api.request(
        'GET',
        '/me/ingredient-reactions',
        session: widget.session,
      );
      if (mounted) {
        setState(
          () => records = (data['reactions'] as List)
              .map((r) => Map<String, dynamic>.from(r))
              .toList(),
        );
      }
    } catch (e) {
      if (mounted) setState(() => error = _error(e));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Future<void> add() async {
    final saved = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _ReactionDialog(api: widget.api, session: widget.session),
    );
    if (saved == true && mounted) await load();
  }

  Future<void> remove(Map<String, dynamic> row) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Bildirim kaldırılsın mı?'),
        content: Text(
          '${row['ingredientName']} için bu bildirim kaldırılır. Ürün geçmişin korunur.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c, false),
            child: const Text('Vazgeç'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(c, true),
            child: const Text('Kaldır'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await widget.api.request(
        'DELETE',
        '/me/ingredient-reactions/${row['id']}',
        session: widget.session,
      );
      if (mounted) await load();
    } catch (e) {
      if (mounted) setState(() => error = _error(e));
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Bildirdiğim içerikler')),
    body: ListView(
      padding: const EdgeInsets.all(22),
      children: [
        const Text(
          'Kendin bildirdiğin alerji ve hassasiyetleri burada tutabilirsin. Bu kayıtlar tıbbi teşhis veya doğrulama değildir. Yalnızca kendi hesabında görünür.',
        ),
        const SizedBox(height: 16),
        FilledButton.icon(
          onPressed: busy || loading ? null : add,
          icon: const Icon(Icons.add),
          label: const Text('İçerik ekle'),
        ),
        const SizedBox(height: 16),
        if (loading) const LinearProgressIndicator(),
        if (error != null) ...[
          Text(
            error!,
            style: TextStyle(color: Theme.of(context).colorScheme.error),
          ),
          TextButton(
            onPressed: loading || busy ? null : load,
            child: const Text('Tekrar dene'),
          ),
        ],
        if (!loading && error == null && records.isEmpty)
          const Text(
            'Henüz içerik bildirmedin. Ortak ürün içerikleri buraya otomatik eklenmez.',
          ),
        for (final row in records)
          Card(
            child: ListTile(
              title: Text(row['ingredientName'] as String),
              subtitle: Text(
                '${_reactionLabel(row['type'] as String)}${(row['note'] as String).isEmpty ? '' : '\n${row['note']}'}',
              ),
              isThreeLine: (row['note'] as String).isNotEmpty,
              trailing: IconButton(
                tooltip: 'Bildirimi kaldır',
                onPressed: busy || loading ? null : () => remove(row),
                icon: const Icon(Icons.delete_outline),
              ),
            ),
          ),
        const SizedBox(height: 16),
        const Text(
          'Olumsuz ürün deneyimleri ayrı tutulur. Bir ürünle sorun yaşaman, içindeki her maddeye hassasiyetin olduğu anlamına gelmez.',
          style: TextStyle(fontSize: 12),
        ),
      ],
    ),
  );
}

class _ReactionDialog extends StatefulWidget {
  final CommunityApi api;
  final AuthSession session;
  const _ReactionDialog({required this.api, required this.session});
  @override
  State<_ReactionDialog> createState() => _ReactionDialogState();
}

class _ReactionDialogState extends State<_ReactionDialog> {
  final search = TextEditingController(), note = TextEditingController();
  Timer? debounce;
  List<Map<String, dynamic>> options = [];
  Map<String, dynamic>? selected;
  String type = 'reported_sensitivity';
  String? error;
  bool loading = true, busy = false;
  int generation = 0;
  @override
  void initState() {
    super.initState();
    find('');
  }

  @override
  void dispose() {
    debounce?.cancel();
    search.dispose();
    note.dispose();
    super.dispose();
  }

  Future<void> find(String value) async {
    final request = ++generation;
    if (mounted) {
      setState(() {
        loading = true;
        error = null;
      });
    }
    try {
      final data = await widget.api.request(
        'GET',
        '/me/ingredient-options?q=${Uri.encodeQueryComponent(value)}',
        session: widget.session,
      );
      if (mounted && request == generation) {
        setState(
          () => options = (data['ingredients'] as List)
              .map((r) => Map<String, dynamic>.from(r))
              .toList(),
        );
      }
    } catch (e) {
      if (mounted && request == generation) {
        setState(() {
          error = _error(e);
          options = [];
        });
      }
    } finally {
      if (mounted && request == generation) setState(() => loading = false);
    }
  }

  void searchChanged(String value) {
    debounce?.cancel();
    ++generation;
    setState(() {
      selected = null;
      loading = true;
      options = [];
    });
    debounce = Timer(const Duration(milliseconds: 300), () => find(value));
  }

  Future<void> submit() async {
    if (selected == null || busy) return;
    final chosen = selected!;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      await widget.api.request(
        'PUT',
        '/me/ingredient-reactions/${chosen['id']}',
        session: widget.session,
        body: {'type': type, 'note': note.text.trim()},
      );
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        setState(() {
          busy = false;
          error = _error(e);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !busy,
    child: AlertDialog(
      title: const Text('İçerik bildir'),
      content: SizedBox(
        width: 420,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Bildiğin bir içerik adını ara ve listeden seç. Ürün geçmişinden tahmin yapılmaz.',
                style: TextStyle(fontSize: 12),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: search,
                enabled: !busy,
                maxLength: 100,
                onChanged: searchChanged,
                decoration: const InputDecoration(
                  labelText: 'İçerik adı ara',
                  hintText: 'Örneğin Parfum',
                ),
              ),
              if (loading) const LinearProgressIndicator(),
              if (!loading && error == null && options.isEmpty)
                const Text('Katalogda bu isimde içerik bulunamadı.'),
              if (options.isNotEmpty)
                SizedBox(
                  height: 150,
                  child: ListView.builder(
                    itemCount: options.length,
                    itemBuilder: (c, i) {
                      final row = options[i];
                      return ListTile(
                        dense: true,
                        selected: selected?['id'] == row['id'],
                        title: Text(row['name'] as String),
                        trailing: selected?['id'] == row['id']
                            ? const Icon(Icons.check)
                            : null,
                        onTap: busy
                            ? null
                            : () => setState(() => selected = row),
                      );
                    },
                  ),
                ),
              if (selected != null)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text(
                    'Seçilen: ${selected!['name']}',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              DropdownButtonFormField<String>(
                initialValue: type,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'Bildirim türü'),
                items: const [
                  DropdownMenuItem(
                    value: 'reported_sensitivity',
                    child: Text('Hassasiyet bildiriyorum'),
                  ),
                  DropdownMenuItem(
                    value: 'reported_allergy',
                    child: Text('Alerji bildiriyorum'),
                  ),
                ],
                onChanged: busy
                    ? null
                    : (value) => setState(() => type = value!),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: note,
                enabled: !busy,
                minLines: 2,
                maxLines: 4,
                maxLength: 1000,
                decoration: const InputDecoration(
                  labelText: 'Özel not (isteğe bağlı)',
                ),
              ),
              const Text(
                'Aynı içerik ve tür için tekrar kaydetmek özel notunu günceller.',
                style: TextStyle(fontSize: 11),
              ),
              if (error != null)
                Text(
                  error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: busy ? null : () => Navigator.pop(context, false),
          child: const Text('Vazgeç'),
        ),
        FilledButton(
          onPressed: busy || loading || selected == null ? null : submit,
          child: Text(busy ? 'Kaydediliyor…' : 'Kaydet'),
        ),
      ],
    ),
  );
}

class IngredientComparisonPage extends StatefulWidget {
  final CommunityApi api;
  final AuthSession session;
  final String productId, productName;
  const IngredientComparisonPage({
    super.key,
    required this.api,
    required this.session,
    required this.productId,
    required this.productName,
  });
  @override
  State<IngredientComparisonPage> createState() =>
      _IngredientComparisonPageState();
}

class _IngredientComparisonPageState extends State<IngredientComparisonPage> {
  Map<String, dynamic>? data;
  String? error;
  bool loading = true;
  @override
  void initState() {
    super.initState();
    load();
  }

  Future<void> load() async {
    setState(() {
      loading = true;
      error = null;
      data = null;
    });
    try {
      final result = await widget.api.request(
        'GET',
        '/products/${widget.productId}/ingredient-signals',
        session: widget.session,
      );
      if (mounted) setState(() => data = result);
    } catch (e) {
      if (mounted) setState(() => error = _error(e));
    } finally {
      if (mounted) setState(() => loading = false);
    }
  }

  Widget info(String text) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Text(text, style: const TextStyle(fontSize: 12, height: 1.5)),
  );
  @override
  Widget build(BuildContext context) {
    final reported = data?['reportedMatches'] as List? ?? [];
    final experiences = data?['experienceMatches'] as List? ?? [];
    return Scaffold(
      appBar: AppBar(title: const Text('İçerikleri incele')),
      body: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          Text(
            widget.productName,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 18),
          if (loading) const LinearProgressIndicator(),
          if (error != null) ...[
            info(error!),
            FilledButton(
              onPressed: loading ? null : load,
              child: const Text('Tekrar dene'),
            ),
          ],
          if (data != null) ...[
            if (data!['ingredientListStatus'] != 'complete')
              info(
                'Bu ürünün içerik listesi eksik veya doğrulanmamış olabilir. Sonuçlar yalnızca kayıtlı içerikleri kapsar.',
              ),
            const Text(
              'Bildirdiğin içeriklerle eşleşenler',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            info(
              'Yalnızca senin alerji veya hassasiyet olarak bildirdiğin içeriklere bakılır.',
            ),
            if (reported.isEmpty)
              info(
                'Bu üründe bildirdiğin içeriklerle eşleşme bulunamadı. Bu sonuç güvenlik garantisi değildir.',
              ),
            for (final row in reported)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.person_outline),
                  title: Text(row['ingredientName'] as String),
                  subtitle: Text(_reactionLabel(row['type'] as String)),
                ),
              ),
            TextButton(
              onPressed: () async {
                await Navigator.push<void>(
                  context,
                  MaterialPageRoute(
                    builder: (_) => IngredientReactionsPage(
                      api: widget.api,
                      session: widget.session,
                    ),
                  ),
                );
                if (mounted) await load();
              },
              child: const Text('Bildiğim içerikleri yönet'),
            ),
            const SizedBox(height: 20),
            const Text(
              'Olumsuz deneyimlerinle ortak içerikler',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            info(
              'Bu benzerlikler reaksiyonun hangi içerikten kaynaklandığını göstermez; alerji bildirimi olarak kaydedilmez.',
            ),
            if (experiences.isEmpty)
              info(
                'Başka bir ürüne ait olumsuz deneyiminle ortak içerik bulunamadı. Bu sonuç güvenlik garantisi değildir.',
              ),
            for (final row in experiences)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        row['productName'] as String,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Ortak içerikler: ${(row['ingredients'] as List).map((i) => i['name']).join(', ')}',
                      ),
                      if (row['ingredientListStatus'] != 'complete')
                        info(
                          'Geçmişteki bu ürünün içerik listesi eksik veya doğrulanmamış olabilir.',
                        ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 20),
            info(data!['warning'] as String),
            info(
              'Bu sonuç standart içerik karşılaştırmasıdır. Yapay zekâ değerlendirmesi henüz bağlı değil.',
            ),
          ],
        ],
      ),
    );
  }
}
