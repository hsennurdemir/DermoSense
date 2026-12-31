import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import 'auth.dart';
import 'catalogue.dart';

class ProductScanApi {
  final String baseUrl;
  final http.Client? client;
  ProductScanApi({this.baseUrl = apiBaseUrl, this.client});

  Future<Map<String, dynamic>> request(
    String action,
    AuthSession session,
    Map<String, dynamic> body,
  ) async {
    final connection = client ?? http.Client();
    try {
      final response = await connection
          .post(
            Uri.parse('$baseUrl/product-scans/$action'),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer ${session.token}',
            },
            body: jsonEncode(body),
          )
          .timeout(
            Duration(
              seconds: action == 'scan' || action == 'ingredient-search'
                  ? 65
                  : 40,
            ),
          );
      final data =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      if (response.statusCode != 200) {
        throw AuthException(
          data['message'] as String? ?? 'İşlem tamamlanamadı.',
        );
      }
      return data;
    } on TimeoutException {
      throw const AuthException(
        'Tarama zaman aşımına uğradı. Yeniden deneyebilir veya isimle arayabilirsin.',
      );
    } on http.ClientException {
      throw const AuthException(
        'Sunucuya bağlanılamadı. İnternet bağlantını kontrol et.',
      );
    } on FormatException {
      throw const AuthException('Tarama yanıtı okunamadı. Yeniden dene.');
    } finally {
      if (client == null) connection.close();
    }
  }
}

class ProductScanPage extends StatefulWidget {
  final AuthSession session;
  final ProductScanApi? api;
  const ProductScanPage({super.key, required this.session, this.api});
  @override
  State<ProductScanPage> createState() => _ProductScanPageState();
}

class _ProductScanPageState extends State<ProductScanPage> {
  final picker = ImagePicker();
  final images = <Uint8List?>[null, null];
  final brand = TextEditingController();
  final name = TextEditingController();
  final ingredients = TextEditingController();
  late final ProductScanApi api = widget.api ?? ProductScanApi();
  bool consent = false,
      confirmed = false,
      busy = false,
      picking = false,
      reviewed = false;
  String? category, error, warning;
  String labelTranscript = '';
  int? labelPhotoIndex;
  String? labelReadingMessage;
  Map<String, dynamic>? ingredientSource;
  bool ingredientSearchBusy = false;
  String? ingredientSearchMessage;
  Map<String, dynamic>? personalAlerts;
  String? checkedIngredients, alertError, identificationMessage;
  bool checking = false;

  List<String> currentIngredients() => ingredients.text
      .split(RegExp(r'[\n,;]+'))
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();
  Map<String, dynamic>? webImage;
  Uint8List? webImageBytes;
  String? imageMessage;
  bool imageBusy = false, imageDeclined = false;
  // The product cut out of the user's own front photo, on a white background (made on the phone).
  Uint8List? ownImageBytes;
  bool ownImageBusy = false, useOwnImage = false;
  static const labelOcr = MethodChannel('dermosense/label_ocr');
  List<Map<String, dynamic>> matches = [];
  static const categories = {
    'moisturizer': 'Nemlendirici',
    'sunscreen': 'Güneş koruyucu',
    'cleanser': 'Temizleyici',
  };

  @override
  void dispose() {
    brand.dispose();
    name.dispose();
    ingredients.dispose();
    super.dispose();
  }

  Future<void> pick(int index, ImageSource source) async {
    setState(() {
      picking = true;
      error = null;
    });
    try {
      final file = await picker.pickImage(
        source: source,
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 80,
        requestFullMetadata: false,
      );
      if (file == null) return;
      final bytes = await file.readAsBytes();
      final supported =
          bytes.length > 8 &&
          ((bytes[0] == 255 && bytes[1] == 216 && bytes[2] == 255) ||
              (bytes[0] == 137 &&
                  bytes[1] == 80 &&
                  bytes[2] == 78 &&
                  bytes[3] == 71));
      if (!supported || bytes.length > 1572864) {
        throw const AuthException(
          'JPEG veya PNG fotoğraf seç. Fotoğraf 1,5 MB’tan küçük olmalı; yeniden çekmeyi deneyebilirsin.',
        );
      }
      if (!mounted) return;
      setState(() {
        images[index] = bytes;
        ownImageBytes = null;
        reviewed = false;
        confirmed = false;
        matches = [];
        warning = null;
      });
    } on PlatformException {
      if (mounted) {
        setState(
          () => error = 'Kamera veya fotoğraf açılamadı. Telefon ayarlarından DermoSense izinlerini kontrol et.',
        );
      }
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    } catch (_) {
      if (mounted) setState(() => error = 'Fotoğraf seçilemedi. Yeniden dene.');
    } finally {
      if (mounted) setState(() => picking = false);
    }
  }

  Future<void> scan() async {
    setState(() {
      busy = true;
      error = null;
      reviewed = false;
      confirmed = false;
      personalAlerts = null;
      checkedIngredients = null;
      alertError = null;
      ingredientSource = null;
      ingredientSearchMessage = null;
      brand.clear();
      name.clear();
      ingredients.clear();
      category = null;
      clearWebImage();
    });
    try {
      String transcript = '';
      int? selectedLabel;
      String? readingMessage;
      final header = RegExp(
        r'ingredients?|ingrédients?|inci|içindekiler|icindekiler|içerik listesi',
        caseSensitive: false,
      );
      // Prefer the explicit label slot, then inspect the other photo for an INCI heading.
      for (final index in [1, 0]) {
        if (images[index] == null) continue;
        try {
          final ocr = await labelOcr.invokeMapMethod<String, dynamic>(
            'readText',
            images[index],
          );
          final text = ocr?['text'] as String? ?? '';
          if (header.hasMatch(text)) {
            transcript = text;
            selectedLabel = index;
            break;
          }
          if (index == 1 && text.trim().isNotEmpty) {
            transcript = text;
            selectedLabel = index;
          }
        } on PlatformException {
          readingMessage = 'Telefon etiket metnini okuyamadı. Yazıları yakından, düz ve net çekmeyi dene.';
        } on MissingPluginException {
          readingMessage = 'Telefonda metin okuma bileşeni açılamadı. Uygulamayı güncel sürümle yeniden başlat.';
        }
      }
      if (!mounted) return;
      if (transcript.isEmpty && readingMessage == null) {
        readingMessage = images[1] == null
            ? 'İlk fotoğrafta içerik başlığı bulunamadı. İçerik etiketi alanına listenin yakın fotoğrafını ekle.'
            : 'Etiketten okunabilir metin alınamadı. Daha yakın ve net bir fotoğrafla yeniden dene.';
      }
      setState(() {
        labelTranscript = transcript;
        labelPhotoIndex = selectedLabel;
        labelReadingMessage = readingMessage;
      });
      final result = await api.request('scan', widget.session, {
        'consent': consent,
        'labelText': transcript,
        'images': [
          for (var index = 0; index < images.length; index++)
            if (images[index] != null)
              {
                'role': index == selectedLabel ? 'ingredients' : 'front',
                'mimeType': images[index]![0] == 137
                    ? 'image/png'
                    : 'image/jpeg',
                'base64': base64Encode(images[index]!),
              },
        ],
      });
      if (!mounted) return;
      if (result['readable'] != true) {
        throw AuthException(
          result['message'] as String? ??
              'Ürün okunamadı. Daha net bir fotoğraf çek.',
        );
      }
      final existing = result['existingProduct'] as Map<String, dynamic>?;
      if (existing != null && existing['id'] is String) {
        // Same brand + product name is already in the catalogue: open its shared page.
        if (existing['hasImage'] == false) {
          await offerOwnImage(existing['id'] as String);
          if (!mounted) return;
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '${existing['brand']} · ${existing['name']} katalogda zaten var; ürün sayfası açıldı.',
            ),
          ),
        );
        Navigator.of(context).pop(existing['id'] as String);
        return;
      }
      final draft = result['draft'] as Map<String, dynamic>;
      setState(() {
        brand.text = draft['brand'] as String? ?? '';
        name.text = draft['name'] as String? ?? '';
        category = categories.containsKey(draft['category'])
            ? draft['category'] as String
            : null;
        ingredients.text = List<String>.from(
          draft['ingredients'] as List? ?? [],
        ).join('\n');
        matches = (result['matches'] as List? ?? [])
            .map((item) => Map<String, dynamic>.from(item as Map))
            .toList();
        warning = result['warning'] as String?;
        if (result['labelStatus'] == 'unparsed') labelReadingMessage = 'Etiket metni okundu, fakat içerikler ayrılamadı. Ham metni açıp başlık ve virgüllerin doğru okunduğunu kontrol et.';
        if (result['labelStatus'] == 'parsed') labelReadingMessage = null;
        ingredientSource = result['ingredientSource'] as Map<String, dynamic>?;
        ingredientSearchMessage = result['ingredientSearchMessage'] as String?;
        if (ingredientSource != null) labelReadingMessage = null;
        personalAlerts = result['personalAlerts'] as Map<String, dynamic>?;
        checkedIngredients = personalAlerts == null
            ? null
            : jsonEncode(currentIngredients());
        identificationMessage = result['identificationMessage'] as String?;
        reviewed = true;
      });
      await findImage();
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    } catch (_) {
      if (mounted) {
        setState(
          () => error = 'Tarama tamamlanamadı. Yeniden dene veya isimle ara.',
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  void clearWebImage() {
    webImage = null;
    webImageBytes = null;
    imageDeclined = false;
    imageMessage = null;
  }

  Future<void> findImage() async {
    final searchedBrand = brand.text.trim(), searchedName = name.text.trim();
    if (searchedBrand.isEmpty || searchedName.isEmpty || imageBusy) return;
    setState(() {
      imageBusy = true;
      clearWebImage();
    });
    try {
      final response = await api.request('image-search', widget.session, {
        'brand': searchedBrand,
        'name': searchedName,
        if (ingredientSource != null)
          'sourcePage': ingredientSource!['sourceUrl'],
      });
      if (!mounted ||
          brand.text.trim() != searchedBrand ||
          name.text.trim() != searchedName) {
        return;
      }
      final candidate = response['candidate'] as Map<String, dynamic>?;
      setState(() {
        webImage = candidate;
        webImageBytes = candidate == null
            ? null
            : base64Decode(candidate['previewBase64'] as String);
        imageMessage = response['message'] as String?;
      });
    } catch (_) {
      if (mounted) {
        setState(
          () => imageMessage =
              'Ürün görseli bulunamadı. Görselsiz devam edebilirsin.',
        );
      }
    } finally {
      if (mounted) setState(() => imageBusy = false);
    }
  }

  int? frontPhotoIndex() {
    for (final index in [0, 1]) {
      if (images[index] != null && index != labelPhotoIndex) return index;
    }
    return null;
  }

  // Background removal runs on the phone; only the cut-out product is ever uploaded.
  Future<Uint8List?> cutOutProduct() async {
    final index = frontPhotoIndex();
    if (index == null) return null;
    try {
      return await labelOcr.invokeMethod<Uint8List>(
        'cutoutProduct',
        images[index],
      );
    } on PlatformException {
      return null;
    } on MissingPluginException {
      return null;
    }
  }

  Future<void> prepareOwnImage() async {
    if (ownImageBusy || ownImageBytes != null || frontPhotoIndex() == null) {
      return;
    }
    setState(() => ownImageBusy = true);
    final bytes = await cutOutProduct();
    if (!mounted) return;
    setState(() {
      ownImageBusy = false;
      ownImageBytes = bytes;
      useOwnImage = false;
    });
  }

  Future<bool> offerOwnImage(String productId) async {
    final bytes = await cutOutProduct();
    if (bytes == null || !mounted) return false;
    final add = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Bu ürünün fotoğrafı yok'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.memory(bytes, height: 200, fit: BoxFit.contain),
            const SizedBox(height: 8),
            const Text(
              'Bu fotoğraf otomatik kesilmiştir; kenarları bozulmuşsa ekleme.',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Ekleme'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Fotoğrafı ekle'),
          ),
        ],
      ),
    );
    if (add != true) return false;
    try {
      final result = await api.request('own-image', widget.session, {
        'productId': productId,
        'ownImage': {'base64': base64Encode(bytes)},
      });
      return result['imageSaved'] == true;
    } catch (_) {
      return false;
    }
  }

  void invalidateWebIngredients() {
    if (ingredientSource != null) ingredients.clear();
    ingredientSource = null;
    ingredientSearchMessage = null;
    personalAlerts = null;
    checkedIngredients = null;
  }

  Map<String, dynamic> sourceConfirmation() => {
    if (ingredientSource != null)
      'ingredientSourceToken': ingredientSource!['token'],
    'brand': brand.text.trim(),
    'name': name.text.trim(),
  };

  Future<void> findWebIngredients() async {
    final searchedBrand = brand.text.trim(), searchedName = name.text.trim();
    if (searchedBrand.isEmpty || searchedName.isEmpty) {
      setState(
        () => ingredientSearchMessage = 'Önce marka ve tam ürün adını gir.',
      );
      return;
    }
    setState(() {
      ingredientSearchBusy = true;
      ingredientSearchMessage = null;
    });
    try {
      final response = await api.request('ingredient-search', widget.session, {
        'brand': searchedBrand,
        'name': searchedName,
        if (category != null) 'category': category,
      });
      if (!mounted ||
          brand.text.trim() != searchedBrand ||
          name.text.trim() != searchedName) {
        return;
      }
      final candidate = response['candidate'] as Map<String, dynamic>?;
      setState(() {
        ingredientSearchMessage = response['message'] as String?;
        if (candidate != null) {
          ingredientSource = candidate;
          ingredients.text = List<String>.from(candidate['ingredients'] as List)
              .join('\n');
          confirmed = false;
          personalAlerts = null;
          checkedIngredients = null;
          labelReadingMessage = null;
        }
      });
      if (candidate != null) {
        await checkIngredients();
        if (webImage == null && !imageDeclined) await findImage();
      }
    } on AuthException catch (e) {
      if (mounted) setState(() => ingredientSearchMessage = e.message);
    } catch (_) {
      if (mounted) {
        setState(
          () => ingredientSearchMessage = 'Üretici kaynağına ulaşılamadı. Daha sonra yeniden deneyebilirsin.',
        );
      }
    } finally {
      if (mounted) setState(() => ingredientSearchBusy = false);
    }
  }

  // Shown when the list came from the internet, or when there is no list yet.
  Widget internetIngredientCard() => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'İçerik listesi',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          if (ingredientSearchBusy) const LinearProgressIndicator(),
          if (ingredientSource != null) ...[
            const Text(
              'Etiket okunamadığı için içerikler internetten bulunup dolduruldu.',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            Text(ingredientSource!['sourceProductName'] as String? ?? ''),
            SelectableText(
              'Kaynak: ${ingredientSource!['sourceUrl']}',
              style: const TextStyle(fontSize: 12),
            ),
            const Text(
              'Ambalajındaki listeyle karşılaştır; farklıysa aşağıdan düzelt.',
              style: TextStyle(fontSize: 12),
            ),
          ],
          if (ingredientSearchMessage != null && ingredientSource == null)
            Text(ingredientSearchMessage!),
          if (ingredientSource == null && currentIngredients().isEmpty)
            OutlinedButton.icon(
              onPressed: busy || ingredientSearchBusy
                  ? null
                  : findWebIngredients,
              icon: const Icon(Icons.travel_explore),
              label: const Text('İnternette yeniden ara'),
            ),
        ],
      ),
    ),
  );

  Future<bool> checkIngredients() async {
    final values = currentIngredients();
    if (values.isEmpty) {
      setState(
        () => alertError =
            'Önce etiketten okunan içerikleri kontrol et veya elle gir.',
      );
      return false;
    }
    setState(() {
      checking = true;
      alertError = null;
    });
    try {
      final result = await api.request('check', widget.session, {
        'ingredients': values,
        ...sourceConfirmation(),
      });
      if (!mounted) return false;
      if (jsonEncode(values) != jsonEncode(currentIngredients())) return false;
      setState(() {
        personalAlerts = result;
        checkedIngredients = jsonEncode(values);
      });
      return true;
    } on AuthException catch (e) {
      if (mounted) setState(() => alertError = e.message);
      return false;
    } catch (_) {
      if (mounted) {
        setState(
          () => alertError = 'Kişisel kontrol tamamlanamadı. Ürün hakkında güvenlik sonucu çıkarılamaz. Tekrar dene.',
        );
      }
      return false;
    } finally {
      if (mounted) setState(() => checking = false);
    }
  }

  Widget personalAlertCard() {
    final fresh = checkedIngredients == jsonEncode(currentIngredients());
    final data = fresh ? personalAlerts : null;
    final rows = data?['reportedMatches'] as List? ?? [];
    return Card(
      color: rows.isNotEmpty
          ? const Color(0xFFFFE8DE)
          : const Color(0xFFF1F0E9),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  rows.isNotEmpty
                      ? Icons.warning_amber_rounded
                      : Icons.fact_check_outlined,
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Sana özel içerik kontrolü',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              data?['warning'] as String? ?? 'İçerik listesini değiştirdiğinde kişisel kontrolü yeniden çalıştır. Henüz kontrol edilmemesi ürünün güvenli olduğu anlamına gelmez.',
            ),
            for (final row in rows)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  '${row['ingredientName']} — ${row['type'] == 'reported_allergy' ? 'Alerji bildiriminde var' : 'Hassasiyet bildiriminde var'}',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
            const SizedBox(height: 10),
            Text(
              data?['disclaimer'] as String? ?? 'Kendi kaydettiğin bildirimlerle karşılaştırılır. Bu bilgiler ortak ürün sayfasında paylaşılmaz.',
              style: const TextStyle(fontSize: 12),
            ),
            if (alertError != null)
              Text(
                alertError!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            OutlinedButton.icon(
              onPressed: busy || checking ? null : checkIngredients,
              icon: const Icon(Icons.refresh),
              label: Text(
                checking ? 'Kontrol ediliyor…' : 'Bildirimlerimle karşılaştır',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> save() async {
    // An empty list is looked up on the internet before asking the user to type it.
    if (currentIngredients().isEmpty &&
        brand.text.trim().isNotEmpty &&
        name.text.trim().isNotEmpty) {
      await findWebIngredients();
      if (!mounted) return;
      if (currentIngredients().isNotEmpty) {
        // The filled-in list is shown first; saving needs a fresh confirmation.
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'İçerikler internetten bulunup dolduruldu. Listeye göz atıp yeniden onayla.',
            ),
          ),
        );
        return;
      }
    }
    final values = currentIngredients();
    if (brand.text.trim().isEmpty ||
        name.text.trim().isEmpty ||
        category == null ||
        values.isEmpty) {
      setState(() => error = 'Marka, ürün adı, kategori ve içerikleri doldur.');
      return;
    }
    if (checkedIngredients != jsonEncode(values) || personalAlerts == null) {
      if (!await checkIngredients() || !mounted) return;
    }
    if ((personalAlerts?['reportedMatches'] as List? ?? []).isNotEmpty) {
      final share = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Kişisel içerik uyarın var'),
          content: const Text(
            'Bu ürün bildirdiğin içeriklerden birini içeriyor. Kataloğa eklemek bir kullanım önerisi değildir. Yalnızca ürün bilgileri paylaşılacak; kişisel uyarın ve bildirimlerin gizli kalır.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Geri dön'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Ürün sayfasını oluştur'),
            ),
          ],
        ),
      );
      if (share != true || !mounted) return;
    }
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final result = await api.request('confirm', widget.session, {
        'confirmed': confirmed,
        ...sourceConfirmation(),
        // Without a token the server looks the picture up itself, unless it was removed.
        if (webImage != null) 'imageToken': webImage!['token'],
        if (webImage != null) 'imageConfirmed': true,
        if (imageDeclined) 'imageDeclined': true,
        if (webImage == null && ownImageBytes != null && useOwnImage)
          'ownImage': {'base64': base64Encode(ownImageBytes!)},
        'brand': brand.text.trim(),
        'name': name.text.trim(),
        'category': category,
        'ingredients': values,
      });
      if (mounted) {
        final notes = [
          if (result['formulaDiffers'] == true) result['message'] as String,
        ];
        if (notes.isNotEmpty) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(notes.join(' '))));
        }
        Navigator.of(context).pop(result['productId'] as String);
      }
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    } catch (_) {
      if (mounted) {
        setState(
          () => error =
              'Kayıt tamamlanamadı. Yeniden denersen aynı kayıt çoğaltılmaz.',
        );
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Widget photo(int index, String title, String subtitle) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(subtitle),
          const SizedBox(height: 12),
          if (images[index] != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.memory(
                images[index]!,
                height: 180,
                width: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(height: 8),
          ],
          Wrap(
            spacing: 8,
            children: [
              OutlinedButton.icon(
                onPressed: busy || picking
                    ? null
                    : () => pick(index, ImageSource.camera),
                icon: const Icon(Icons.photo_camera_outlined),
                label: const Text('Fotoğraf çek'),
              ),
              TextButton.icon(
                onPressed: busy || picking
                    ? null
                    : () => pick(index, ImageSource.gallery),
                icon: const Icon(Icons.photo_library_outlined),
                label: const Text('Galeriden seç'),
              ),
              if (images[index] != null)
                IconButton(
                  tooltip: 'Fotoğrafı kaldır',
                  onPressed: busy || picking
                      ? null
                      : () => setState(() {
                          images[index] = null;
                          ownImageBytes = null;
                          reviewed = false;
                          confirmed = false;
                        }),
                  icon: const Icon(Icons.close),
                ),
            ],
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Ürün tara')),
    body: SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Ambalajdan kataloğa',
            style: TextStyle(fontFamily: 'DermoDisplay', fontSize: 30),
          ),
          const SizedBox(height: 8),
          const Text(
            'Ürünün önünü ve içerik etiketini net çek. Aynı ürüne ait en fazla iki fotoğraf ekleyebilirsin. Yüzünü veya kişisel bilgi içeren alanları fotoğrafa dahil etme.',
          ),
          const SizedBox(height: 16),
          photo(0, 'Ürün ambalajı', 'Marka, ürün adı ve varyant görünsün.'),
          photo(
            1,
            'İçerik etiketi',
            'Ingredients / İçindekiler başlığı ve listenin tamamı okunabilsin. İçerikler yalnızca bu fotoğrafın metninden çıkarılır.',
          ),
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: consent,
            onChanged: busy
                ? null
                : (v) => setState(() => consent = v ?? false),
            title: const Text(
              'Seçtiğim ürün fotoğraflarının okunmak üzere Groq’a gönderilmesini onaylıyorum.',
            ),
            subtitle: const Text(
              'DermoSense fotoğrafları veritabanına kaydetmez. Bu taramada cilt profilin ve özel ürün geçmişin gönderilmez.',
            ),
          ),
          FilledButton.icon(
            onPressed:
                !busy && !picking && consent && images.any((i) => i != null)
                ? scan
                : null,
            icon: const Icon(Icons.document_scanner_outlined),
            label: Text(busy ? 'İşleniyor…' : 'Fotoğrafları tara'),
          ),
          TextButton(
            onPressed: busy
                ? null
                : () => setState(() {
                    reviewed = true;
                    error = null;
                  }),
            child: const Text('Marka ve ürün adını elle gir'),
          ),
          if (busy)
            const Padding(
              padding: EdgeInsets.all(16),
              child: LinearProgressIndicator(),
            ),
          if (error != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Text(
                error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          if (reviewed) ...[
            const SizedBox(height: 24),
            const Text(
              'Sonucu kontrol et',
              style: TextStyle(fontFamily: 'DermoDisplay', fontSize: 26),
            ),
            const SizedBox(height: 8),
            Text(warning ?? 'Okunan bilgileri ambalajla karşılaştırıp düzelt.'),
            if (labelReadingMessage != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(labelReadingMessage!),
              ),
            if (labelPhotoIndex != null) ...[
              const SizedBox(height: 12),
              const Text(
                'Karşılaştır: çektiğin içerik etiketi',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              Image.memory(
                images[labelPhotoIndex!]!,
                height: 260,
                fit: BoxFit.contain,
              ),
              ExpansionTile(
                title: const Text('Telefonda okunan ham metin'),
                children: [
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: SelectableText(
                      labelTranscript.isEmpty
                          ? 'Etiket okunamadı; içerik tahmin edilmedi.'
                          : labelTranscript,
                    ),
                  ),
                ],
              ),
            ],
            if (identificationMessage != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(identificationMessage!),
              ),
            internetIngredientCard(),
            personalAlertCard(),
            if (matches.isNotEmpty) ...[
              const SizedBox(height: 16),
              const Text(
                'Katalogda benzer kayıtlar var. Aynı ürün ve varyantsa mevcut kaydı açabilirsin.',
              ),
              for (final match in matches)
                ListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text('${match['brand']} · ${match['name']}'),
                  trailing: const Icon(Icons.arrow_forward),
                  onTap: busy
                      ? null
                      : () => Navigator.of(context).pop(match['id'] as String),
                ),
            ],
            const SizedBox(height: 16),
            TextField(
              controller: brand,
              enabled: !busy,
              maxLength: 100,
              decoration: const InputDecoration(labelText: 'Marka'),
              onChanged: (_) => setState(() {
                confirmed = false;
                invalidateWebIngredients();
                clearWebImage();
              }),
            ),
            TextField(
              controller: name,
              enabled: !busy,
              maxLength: 160,
              decoration: const InputDecoration(
                labelText: 'Tam ürün adı / varyant / boyut',
              ),
              onChanged: (_) => setState(() {
                confirmed = false;
                invalidateWebIngredients();
                clearWebImage();
              }),
            ),
            DropdownButtonFormField<String>(
              initialValue: category,
              key: ValueKey(category),
              decoration: const InputDecoration(labelText: 'Kategori'),
              items: categories.entries
                  .map(
                    (e) => DropdownMenuItem(value: e.key, child: Text(e.value)),
                  )
                  .toList(),
              onChanged: busy
                  ? null
                  : (v) => setState(() {
                      category = v;
                      confirmed = false;
                    }),
            ),
            const SizedBox(height: 16),
            if (imageBusy ||
                webImageBytes != null ||
                imageMessage != null ||
                ownImageBusy ||
                ownImageBytes != null ||
                frontPhotoIndex() != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Ürün görseli',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (webImageBytes == null &&
                          ownImageBytes == null &&
                          !ownImageBusy &&
                          frontPhotoIndex() != null)
                        TextButton(
                          onPressed: busy ? null : prepareOwnImage,
                          child: const Text(
                            'İstersen çektiğin fotoğrafı önizle',
                          ),
                        ),
                      if (imageBusy) ...[
                        const LinearProgressIndicator(),
                        const Text('İnternette ürün görseli aranıyor…'),
                      ],
                      if (webImageBytes != null) ...[
                        Image.memory(
                          webImageBytes!,
                          height: 220,
                          width: double.infinity,
                          fit: BoxFit.contain,
                        ),
                        Text(webImage!['sourceTitle'] as String? ?? ''),
                        const SizedBox(height: 6),
                        SelectableText(
                          'Kaynak: ${webImage!['sourcePage']}',
                          style: const TextStyle(fontSize: 11),
                        ),
                        TextButton(
                          onPressed: busy
                              ? null
                              : () => setState(() {
                                  clearWebImage();
                                  imageDeclined = true;
                                  imageMessage = 'Bu görsel kullanılmayacak.';
                                }),
                          child: const Text('Bu görsel yanlış, kullanma'),
                        ),
                      ] else if (ownImageBusy) ...[
                        const LinearProgressIndicator(),
                        const Text('Fotoğraf önizlemesi hazırlanıyor…'),
                      ] else if (ownImageBytes != null) ...[
                        Container(
                          color: Colors.white,
                          child: Image.memory(
                            ownImageBytes!,
                            height: 220,
                            width: double.infinity,
                            fit: BoxFit.contain,
                          ),
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          value: useOwnImage,
                          onChanged: busy
                              ? null
                              : (v) => setState(() => useOwnImage = v),
                          title: const Text('Ürün görseli olarak kullan'),
                        ),
                      ] else if (imageMessage != null)
                        Text(imageMessage!),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 16),
            TextField(
              controller: ingredients,
              enabled: !busy,
              minLines: 5,
              maxLines: 12,
              maxLength: 18000,
              decoration: const InputDecoration(
                labelText: 'İçerikler',
                helperText: 'Her satıra bir INCI adı yaz. Okunmayan içerikleri etiketten tamamla.',
              ),
              onChanged: (_) => setState(() {
                confirmed = false;
                personalAlerts = null;
                checkedIngredients = null;
                alertError = null;
              }),
            ),
            CheckboxListTile(
              contentPadding: EdgeInsets.zero,
              value: confirmed,
              onChanged: busy
                  ? null
                  : (v) => setState(() => confirmed = v ?? false),
              title: const Text(
                'Ürün adını, varyantını ve içerikleri ambalajla karşılaştırıp düzelttim.',
              ),
              subtitle: const Text(
                'Kayıt ortak katalogda “kullanıcı onaylı tarama” olarak görünür. Cilt tipine uygunluk atanmaz; içerik listesinin eksiksizliği garanti edilmez.',
              ),
            ),
            FilledButton.icon(
              onPressed:
                  !busy &&
                      !checking &&
                      !imageBusy &&
                      !ingredientSearchBusy &&
                      confirmed
                  ? save
                  : null,
              icon: const Icon(Icons.playlist_add_check),
              label: const Text('Onayla ve ortak ürün sayfasını aç'),
            ),
          ],
          const SizedBox(height: 16),
          TextButton(
            onPressed: busy ? null : () => Navigator.of(context).pop(),
            child: const Text('Vazgeç, isimle arayayım'),
          ),
        ],
      ),
    ),
  );
}
