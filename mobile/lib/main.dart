import 'dart:convert';
import 'dart:math' as math;

import 'catalogue.dart';
import 'auth.dart';
import 'community.dart';
import 'favorites_page.dart';
import 'discovery_filter.dart';
import 'ingredient_care.dart';
import 'product_ingredient_list.dart';
import 'usage_dates.dart';
import 'product_scan.dart';
export 'catalogue.dart';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const sage = Color(0xFF416554);
const ink = Color(0xFF343B3D);
const peach = Color(0xFFE9C5AE);
const background = Color(0xFFFAF8F3);
const muted = Color(0xFF7E8179);
const coral = Color(0xFFAA6E59);
const skinCodes = {
  'Karma': 'combination',
  'Yağlı': 'oily',
  'Kuru': 'dry',
  'Normal': 'normal',
};
const sensitivityLabels = {
  'none': 'Hiç',
  'low': 'Hafif',
  'medium': 'Orta',
  'high': 'Yüksek',
};
const skinTypes = ['Karma', 'Yağlı', 'Kuru', 'Normal'];
void main() => runApp(const DermoSenseApp());

// Fictional catalogue: labels and ingredient lists are demonstration data.
const demoProducts = [
  Product('p1', 'Nazik Yüz Temizleyici', 'Luma Lab', 'Temizleyici', [
    'Aqua',
    'Glycerin',
    'Coco-Glucoside',
    'Panthenol',
    'Citric Acid',
  ], Color(0xFFE3D9F5)),
  Product('p2', 'Günlük Nemlendirici', 'Nera Care', 'Nemlendirici', [
    'Aqua',
    'Glycerin',
    'Niacinamide',
    'Squalane',
    'Panthenol',
  ], Color(0xFFD9EDE7)),
  Product('p3', 'Hafif Güneş Koruyucu', 'Solis Studio', 'Güneş koruyucu', [
    'Aqua',
    'Glycerin',
    'Dimethicone',
    'Parfum',
    'Phenoxyethanol',
  ], Color(0xFFF6E6CB)),
  Product('p4', 'Arındırıcı Yıkama Jeli', 'Luma Lab', 'Temizleyici', [
    'Aqua',
    'Salicylic Acid',
    'Glycerin',
    'Parfum',
    'Citric Acid',
  ], Color(0xFFDAE6F7)),
  Product('p5', 'Bariyer Bakım Kremi', 'Nera Care', 'Nemlendirici', [
    'Aqua',
    'Glycerin',
    'Ceramide NP',
    'Squalane',
    'Cholesterol',
  ], Color(0xFFF1DBE5)),
  Product('p6', 'Misel Temizleme Suyu', 'Mira Skin', 'Temizleyici', [
    'Aqua',
    'Glycerin',
    'Poloxamer 184',
    'Parfum',
    'Panthenol',
  ], Color(0xFFE1EAF3)),
];

class Review {
  final String productId, skin, text;
  final String? id, authorName, sensitivityLevel;
  final int? rating, usageDays;
  final bool? usageOngoing;
  final bool mine;
  final bool fromExperience;
  final bool? positive;
  Review(
    this.productId,
    this.skin,
    this.text, {
    this.id,
    this.authorName,
    this.sensitivityLevel,
    this.rating,
    this.usageDays,
    this.usageOngoing,
    this.mine = false,
    this.fromExperience = false,
    this.positive,
  });
  factory Review.remote(Map<String, dynamic> data) => Review(
    data['productId'] as String,
    skinCodes.entries.firstWhere((e) => e.value == data['skinType']).key,
    data['comment'] as String,
    id: data['id'] as String,
    authorName: data['authorName'] as String?,
    sensitivityLevel: data['sensitivityLevel'] as String?,
    rating: data['rating'] as int,
    usageDays: data['usageDays'] as int?,
    usageOngoing: data['usageOngoing'] as bool?,
    mine: data['mine'] == true,
    fromExperience: data['fromExperience'] == true,
    positive: data['experience'] == null || data['experience'] == 'neutral'
        ? null
        : data['experience'] == 'positive',
  );
  Map<String, dynamic> toJson() => {
    'product': productId,
    'skin': skin,
    'text': text,
    'fromExperience': fromExperience,
    'positive': positive,
  };
}

final sampleReviews = [
  Review(
    'p1',
    'Karma',
    'Temizleme hissini beğendim. Kendi rutinimde kullanmaya devam ediyorum.',
  ),
  Review(
    'p1',
    'Kuru',
    'Bende kullanımdan sonra gerginlik oldu. Daha seyrek kullandım.',
  ),
  Review(
    'p2',
    'Yağlı',
    'Dokusu benim için hafifti. Makyaj altında da denedim.',
  ),
  Review('p2', 'Karma', 'Kendi deneyimimde nemlendirmesinden memnun kaldım.'),
  Review(
    'p3',
    'Yağlı',
    'Cildimde ağır hissettirdi. Benim için uygun bir deneyim olmadı.',
  ),
  Review('p3', 'Normal', 'Dokusu hoşuma gitti. Bu yalnızca kendi deneyimim.'),
  Review(
    'p4',
    'Yağlı',
    'İlk kullanımda rahat hissettim; uzun vadede henüz değerlendiremiyorum.',
  ),
  Review('p4', 'Kuru', 'Bende kuruluk hissi oldu, kullanmayı bıraktım.'),
  Review('p5', 'Kuru', 'Rutinime eklediğimde nem hissinden memnun kaldım.'),
  Review(
    'p6',
    'Karma',
    'Kullandığım günlerde yanma hissettim ve devam etmedim.',
  ),
];

class DermoSenseApp extends StatefulWidget {
  const DermoSenseApp({
    super.key,
    this.useDemoCatalogue = const bool.fromEnvironment('USE_DEMO_CATALOGUE'),
    this.catalogueLoader,
  });
  final bool useDemoCatalogue;
  final Future<List<Product>> Function()? catalogueLoader;
  @override
  State<DermoSenseApp> createState() => _DermoSenseAppState();
}

class _DermoSenseAppState extends State<DermoSenseApp> {
  final authApi = AuthApi();
  final community = CommunityApi();
  String sensitivityLevel = 'none';
  String? accountError;
  bool profileBusy = false;
  bool profileSaved = false;
  String? savedSkinCode;
  bool discoverForSkin = true;
  bool get hasDiscoveryProfile =>
      !widget.useDemoCatalogue &&
      account != null &&
      profileSaved &&
      savedSkinCode != null &&
      accountError == null;
  String? get discoverySkinCode =>
      hasDiscoveryProfile && discoverForSkin ? savedSkinCode : null;
  String get savedSkinLabel =>
      skinCodes.entries
          .where((e) => e.value == savedSkinCode)
          .firstOrNull
          ?.key ??
      skin;
  AuthSession? account;
  bool accountBusy = false;
  List<Product> products = [];
  bool catalogueLoading = true;
  String? catalogueError;
  String get storageKey => widget.useDemoCatalogue
      ? 'dermosense.v1'
      : account == null
      ? 'dermosense.guest.v1'
      : 'dermosense.user.${account!.userId}.v1';
  List<Review> get catalogueReviews =>
      widget.useDemoCatalogue ? sampleReviews : [];
  int tab = 0;
  String skin = 'Karma', name = '', query = '', category = 'Tümü';
  bool sensitive = false, ready = false;
  final Map<String, bool> history = {};
  final Map<String, UsageDates> usageDates = {};
  final Set<String> favorites = {}, favoriteBusy = {};
  final Map<String, String> experienceNotes = {};
  final messengerKey = GlobalKey<ScaffoldMessengerState>();
  final List<Review> ownReviews = [];
  SharedPreferences? prefs;
  final searchController = TextEditingController();
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    initialize();
  }

  Future<void> initialize() async {
    await loadCatalogue();
    await load();
  }

  Future<void> loadCatalogue() async {
    if (mounted) {
      setState(() {
        catalogueLoading = true;
        catalogueError = null;
      });
    }
    try {
      final loaded = widget.useDemoCatalogue
          ? demoProducts
          : await (widget.catalogueLoader ?? fetchCatalogue)();
      if (mounted) setState(() => products = loaded);
    } catch (_) {
      if (mounted) {
        setState(
          () => catalogueError = 'Ürünlere bağlanılamadı. Sunucunun çalıştığını kontrol edip tekrar dene.',
        );
      }
    } finally {
      if (mounted) setState(() => catalogueLoading = false);
    }
  }

  void resetAccountData() {
    history.clear();
    usageDates.clear();
    favorites.clear();
    favoriteBusy.clear();
    experienceNotes.clear();
    ownReviews.clear();
    name = account?.displayName ?? '';
    skin = 'Karma';
    sensitive = false;
    sensitivityLevel = 'none';
    profileSaved = false;
    savedSkinCode = null;
    discoverForSkin = true;
    accountError = null;
  }

  Future<bool> requireAccount(BuildContext context) async {
    if (widget.useDemoCatalogue || account != null) return true;
    final session = await Navigator.of(context).push<AuthSession>(
      MaterialPageRoute(builder: (_) => AuthPage(api: authApi)),
    );
    if (session == null || !mounted) return false;
    setState(() {
      account = session;
      resetAccountData();
    });
    await load();
    return mounted;
  }

  Future<void> openProductScan(BuildContext context) async {
    if (!await requireAccount(context) || !context.mounted || account == null) {
      return;
    }
    final productId = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => ProductScanPage(session: account!)),
    );
    if (productId == null || !mounted || !context.mounted) return;
    await loadCatalogue();
    if (!mounted || !context.mounted) return;
    setState(() {
      discoverForSkin = false;
      category = 'Tümü';
      query = '';
    });
    final matching = products.where((p) => p.id == productId).toList();
    if (matching.isNotEmpty) {
      await details(context, matching.first);
    } else {
      messengerKey.currentState?.showSnackBar(
        const SnackBar(
          content: Text(
            'Kayıt tamamlandı. Kataloğu yenileyerek ürünü bulabilirsin.',
          ),
        ),
      );
    }
  }

  Future<void> signOut() async {
    if (account == null || accountBusy) return;
    setState(() => accountBusy = true);
    bool remoteLogout = true;
    try {
      await authApi.logout(account!);
    } catch (_) {
      remoteLogout = false;
    }
    if (!mounted) return;
    setState(() {
      account = null;
      accountBusy = false;
      resetAccountData();
      tab = 0;
    });
    await load();
    if (!remoteLogout && mounted) {
      message(
        'Bu cihazda çıkış yapıldı. Sunucudaki oturum süre sonunda kapanacak.',
      );
    }
  }

  Widget accountPrompt(BuildContext context) => ListView(
    padding: const EdgeInsets.all(24),
    children: [
      const SizedBox(height: 30),
      heading(
        'Sana ait bir hesap.',
        'Cilt profilini ve deneyimlerini kendi hesabınla kullan.',
      ),
      const SizedBox(height: 24),
      FilledButton.icon(
        onPressed: () => requireAccount(context),
        icon: const Icon(Icons.person_outline),
        label: const Text('Giriş yap / Kayıt ol'),
      ),
      TextButton(
        onPressed: () => setState(() => tab = 0),
        child: const Text('Ürünleri keşfet'),
      ),
    ],
  );

  Future<void> load() async {
    if (!widget.useDemoCatalogue) {
      final session = account;
      if (session == null) {
        if (mounted) setState(() => ready = true);
        return;
      }
      try {
        final data = await Future.wait([
          community.request('GET', '/me/profile', session: session),
          community.request('GET', '/me/history', session: session),
          community.request('GET', '/me/reviews', session: session),
          community.request('GET', '/me/favorites', session: session),
        ]);
        if (!mounted || account != session) return;
        setState(() {
          name = data[0]['displayName'] as String;
          final code = data[0]['skinType'];
          profileSaved = code != null;
          savedSkinCode = code as String?;
          skin =
              skinCodes.entries
                  .where((e) => e.value == code)
                  .firstOrNull
                  ?.key ??
              'Karma';
          sensitivityLevel =
              data[0]['sensitivityLevel'] as String? ??
              (data[0]['isSensitive'] == true ? 'unknown' : 'none');
          sensitive = data[0]['isSensitive'] == true;
          history.clear();
          usageDates.clear();
          favorites
            ..clear()
            ..addAll(List<String>.from(data[3]['productIds'] as List));
          experienceNotes.clear();
          ownReviews.clear();
          for (final row in data[1]['history'] as List) {
            if (row['experience'] == 'neutral') continue;
            usageDates[row['productId'] as String] = UsageDates.fromJson(
              Map<String, dynamic>.from(row),
            );
            history[row['productId'] as String] =
                row['experience'] == 'positive';
            experienceNotes[row['productId'] as String] =
                row['privateNote'] as String;
          }
          ownReviews.addAll(
            (data[2]['reviews'] as List).map(
              (r) => Review.remote(Map<String, dynamic>.from(r)),
            ),
          );
          accountError = null;
        });
      } catch (e) {
        if (mounted) {
          setState(
            () => accountError = e is AuthException
                ? e.message
                : 'Hesap verilerin alınamadı. Tekrar dene.',
          );
        }
      }
      if (mounted) setState(() => ready = true);
      return;
    }
    resetAccountData();
    prefs = await SharedPreferences.getInstance();
    try {
      final data = jsonDecode(
        prefs!.getString(storageKey) ?? '{}',
      ) as Map<String, dynamic>;
      name = data['name'] as String? ?? account?.displayName ?? '';
      skin = skinTypes.contains(data['skin'])
          ? data['skin'] as String
          : 'Karma';
      sensitive = data['sensitive'] == true;
      final records = data['history'] as Map<String, dynamic>? ?? {};
      for (final e in records.entries) {
        if (e.value is bool) {
          history[e.key] = e.value as bool;
        }
      }
      final notes = data['experienceNotes'] as Map<String, dynamic>? ?? {};
      for (final e in notes.entries) {
        if (e.value is String) experienceNotes[e.key] = e.value as String;
      }
      for (final r in data['reviews'] as List? ?? []) {
        ownReviews.add(
          Review(
            r['product'],
            r['skin'],
            r['text'],
            mine: true,
            fromExperience: r['fromExperience'] == true,
            positive: r['positive'] as bool?,
          ),
        );
      }
    } catch (_) {
      /* Invalid local demo data is ignored. */
    }
    if (mounted) setState(() => ready = true);
  }

  Future<void> save() async {
    if (!widget.useDemoCatalogue) return;
    try {
      await prefs?.setString(
        storageKey,
        jsonEncode({
          'name': name,
          'skin': skin,
          'sensitive': sensitive,
          'history': history,
          'experienceNotes': experienceNotes,
          'reviews': ownReviews.map((r) => r.toJson()).toList(),
        }),
      );
    } catch (_) {
      if (mounted) {
        message('Kayıt cihazda saklanamadı. Depolama ayarlarını kontrol et.');
      }
    }
  }

  Future<void> saveRemoteProfile() async {
    if (account == null) throw const AuthException('Önce giriş yap.');
    final submittedSkinCode = skinCodes[skin];
    await community.request(
      'PUT',
      '/me/profile',
      session: account,
      body: {
        'displayName': name.trim(),
        'skinType': submittedSkinCode,
        'sensitivityLevel': sensitivityLevel,
      },
    );
    profileSaved = true;
    savedSkinCode = submittedSkinCode;
  }

  Future<List<Review>> fetchReviews(Product p, {bool matching = false}) async {
    final data = await community.request(
      'GET',
      '/products/${p.id}/reviews${matching ? '?skinType=${skinCodes[skin]}' : ''}',
      session: account,
    );
    return (data['reviews'] as List)
        .map((r) => Review.remote(Map<String, dynamic>.from(r)))
        .toList();
  }

  Widget ratingPicker(int? rating, ValueChanged<int> choose) => Wrap(
    crossAxisAlignment: WrapCrossAlignment.center,
    children: [
      for (int i = 1; i <= 5; i++)
        IconButton(
          tooltip: '$i yıldız',
          onPressed: () => choose(i),
          icon: Icon(
            i <= (rating ?? 0)
                ? Icons.star_rounded
                : Icons.star_outline_rounded,
            color: coral,
          ),
        ),
    ],
  );

  Future<void> removeHistory(Product p) async {
    try {
      if (!widget.useDemoCatalogue) {
        await community.request(
          'DELETE',
          '/me/history/${p.id}',
          session: account,
        );
      }
      if (!mounted) return;
      setState(() {
        history.remove(p.id);
        usageDates.remove(p.id);
        experienceNotes.remove(p.id);
      });
      await save();
      message('Özel geçmişinden kaldırıldı. Paylaştığın yorum korunur.');
    } catch (e) {
      message(
        e is AuthException ? e.message : 'Geçmiş silinemedi. Tekrar dene.',
      );
    }
  }

  Future<void> openFavorites(BuildContext context) async {
    if (!await requireAccount(context) || !context.mounted || account == null) {
      return;
    }
    final session = account!;
    await Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => FavoritesPage(
          session: session,
          api: community,
          loadProducts: widget.catalogueLoader ?? fetchCatalogue,
          onFavoritesChanged: (ids) {
            if (!mounted || account != session) return;
            setState(
              () => favorites
                ..clear()
                ..addAll(ids),
            );
          },
          openProduct: (pageContext, product) => details(pageContext, product),
        ),
      ),
    );
  }

  Future<void> toggleFavorite(BuildContext context, Product product) async {
    if (!await requireAccount(context) || !mounted) return;
    final session = account!;
    if (favoriteBusy.contains(product.id)) return;
    final remove = favorites.contains(product.id);
    setState(() => favoriteBusy.add(product.id));
    try {
      await community.request(
        remove ? 'DELETE' : 'PUT',
        '/me/favorites/${product.id}',
        session: session,
      );
      if (!mounted || account != session) return;
      setState(() {
        if (remove) {
          favorites.remove(product.id);
        } else {
          favorites.add(product.id);
        }
      });
    } catch (e) {
      if (mounted && account == session) {
        message(e is AuthException ? e.message : 'Favori kaydedilemedi.');
      }
    } finally {
      if (mounted && account == session) {
        setState(() => favoriteBusy.remove(product.id));
      }
    }
  }

  Widget favoriteButton(
    BuildContext context,
    Product product, {
    VoidCallback? refresh,
  }) => IconButton(
    tooltip: favorites.contains(product.id)
        ? 'Favorilerimden kaldır'
        : 'Favorilerime ekle',
    onPressed: favoriteBusy.contains(product.id)
        ? null
        : () async {
            await toggleFavorite(context, product);
            refresh?.call();
          },
    style: IconButton.styleFrom(
      backgroundColor: Colors.white.withValues(alpha: .9),
    ),
    icon: Icon(
      favorites.contains(product.id)
          ? Icons.favorite_rounded
          : Icons.favorite_border_rounded,
      color: coral,
      size: 22,
    ),
  );

  void message(String text) =>
      messengerKey.currentState?.showSnackBar(SnackBar(content: Text(text)));
  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      useMaterial3: true,
      fontFamily: 'Manrope',
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: const Size(48, 50),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          textStyle: const TextStyle(
            fontFamily: 'Manrope',
            fontWeight: FontWeight.w600,
            fontSize: 13,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(48, 48),
          side: const BorderSide(color: Color(0xFFDDE1D7)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: background,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
      ),
      colorScheme: ColorScheme.fromSeed(seedColor: sage, surface: background),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: ink, height: 1.4),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: const Color(0xFFFFFEFA),
        indicatorColor: const Color(0xFFEADBD3),
        height: 74,
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(
            fontFamily: 'Manrope',
            fontSize: 10,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      chipTheme: ChipThemeData(
        side: const BorderSide(color: Color(0xFFDFE4DB)),
        selectedColor: const Color(0xFFDDE8DC),
        backgroundColor: background,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      scaffoldBackgroundColor: background,
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: sage,
        centerTitle: false,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: const Color(0xFFFFFEFA),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: Color(0xFFE8E9E0)),
        ),
      ),
    );
    return MaterialApp(
      title: 'DermoSense',
      scaffoldMessengerKey: messengerKey,
      debugShowCheckedModeBanner: false,
      theme: theme,
      home: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              toolbarHeight: 62,
              scrolledUnderElevation: 0,
              titleSpacing: 22,
              title: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(
                    width: 25,
                    height: 25,
                    child: CustomPaint(painter: SenseMark()),
                  ),
                  const SizedBox(width: 9),
                  const Text(
                    'dermosense',
                    style: TextStyle(
                      fontFamily: 'DermoDisplay',
                      fontSize: 27,
                      letterSpacing: -.8,
                      color: ink,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 3, top: 12),
                    width: 5,
                    height: 5,
                    decoration: const BoxDecoration(
                      color: coral,
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
              actions: [
                if (!widget.useDemoCatalogue)
                  IconButton(
                    tooltip: 'Fotoğraftan ürün tara',
                    onPressed: () => openProductScan(context),
                    icon: const Icon(Icons.document_scanner_outlined),
                  ),
                Padding(
                  padding: const EdgeInsets.only(right: 22),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: const Color(0xFFE3DED4)),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'DEMO',
                      style: TextStyle(
                        fontSize: 9,
                        letterSpacing: 1.3,
                        color: muted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            body: !ready
                ? const Center(child: CircularProgressIndicator())
                : Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 880),
                      child: [
                        home(context),
                        historyPage(context),
                        profile(context),
                      ][tab],
                    ),
                  ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: tab,
              onDestinationSelected: (v) => setState(() => tab = v),
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.explore_outlined),
                  selectedIcon: Icon(Icons.explore),
                  label: 'Keşfet',
                ),
                NavigationDestination(
                  icon: Icon(Icons.history),
                  label: 'Ürün geçmişim',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: 'Cilt profilim',
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget heading(String title, String subtitle) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        title,
        style: const TextStyle(
          fontFamily: 'DermoDisplay',
          fontSize: 31,
          color: ink,
          height: 1.15,
          letterSpacing: -.6,
        ),
      ),
      const SizedBox(height: 8),
      Text(
        subtitle,
        style: const TextStyle(fontSize: 12, color: muted, height: 1.6),
      ),
    ],
  );
  Widget eyebrow(String text, {Color color = muted}) => Text(
    text,
    style: TextStyle(
      fontSize: 9,
      letterSpacing: 1.5,
      fontWeight: FontWeight.w700,
      color: color,
    ),
  );
  Widget notice(String text, {IconData icon = Icons.info_outline}) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: const Color(0xFFF0F1EB),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: sage),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 11,
              color: Color(0xFF69746A),
              height: 1.6,
            ),
          ),
        ),
      ],
    ),
  );
  Widget pill(
    String label, {
    Color fill = const Color(0xFFEDF0E8),
    Color color = sage,
  }) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: fill,
      borderRadius: BorderRadius.circular(30),
    ),
    child: Text(
      label,
      style: TextStyle(fontSize: 10, color: color, fontWeight: FontWeight.w600),
    ),
  );
  Widget home(BuildContext context) {
    final found = products
        .where(
          (p) => matchesDiscoveryProduct(
            name: p.name,
            brand: p.brand,
            category: p.category,
            skinTypes: p.skinTypes,
            query: query,
            selectedCategory: category,
            skinType: discoverySkinCode,
          ),
        )
        .toList();
    return ListView(
      key: const PageStorageKey('discover'),
      padding: const EdgeInsets.fromLTRB(22, 10, 22, 28),
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                name.isEmpty ? 'Merhaba, hoş geldin.' : 'Merhaba, $name.',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontSize: 12, color: muted),
              ),
            ),
            InkWell(
              borderRadius: BorderRadius.circular(22),
              onTap: () => setState(() => tab = 2),
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    pill(
                      widget.useDemoCatalogue
                          ? '$skin cilt${sensitive ? " · Hassas" : ""}'
                          : hasDiscoveryProfile
                          ? '$savedSkinLabel cilt'
                          : 'Cilt profilini oluştur',
                    ),
                    const SizedBox(width: 5),
                    const Icon(Icons.tune_rounded, size: 17, color: sage),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text.rich(
          TextSpan(
            children: [
              TextSpan(text: 'Cildin gibi,\n'),
              TextSpan(
                text: 'sana özel.',
                style: TextStyle(color: coral, fontStyle: FontStyle.italic),
              ),
            ],
          ),
          style: TextStyle(
            fontFamily: 'DermoDisplay',
            fontSize: 39,
            height: 1.06,
            letterSpacing: -.8,
            color: ink,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Benzer deneyimler. Daha bilinçli seçimler.',
          style: TextStyle(fontSize: 12, color: muted),
        ),
        if (!widget.useDemoCatalogue) ...[
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(
                label: const Text('Cilt tipime göre'),
                selected: discoverySkinCode != null,
                onSelected: (_) async {
                  if (!hasDiscoveryProfile) {
                    if (account == null && !await requireAccount(context)) {
                      return;
                    }
                    if (!mounted) return;
                    if (!hasDiscoveryProfile) {
                      setState(() => tab = 2);
                      message(
                        accountError ?? 'Cilt tipine göre keşfetmek için önce profilini kaydet.',
                      );
                      return;
                    }
                  }
                  setState(() => discoverForSkin = true);
                },
              ),
              ChoiceChip(
                label: const Text('Tüm ürünler'),
                selected: discoverySkinCode == null,
                onSelected: (_) => setState(() => discoverForSkin = false),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            discoverySkinCode == null
                ? 'Tüm cilt tiplerindeki ürünleri keşfet.'
                : '$savedSkinLabel cilt için listelenen ürünler. Bu filtre hassasiyet veya alerji değerlendirmesi içermez.',
            style: const TextStyle(fontSize: 11, color: muted),
          ),
        ],
        const SizedBox(height: 22),
        TextField(
          onChanged: (v) => setState(() => query = v),
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search_rounded, size: 23, color: sage),
            hintText: 'Ürün veya marka ara',
            hintStyle: const TextStyle(fontSize: 12, color: muted),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(vertical: 16),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFE5E4DD)),
            ),
          ),
        ),
        if (!widget.useDemoCatalogue)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: ActionChip(
              avatar: const Icon(Icons.favorite_border_rounded, size: 17),
              label: const Text('Favorilerim'),
              onPressed: () => openFavorites(context),
            ),
          ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: ['Tümü', 'Temizleyici', 'Nemlendirici', 'Güneş koruyucu']
                .map(
                  (c) => Padding(
                    padding: const EdgeInsets.only(right: 7),
                    child: ChoiceChip(
                      showCheckmark: false,
                      label: Text(
                        c,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: category == c ? Colors.white : muted,
                        ),
                      ),
                      selectedColor: ink,
                      selected: category == c,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 7,
                      ),
                      onSelected: (_) => setState(() => category = c),
                    ),
                  ),
                )
                .toList(),
          ),
        ),
        const SizedBox(height: 20),
        if (query.isEmpty && category == 'Tümü') ...[
          journalPrompt(context),
          const SizedBox(height: 24),
        ],
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              child: Text(
                discoverySkinCode != null
                    ? '$savedSkinLabel cilt için keşfet'
                    : 'Ürünleri keşfet',
                style: TextStyle(
                  fontFamily: 'DermoDisplay',
                  fontSize: 25,
                  letterSpacing: -.4,
                  color: ink,
                ),
              ),
            ),
            Text(
              '${found.length} ürün',
              style: const TextStyle(fontSize: 10, color: muted),
            ),
          ],
        ),
        const SizedBox(height: 13),
        if (catalogueLoading) const Center(child: CircularProgressIndicator()),
        if (catalogueError != null) ...[
          notice(catalogueError!),
          TextButton.icon(
            onPressed: loadCatalogue,
            icon: const Icon(Icons.refresh),
            label: const Text('Tekrar dene'),
          ),
        ],
        if (!catalogueLoading && catalogueError == null && found.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 35),
            child: Column(
              children: [
                const Icon(Icons.search_off_rounded, size: 38, color: muted),
                const SizedBox(height: 10),
                Text(
                  'Ürün bulunamadı. Başka bir ürün veya marka adı deneyebilirsin.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        LayoutBuilder(
          builder: (context, constraints) {
            final cols = constraints.maxWidth < 290
                ? 1
                : constraints.maxWidth > 650
                ? 3
                : 2;
            final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: cols,
                crossAxisSpacing: 12,
                mainAxisSpacing: 16,
                mainAxisExtent:
                    (widget.useDemoCatalogue ? 296 : 356) +
                    math.max(0, scale - 1) * 130,
              ),
              itemCount: found.length,
              itemBuilder: (_, i) => productCard(context, found[i]),
            );
          },
        ),
        const SizedBox(height: 18),
      ],
    );
  }

  Widget journalPrompt(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(22),
    onTap: () => setState(() => tab = 1),
    child: Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFF1E0D6),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 7,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 17, 0, 17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  eyebrow('BAKIM GÜNLÜĞÜN', color: coral),
                  const SizedBox(height: 7),
                  const Text(
                    'Her deneyim bir ipucu.',
                    style: TextStyle(
                      fontFamily: 'DermoDisplay',
                      fontSize: 21,
                      color: ink,
                      height: 1.15,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          history.isEmpty
                              ? 'İlk notunu ekle'
                              : '${history.length} kayıtlı ürününü incele',
                          style: const TextStyle(
                            fontSize: 11,
                            color: coral,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const Icon(Icons.arrow_forward, size: 16, color: coral),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            flex: 3,
            child: SizedBox(
              height: 130,
              child: CustomPaint(painter: JournalArt()),
            ),
          ),
        ],
      ),
    ),
  );
  Color productBackdrop(Product p) => const [
    Color(0xFFE7EDE5),
    Color(0xFFF4E3DF),
    Color(0xFFF3EDD9),
    Color(0xFFE3EBF2),
    Color(0xFFECE4EF),
    Color(0xFFE1EDEA),
  ][products.indexOf(p) % 6];
  Widget productArtwork(Product p, {double inset = 6}) {
    if (widget.useDemoCatalogue) {
      return CustomPaint(painter: CareIllustration(index: products.indexOf(p)));
    }
    Widget placeholder() => const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.image_outlined, size: 32, color: muted),
          SizedBox(height: 6),
          Text(
            'Fotoğraf gösterilemiyor',
            style: TextStyle(fontSize: 9, color: muted),
          ),
        ],
      ),
    );
    if (p.imageUrl == null) return placeholder();
    return Padding(
      padding: EdgeInsets.all(inset),
      child: Image.network(
        p.imageUrl!,
        fit: BoxFit.contain,
        semanticLabel: '${p.brand} ${p.name}',
        errorBuilder: (_, error, stackTrace) => placeholder(),
        loadingBuilder: (_, child, progress) => progress == null
            ? child
            : const Center(
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
      ),
    );
  }

  Future<void> showProductPhoto(BuildContext context, Product p) async {
    if (p.imageUrl == null) return;
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => Dialog.fullscreen(
        backgroundColor: background,
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 8, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${p.brand} · ${p.name}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 14, color: ink),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Fotoğrafı kapat',
                      onPressed: () => Navigator.pop(dialogContext),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 5,
                  child: SizedBox.expand(child: productArtwork(p, inset: 8)),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(20),
                child: Text(
                  'İki parmakla yakınlaştır',
                  style: TextStyle(fontSize: 12, color: muted),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget productPhotoHeader(BuildContext context, Product p) => Material(
    color: productBackdrop(p),
    borderRadius: BorderRadius.circular(24),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: p.imageUrl == null ? null : () => showProductPhoto(context, p),
      child: SizedBox(
        height: 310,
        child: Stack(
          children: [
            Positioned.fill(child: productArtwork(p, inset: 10)),
            if (p.imageUrl != null)
              Positioned(
                bottom: 12,
                right: 12,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .92),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.zoom_in_rounded, size: 17, color: sage),
                        SizedBox(width: 5),
                        Text(
                          'Büyüt',
                          style: TextStyle(fontSize: 11, color: sage),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    ),
  );

  Widget bottle(Product p, {double height = 112}) => Container(
    height: height,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      color: productBackdrop(p),
      borderRadius: BorderRadius.circular(18),
    ),
    child: SizedBox.expand(child: productArtwork(p)),
  );
  int reviewCount(Product p) => [
    ...ownReviews,
    ...catalogueReviews,
  ].where((r) => r.productId == p.id).length;
  Widget productCard(BuildContext context, Product p) => Material(
    color: const Color(0xFFFFFEFB),
    borderRadius: BorderRadius.circular(20),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: () => details(context, p),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: widget.useDemoCatalogue ? 157 : 217,
            child: Stack(
              children: [
                Positioned.fill(
                  child: ColoredBox(
                    color: productBackdrop(p),
                    child: productArtwork(p),
                  ),
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 7,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .7),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      p.category,
                      style: const TextStyle(fontSize: 8, color: ink),
                    ),
                  ),
                ),
                if (!widget.useDemoCatalogue)
                  Positioned(
                    top: 6,
                    right: 6,
                    child: favoriteButton(context, p),
                  ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  eyebrow(p.brand.toUpperCase(), color: sage),
                  const SizedBox(height: 6),
                  Text(
                    p.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: ink,
                      height: 1.35,
                    ),
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const Icon(
                        Icons.chat_bubble_outline_rounded,
                        size: 12,
                        color: muted,
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          widget.useDemoCatalogue
                              ? '${reviewCount(p)} deneyim'
                              : 'Yorumları gör',
                          style: const TextStyle(fontSize: 9, color: muted),
                        ),
                      ),
                      Container(
                        width: 27,
                        height: 27,
                        decoration: const BoxDecoration(
                          color: Color(0xFFF1F1EA),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_outward_rounded,
                          size: 14,
                          color: sage,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
  Widget reviewCard(Review r) => Container(
    margin: const EdgeInsets.only(bottom: 12),
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(
      color: const Color(0xFFFFFEFB),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: const Color(0xFFE9E5DC)),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 34,
              height: 34,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: r.mine
                    ? const Color(0xFFF0DBD0)
                    : const Color(0xFFE6EADF),
                shape: BoxShape.circle,
              ),
              child: Text(
                r.mine ? 'S' : 'Ö',
                style: const TextStyle(
                  fontFamily: 'DermoDisplay',
                  fontSize: 18,
                  color: sage,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    r.mine
                        ? 'Senin deneyimin'
                        : r.authorName ?? 'Örnek kullanıcı',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    widget.useDemoCatalogue
                        ? 'Kurgusal demo yorumu'
                        : 'Paylaşılan yorum',
                    style: const TextStyle(fontSize: 9, color: muted),
                  ),
                ],
              ),
            ),
            pill('${r.skin} cilt'),
          ],
        ),
        if (r.rating != null)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              '${'★' * r.rating!}${'☆' * (5 - r.rating!)}  ${r.rating}/5',
              style: const TextStyle(color: coral),
            ),
          ),
        if (r.usageDays != null)
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 4),
            child: Text(
              r.usageOngoing == true
                  ? 'Paylaşım sırasında ${r.usageDays} gündür kullanıyordu'
                  : 'Kullanım süresi: ${r.usageDays} gün',
              style: const TextStyle(fontSize: 11, color: muted),
            ),
          ),
        if (r.sensitivityLevel != null)
          Text(
            'Hassasiyet: ${sensitivityLabels[r.sensitivityLevel]}',
            style: const TextStyle(fontSize: 11, color: muted),
          ),
        if (r.positive != null)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: pill(
              r.positive! ? 'Memnun kaldım' : 'Olumsuz deneyim',
              fill: r.positive!
                  ? const Color(0xFFEAF0E5)
                  : const Color(0xFFF5E3DD),
              color: r.positive! ? sage : coral,
            ),
          ),
        const SizedBox(height: 12),
        Text(
          r.text,
          style: const TextStyle(fontSize: 13, height: 1.7, color: ink),
        ),
      ],
    ),
  );
  Future<void> details(BuildContext context, Product p) async {
    int ingredientRevision = 0;
    bool matching = widget.useDemoCatalogue || account != null;
    Future<List<Review>>? reviewFuture = widget.useDemoCatalogue
        ? null
        : fetchReviews(p, matching: matching);
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: background,
      builder: (sheetContext) => StatefulBuilder(
        builder: (ctx, update) => FutureBuilder<List<Review>>(
          future: reviewFuture,
          builder: (ctx, snapshot) {
            final reviews =
                (widget.useDemoCatalogue
                        ? [...ownReviews, ...catalogueReviews]
                        : snapshot.data ?? <Review>[])
                    .where(
                      (r) =>
                          r.productId == p.id && (!matching || r.skin == skin),
                    )
                    .toList();
            return SizedBox(
              height: MediaQuery.sizeOf(ctx).height * .91,
              child: ListView(
                padding: const EdgeInsets.all(23),
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 4,
                        decoration: BoxDecoration(
                          color: const Color(0xFFD5D9D0),
                          borderRadius: BorderRadius.circular(5),
                        ),
                      ),
                      const Spacer(),
                      if (!widget.useDemoCatalogue)
                        favoriteButton(
                          ctx,
                          p,
                          refresh: () {
                            if (ctx.mounted) update(() {});
                          },
                        ),
                      IconButton(
                        tooltip: 'Kapat',
                        onPressed: () => Navigator.pop(ctx),
                        icon: const Icon(Icons.close_rounded, size: 20),
                      ),
                    ],
                  ),
                  if (!widget.useDemoCatalogue)
                    productPhotoHeader(ctx, p)
                  else
                    Container(
                      height: 215,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        color: productBackdrop(p),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(left: 22),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  eyebrow(
                                    p.category
                                        .replaceAll('i', 'İ')
                                        .replaceAll('ı', 'I')
                                        .toUpperCase(),
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    p.brand,
                                    style: const TextStyle(
                                      fontFamily: 'DermoDisplay',
                                      fontSize: 27,
                                      color: ink,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Ürün dosyası',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: muted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            child: SizedBox.expand(child: productArtwork(p)),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 20),
                  Text(
                    p.brand.toUpperCase(),
                    style: const TextStyle(color: sage, letterSpacing: 2),
                  ),
                  const SizedBox(height: 8),
                  heading(
                    p.name,
                    widget.useDemoCatalogue
                        ? 'Kurgusal demo ürünü · ${p.category}'
                        : '${p.brand} · ${p.category}',
                  ),
                  if (p.userConfirmedPhoto)
                    Padding(
                      padding: const EdgeInsets.only(top: 14),
                      child: notice(
                        p.sourceKind == 'user_confirmed_web'
                            ? 'Etiket okunamadığı için içerikler internetten bulundu ve kullanıcı tarafından onaylandı. Güncel ambalajdaki listeyle kontrol et.'
                            : 'Kullanıcı onaylı fotoğraf taraması. İçerikler bağımsız olarak doğrulanmamıştır ve eksik olabilir. Ambalajdaki güncel listeyi kontrol et.',
                      ),
                    ),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: () async {
                      await compare(ctx, p);
                      if (ctx.mounted) update(() => ingredientRevision++);
                    },
                    icon: const Icon(Icons.manage_search),
                    label: const Text('İçerikleri incele'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () async {
                      await addExperience(ctx, p);
                      if (ctx.mounted) {
                        update(() {
                          if (!widget.useDemoCatalogue) {
                            reviewFuture = fetchReviews(p, matching: matching);
                          }
                        });
                      }
                    },
                    icon: const Icon(Icons.add),
                    label: const Text('Geçmişime deneyim ekle'),
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'İçerik listesi',
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  ProductIngredientList(
                    key: ValueKey('ingredients.${p.id}.${account?.userId}'),
                    ingredients: p.ingredients,
                    api: community,
                    session: widget.useDemoCatalogue ? null : account,
                    revision: ingredientRevision,
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Kullanıcı deneyimleri',
                    style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      ChoiceChip(
                        label: const Text('Benzer ciltler'),
                        selected: matching,
                        onSelected: account == null && !widget.useDemoCatalogue
                            ? null
                            : (_) => update(() {
                                matching = true;
                                if (!widget.useDemoCatalogue) {
                                  reviewFuture = fetchReviews(
                                    p,
                                    matching: true,
                                  );
                                }
                              }),
                      ),
                      ChoiceChip(
                        label: const Text('Tüm yorumlar'),
                        selected: !matching,
                        onSelected: (_) => update(() {
                          matching = false;
                          if (!widget.useDemoCatalogue) {
                            reviewFuture = fetchReviews(p);
                          }
                        }),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Text(
                      matching
                          ? '$skin cilt · ${reviews.length} deneyim. Hassasiyet filtresi dahil değil.'
                          : 'Tüm cilt tipleri · ${reviews.length} deneyim',
                      style: const TextStyle(fontSize: 10, color: muted),
                    ),
                  ),
                  if (!widget.useDemoCatalogue &&
                      snapshot.connectionState == ConnectionState.waiting)
                    const LinearProgressIndicator(),
                  if (snapshot.hasError) ...[
                    notice(
                      snapshot.error is AuthException
                          ? (snapshot.error as AuthException).message
                          : 'Yorumlar alınamadı.',
                    ),
                    TextButton(
                      onPressed: () => update(
                        () =>
                            reviewFuture = fetchReviews(p, matching: matching),
                      ),
                      child: const Text('Tekrar dene'),
                    ),
                  ],
                  if (reviews.isEmpty &&
                      !snapshot.hasError &&
                      (widget.useDemoCatalogue ||
                          snapshot.connectionState == ConnectionState.done))
                    notice(
                      'Bu cilt tipinde yorum yok. Genel yorumları görmek için filtreyi kapatabilirsin.',
                    ),
                  ...reviews.map(
                    (r) => Column(
                      children: [
                        reviewCard(r),
                        if (!widget.useDemoCatalogue &&
                            r.mine &&
                            account != null)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              TextButton(
                                onPressed: () async {
                                  await addReview(ctx, p, existing: r);
                                  if (ctx.mounted) {
                                    update(
                                      () => reviewFuture = fetchReviews(
                                        p,
                                        matching: matching,
                                      ),
                                    );
                                  }
                                },
                                child: const Text('Düzenle'),
                              ),
                              TextButton(
                                onPressed: () async {
                                  final confirmed = await showDialog<bool>(
                                    context: ctx,
                                    builder: (c) => AlertDialog(
                                      title: const Text('Yorum silinsin mi?'),
                                      content: const Text(
                                        'Özel ürün geçmişin korunur.',
                                      ),
                                      actions: [
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(c, false),
                                          child: const Text('Vazgeç'),
                                        ),
                                        FilledButton(
                                          onPressed: () =>
                                              Navigator.pop(c, true),
                                          child: const Text('Sil'),
                                        ),
                                      ],
                                    ),
                                  );
                                  if (confirmed != true) return;
                                  try {
                                    await community.request(
                                      'DELETE',
                                      '/reviews/${r.id}',
                                      session: account,
                                    );
                                    await load();
                                    if (ctx.mounted) {
                                      update(
                                        () => reviewFuture = fetchReviews(
                                          p,
                                          matching: matching,
                                        ),
                                      );
                                    }
                                  } catch (e) {
                                    message(
                                      e is AuthException
                                          ? e.message
                                          : 'Yorum silinemedi.',
                                    );
                                  }
                                },
                                child: const Text('Sil'),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: () async {
                      await addReview(ctx, p);
                      if (ctx.mounted) {
                        update(() {
                          if (!widget.useDemoCatalogue) {
                            reviewFuture = fetchReviews(p, matching: matching);
                          }
                        });
                      }
                    },
                    icon: const Icon(Icons.edit_outlined),
                    label: const Text('Kendi yorumunu paylaş'),
                  ),
                  notice(
                    'Yorumlar kişisel deneyimlerdir. Aynı cilt tipi aynı sonucu garanti etmez.',
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> addExperience(BuildContext context, Product p) async {
    if (!await requireAccount(context) || !context.mounted) return;
    if (!widget.useDemoCatalogue) {
      await remoteExperience(context, p);
      return;
    }
    bool positive = history[p.id] ?? true;
    bool share = ownReviews.any((r) => r.productId == p.id && r.fromExperience);
    final controller = TextEditingController(text: experienceNotes[p.id] ?? '');
    await showDialog<void>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (ctx, update) => AlertDialog(
          title: const Text('Deneyimini kaydet'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  p.name,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ChoiceChip(
                      label: const Text('Memnun kaldım'),
                      selected: positive,
                      onSelected: (_) => update(() => positive = true),
                    ),
                    ChoiceChip(
                      label: const Text('Olumsuz deneyim'),
                      selected: !positive,
                      onSelected: (_) => update(() => positive = false),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                TextField(
                  controller: controller,
                  minLines: 3,
                  maxLines: 5,
                  maxLength: 600,
                  onChanged: (_) => update(() {}),
                  decoration: InputDecoration(
                    labelText: 'Deneyim yorumun',
                    hintText: positive
                        ? 'Neyi beğendin? Nasıl kullandın?'
                        : 'Ne yaşadın? Kullanımı bıraktın mı?',
                  ),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text(
                    'Yorumumu paylaş',
                    style: TextStyle(fontSize: 14),
                  ),
                  subtitle: Text(
                    'Ürün sayfasında $skin cilt profiliyle görünür. Kişisel geçmişinin tamamı paylaşılmaz.',
                    style: const TextStyle(fontSize: 11),
                  ),
                  value: share,
                  onChanged: (v) => update(() => share = v ?? false),
                ),
                if (share && controller.text.trim().isEmpty)
                  const Text(
                    'Paylaşmak için bir yorum yaz.',
                    style: TextStyle(fontSize: 12, color: Colors.deepOrange),
                  ),
                const Text(
                  'Demo: yorumlar yalnızca bu cihazda görünür. Gerçek kullanıcılar arası paylaşım sunucu bağlantısıyla eklenecek.',
                  style: TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              onPressed: share && controller.text.trim().isEmpty
                  ? null
                  : () async {
                      setState(() {
                        history[p.id] = positive;
                        experienceNotes[p.id] = controller.text.trim();
                        ownReviews.removeWhere(
                          (r) => r.productId == p.id && r.fromExperience,
                        );
                        if (share) {
                          ownReviews.insert(
                            0,
                            Review(
                              p.id,
                              skin,
                              controller.text.trim(),
                              mine: true,
                              fromExperience: true,
                              positive: positive,
                            ),
                          );
                        }
                      });
                      await save();
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
              child: Text(share ? 'Kaydet ve paylaş' : 'Kaydet'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> addReview(
    BuildContext context,
    Product p, {
    Review? existing,
  }) async {
    if (!await requireAccount(context) || !context.mounted) return;
    if (!widget.useDemoCatalogue) {
      await remoteReview(
        context,
        p,
        existing:
            existing ??
            ownReviews.where((r) => r.productId == p.id).firstOrNull,
      );
      return;
    }
    final controller = TextEditingController();
    await showDialog<void>(
      context: context,
      builder: (c) => StatefulBuilder(
        builder: (ctx, update) => AlertDialog(
          title: const Text('Deneyimini paylaş'),
          content: TextField(
            controller: controller,
            maxLength: 600,
            minLines: 3,
            maxLines: 5,
            onChanged: (_) => update(() {}),
            decoration: const InputDecoration(hintText: 'Ne gözlemledin?'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Vazgeç'),
            ),
            FilledButton(
              onPressed: controller.text.trim().isEmpty
                  ? null
                  : () async {
                      setState(
                        () => ownReviews.insert(
                          0,
                          Review(
                            p.id,
                            skin,
                            controller.text.trim(),
                            mine: true,
                          ),
                        ),
                      );
                      await save();
                      if (ctx.mounted) Navigator.pop(ctx);
                    },
              child: const Text('Paylaş'),
            ),
          ],
        ),
      ),
    );
    // The dialog route may still animate after completion; avoid premature disposal.
  }

  Future<void> remoteExperience(BuildContext context, Product p) async {
    if (accountError != null) {
      message('Önce Profil ekranından hesap verilerini tekrar yükle.');
      return;
    }
    final existing = ownReviews.where((r) => r.productId == p.id).firstOrNull;
    bool positive = history[p.id] ?? true;
    bool share = existing?.fromExperience == true;
    int? rating = existing?.rating;
    UsageDates period = usageDates[p.id] ?? const UsageDates();
    bool shareUsage =
        existing?.fromExperience == true && existing?.usageDays != null;
    bool busy = false;
    String? error;
    final note = TextEditingController(text: experienceNotes[p.id] ?? '');
    final comment = TextEditingController(text: existing?.text ?? '');
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => StatefulBuilder(
        builder: (ctx, update) => PopScope(
          canPop: !busy,
          child: AlertDialog(
            title: const Text('Deneyimini kaydet'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    p.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    children: [
                      ChoiceChip(
                        label: const Text('Memnun kaldım'),
                        selected: positive,
                        onSelected: busy
                            ? null
                            : (_) => update(() => positive = true),
                      ),
                      ChoiceChip(
                        label: const Text('Olumsuz deneyim'),
                        selected: !positive,
                        onSelected: busy
                            ? null
                            : (_) => update(() => positive = false),
                      ),
                    ],
                  ),
                  UsageDateFields(
                    value: period,
                    busy: busy,
                    onChanged: (v) => update(() {
                      period = v;
                      if (!v.enabled) shareUsage = false;
                    }),
                  ),
                  TextField(
                    controller: note,
                    enabled: !busy,
                    maxLength: 4000,
                    minLines: 2,
                    maxLines: 4,
                    decoration: const InputDecoration(
                      labelText: 'Özel notun',
                      helperText: 'Yalnızca sen görebilirsin.',
                    ),
                  ),
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('Yorumumu paylaş'),
                    value: share,
                    onChanged: busy
                        ? null
                        : (v) => update(() => share = v ?? false),
                  ),
                  if (share) ...[
                    const Text('Herkese açık puan ve yorum'),
                    if (period.enabled)
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Kullanım süremi de yorumda paylaş'),
                        subtitle: const Text(
                          'Yalnızca gün sayısı paylaşılır; başlangıç ve bitiş tarihlerim özel kalır.',
                          style: TextStyle(fontSize: 11),
                        ),
                        value: shareUsage,
                        onChanged: busy
                            ? null
                            : (v) => update(() => shareUsage = v ?? false),
                      ),
                    ratingPicker(rating, (value) {
                      if (!busy) update(() => rating = value);
                    }),
                    TextField(
                      controller: comment,
                      enabled: !busy,
                      maxLength: 4000,
                      minLines: 2,
                      maxLines: 4,
                      onChanged: (_) => update(() {}),
                      decoration: const InputDecoration(
                        labelText: 'Paylaşılacak yorum',
                      ),
                    ),
                    const Text(
                      'Ürün sayfasında adın ve cilt profilinle görünür. Özel notun paylaşılmaz.',
                      style: TextStyle(fontSize: 11, color: muted),
                    ),
                    if (existing != null)
                      const Text(
                        'Bu ürün için mevcut puan ve yorumun güncellenir.',
                        style: TextStyle(fontSize: 11),
                      ),
                  ] else if (existing?.fromExperience == true)
                    const Text(
                      'Kaydedince bu deneyimden paylaştığın yorum yayından kaldırılır. Özel geçmişin korunur.',
                      style: TextStyle(fontSize: 11),
                    ),
                  if (error != null)
                    Text(
                      error!,
                      style: const TextStyle(color: Colors.deepOrange),
                    ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: busy ? null : () => Navigator.pop(ctx),
                child: const Text('Vazgeç'),
              ),
              FilledButton(
                onPressed:
                    busy ||
                        (share &&
                            (rating == null || comment.text.trim().isEmpty))
                    ? null
                    : () async {
                        update(() {
                          busy = true;
                          error = null;
                        });
                        try {
                          if (share && !profileSaved) {
                            throw const AuthException(
                              'Önce Profil ekranından cilt tipini ve hassasiyetini kaydet.',
                            );
                          }
                          final result = await community.request(
                            'PUT',
                            '/me/history/${p.id}',
                            session: account,
                            body: {
                              'experience': positive ? 'positive' : 'negative',
                              'privateNote': note.text.trim(),
                              'shareReview': share,
                              ...period.toJson(),
                              'shareUsage':
                                  share && period.enabled && shareUsage,
                              if (share) 'rating': rating,
                              if (share) 'comment': comment.text.trim(),
                            },
                          );
                          await load();
                          if (ctx.mounted) Navigator.pop(ctx);
                          message(accountError ?? result['message'] as String);
                        } catch (e) {
                          if (ctx.mounted) {
                            update(() {
                              busy = false;
                              error = e is AuthException
                                  ? e.message
                                  : 'Kaydedilemedi. Tekrar dene.';
                            });
                          }
                        }
                      },
                child: Text(
                  busy
                      ? 'Kaydediliyor…'
                      : share
                      ? 'Kaydet ve paylaş'
                      : 'Kaydet',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> remoteReview(
    BuildContext context,
    Product p, {
    Review? existing,
  }) async {
    if (accountError != null) {
      message('Önce Profil ekranından hesap verilerini tekrar yükle.');
      return;
    }
    final comment = TextEditingController(text: existing?.text ?? '');
    int? rating = existing?.rating;
    bool busy = false;
    String? error;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => StatefulBuilder(
        builder: (ctx, update) => PopScope(
          canPop: !busy,
          child: AlertDialog(
            title: Text(
              existing == null ? 'Deneyimini paylaş' : 'Yorumunu düzenle',
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(p.name),
                  ratingPicker(rating, (value) {
                    if (!busy) update(() => rating = value);
                  }),
                  TextField(
                    controller: comment,
                    enabled: !busy,
                    maxLength: 4000,
                    minLines: 3,
                    maxLines: 5,
                    onChanged: (_) => update(() {}),
                    decoration: const InputDecoration(
                      hintText: 'Ne gözlemledin?',
                    ),
                  ),
                  const Text(
                    'Adın, cilt profilin, puanın ve yorumun herkese görünür.',
                    style: TextStyle(fontSize: 11, color: muted),
                  ),
                  if (error != null)
                    Text(
                      error!,
                      style: const TextStyle(color: Colors.deepOrange),
                    ),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: busy ? null : () => Navigator.pop(ctx),
                child: const Text('Vazgeç'),
              ),
              FilledButton(
                onPressed: busy || rating == null || comment.text.trim().isEmpty
                    ? null
                    : () async {
                        update(() {
                          busy = true;
                          error = null;
                        });
                        try {
                          if (existing == null && !profileSaved) {
                            throw const AuthException(
                              'Önce Profil ekranından cilt tipini ve hassasiyetini kaydet.',
                            );
                          }
                          await community.request(
                            'PUT',
                            existing == null
                                ? '/products/${p.id}/review'
                                : '/reviews/${existing.id}',
                            session: account,
                            body: {
                              'rating': rating,
                              'comment': comment.text.trim(),
                            },
                          );
                          await load();
                          if (ctx.mounted) Navigator.pop(ctx);
                          message(accountError ?? 'Yorumun kaydedildi.');
                        } catch (e) {
                          if (ctx.mounted) {
                            update(() {
                              busy = false;
                              error = e is AuthException
                                  ? e.message
                                  : 'Yorum kaydedilemedi. Tekrar dene.';
                            });
                          }
                        }
                      },
                child: Text(
                  busy
                      ? 'Kaydediliyor…'
                      : existing == null
                      ? 'Paylaş'
                      : 'Güncelle',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> compare(BuildContext context, Product current) async {
    if (!widget.useDemoCatalogue) {
      if (!await requireAccount(context) || !context.mounted) return;
      await Navigator.push<void>(
        context,
        MaterialPageRoute(
          builder: (_) => IngredientComparisonPage(
            api: community,
            session: account!,
            productId: current.id,
            productName: current.name,
          ),
        ),
      );
      return;
    }
    final prior = products
        .where((p) => history.containsKey(p.id) && p.id != current.id)
        .toList();
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (c) => SizedBox(
        height: MediaQuery.sizeOf(c).height * .76,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Geçmişinle karşılaştır',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(c),
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(current.name, style: const TextStyle(color: sage)),
            const SizedBox(height: 18),
            if (prior.isEmpty) ...[
              notice(
                'Kişisel karşılaştırma için farklı bir ürüne ait deneyimin bulunmuyor. Geçmiş doldurmak zorunlu değil; içerikleri ve yorumları incelemeye devam edebilirsin.',
              ),
              const SizedBox(height: 12),
              FilledButton(
                onPressed: () {
                  Navigator.pop(c);
                  Navigator.pop(context);
                  setState(() => tab = 1);
                },
                child: const Text('İstersen geçmişine ürün ekle'),
              ),
            ],
            ...prior.map((p) {
              final shared = current.ingredients
                  .where(
                    (i) => p.ingredients.any(
                      (j) => j.toLowerCase() == i.toLowerCase(),
                    ),
                  )
                  .toList();
              final positive = history[p.id]!;
              return Card(
                color: positive
                    ? const Color(0xFFECF6EF)
                    : const Color(0xFFFFF0EC),
                child: Padding(
                  padding: const EdgeInsets.all(17),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        p.name,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        positive
                            ? 'Memnuniyet bildirdiğin ürün'
                            : 'Olumsuz deneyim bildirdiğin ürün',
                        style: const TextStyle(fontSize: 12),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        shared.isEmpty
                            ? 'Ortak içerik bulunamadı. Bu sonuç güvenlik garantisi değildir.'
                            : 'Ortak içerikler: ${shared.join(', ')}',
                        style: const TextStyle(height: 1.5),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),
            notice(
              'Bu, kayıtlı listeler arasında eşleştirmedir. Ortak bir içerik reaksiyonun nedeni olarak belirlenemez. Olumlu geçmiş de uygunluk veya güvenlik garantisi değildir.',
            ),
            const SizedBox(height: 15),
            const Text(
              'Yapay zekâ değerlendirmesi bu demoda bağlı değil. Gösterilen sonuçlar standart içerik karşılaştırmasıdır.',
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }

  Widget historyPage(BuildContext context) =>
      !widget.useDemoCatalogue && account == null
      ? accountPrompt(context)
      : ListView(
          key: const PageStorageKey('journal'),
          padding: const EdgeInsets.all(22),
          children: [
            if (accountError != null) ...[
              notice(accountError!),
              TextButton(
                onPressed: load,
                child: const Text('Hesap verilerini tekrar yükle'),
              ),
            ],
            eyebrow('KİŞİSEL ALANIN'),
            const SizedBox(height: 10),
            heading(
              'Bakım günlüğün.',
              'İyi gelenler, soru işareti bırakanlar. Hepsi kendi hikâyenin bir parçası.',
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(
                  child: journalStat(
                    '${history.length}',
                    'kayıtlı ürün',
                    const Color(0xFFF1E0D6),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: journalStat(
                    '${history.values.where((v) => v).length}',
                    'olumlu deneyim',
                    const Color(0xFFE6EBDC),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: journalStat(
                    '${history.values.where((v) => !v).length}',
                    'olumsuz deneyim',
                    const Color(0xFFE8E5EF),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            notice(
              'Geçmişin yalnızca sana ait. Sadece paylaşmayı seçtiğin yorumlar ürün sayfasına eklenir.',
              icon: Icons.lock_outline,
            ),
            const SizedBox(height: 20),
            if (history.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 28),
                child: Column(
                  children: [
                    const SizedBox(
                      width: 125,
                      height: 125,
                      child: CustomPaint(painter: JournalArt()),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'İlk deneyimine yer aç.',
                      style: TextStyle(
                        fontFamily: 'DermoDisplay',
                        fontSize: 24,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Aşağıdan bir ürün seçerek başlayabilirsin.',
                      style: TextStyle(fontSize: 12, color: muted),
                    ),
                  ],
                ),
              ),
            ...products
                .where((p) => history.containsKey(p.id))
                .map(
                  (p) => Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: const Color(0xFFEAE6DD)),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => addExperience(context, p),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(width: 68, child: bottle(p, height: 92)),
                            const SizedBox(width: 13),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    p.brand.toUpperCase(),
                                    style: const TextStyle(
                                      fontSize: 8,
                                      letterSpacing: 1.1,
                                      color: muted,
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  Text(
                                    p.name,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 7),
                                  Text(
                                    history[p.id]!
                                        ? 'Memnun kaldım'
                                        : 'Olumsuz deneyim',
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: history[p.id]! ? sage : coral,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  if (usageDates[p.id]?.enabled == true)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 6),
                                      child: Text(
                                        usageDates[p.id]!.description,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: muted,
                                        ),
                                      ),
                                    ),
                                  if ((experienceNotes[p.id] ?? '').isNotEmpty)
                                    Padding(
                                      padding: const EdgeInsets.only(top: 7),
                                      child: Text(
                                        experienceNotes[p.id]!,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: muted,
                                          height: 1.5,
                                        ),
                                      ),
                                    ),
                                  const SizedBox(height: 7),
                                  Text(
                                    ownReviews.any(
                                          (r) =>
                                              r.productId == p.id &&
                                              r.fromExperience,
                                        )
                                        ? 'Yorumun paylaşılıyor · Düzenle'
                                        : 'Özel not · Düzenle',
                                    style: const TextStyle(
                                      fontSize: 9,
                                      color: muted,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              tooltip: 'Geçmişten kaldır',
                              visualDensity: VisualDensity.compact,
                              icon: const Icon(
                                Icons.delete_outline_rounded,
                                size: 17,
                                color: muted,
                              ),
                              onPressed: () => removeHistory(p),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
            const SizedBox(height: 20),
            const Text(
              'Yeni bir deneyim ekle',
              style: TextStyle(fontFamily: 'DermoDisplay', fontSize: 24),
            ),
            const SizedBox(height: 10),
            ...products
                .where((p) => !history.containsKey(p.id))
                .map(
                  (p) => ListTile(
                    contentPadding: const EdgeInsets.symmetric(vertical: 5),
                    leading: SizedBox(width: 46, child: bottle(p, height: 58)),
                    title: Text(
                      p.name,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: Text(
                      p.brand,
                      style: const TextStyle(fontSize: 10, color: muted),
                    ),
                    trailing: const Icon(
                      Icons.add_circle_outline_rounded,
                      size: 23,
                      color: sage,
                    ),
                    onTap: () => addExperience(context, p),
                  ),
                ),
          ],
        );
  Widget journalStat(String value, String label, Color color) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(18),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          value.padLeft(2, '0'),
          style: const TextStyle(
            fontFamily: 'DermoDisplay',
            fontSize: 31,
            height: 1,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(fontSize: 9, height: 1.4, color: muted),
        ),
      ],
    ),
  );
  Widget profile(BuildContext context) =>
      !widget.useDemoCatalogue && account == null
      ? accountPrompt(context)
      : ListView(
          key: ValueKey('profile.$storageKey'),
          padding: const EdgeInsets.all(22),
          children: [
            eyebrow('SANA AİT BİR BAŞLANGIÇ'),
            const SizedBox(height: 10),
            heading(
              'Cildini tanıyalım.',
              'Küçük detaylar, daha ilgili deneyimler keşfetmene yardımcı olur.',
            ),
            const SizedBox(height: 22),
            notice(
              widget.useDemoCatalogue
                  ? 'Demo yerel bir profil kullanır.'
                  : 'Giriş yapıldı: ${account!.email}. Profilin ve özel geçmişin hesabına kaydedilir.',
            ),
            if (!widget.useDemoCatalogue) ...[
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: accountBusy ? null : signOut,
                icon: const Icon(Icons.logout),
                label: Text(accountBusy ? 'Çıkış yapılıyor…' : 'Çıkış yap'),
              ),
            ],
            const SizedBox(height: 22),
            TextFormField(
              initialValue: name,
              decoration: const InputDecoration(
                labelText: 'Sana nasıl hitap edelim?',
              ),
              onChanged: (v) {
                name = v;
                save();
              },
            ),
            const SizedBox(height: 22),
            const Text(
              'Cilt tipin',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: skinTypes
                  .map(
                    (s) => ChoiceChip(
                      label: Text(s),
                      selected: skin == s,
                      onSelected: (_) {
                        setState(() => skin = s);
                        save();
                      },
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 18),
            if (widget.useDemoCatalogue)
              SwitchListTile(
                title: const Text('Cildim hassas'),
                value: sensitive,
                onChanged: (v) {
                  setState(() => sensitive = v);
                  save();
                },
              )
            else ...[
              const Text(
                'Hassasiyet seviyesi',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                children: sensitivityLabels.entries
                    .map(
                      (entry) => ChoiceChip(
                        label: Text(entry.value),
                        selected: sensitivityLevel == entry.key,
                        onSelected: (_) => setState(() {
                          sensitivityLevel = entry.key;
                          sensitive = entry.key != 'none';
                        }),
                      ),
                    )
                    .toList(),
              ),
              const Text(
                'Kendi beyanın; tıbbi değerlendirme değildir.',
                style: TextStyle(fontSize: 11, color: muted),
              ),
              if (accountError != null) ...[
                notice(accountError!),
                TextButton(
                  onPressed: load,
                  child: const Text('Hesap verilerini tekrar yükle'),
                ),
              ],
            ],
            const SizedBox(height: 24),
            FilledButton(
              onPressed: profileBusy
                  ? null
                  : () async {
                      if (widget.useDemoCatalogue) {
                        setState(() => tab = 0);
                        await save();
                        return;
                      }
                      setState(() => profileBusy = true);
                      try {
                        await saveRemoteProfile();
                        if (mounted) {
                          setState(() => tab = 0);
                          message('Cilt profilin kaydedildi.');
                        }
                      } catch (e) {
                        message(
                          e is AuthException
                              ? e.message
                              : 'Profil kaydedilemedi.',
                        );
                      } finally {
                        if (mounted) setState(() => profileBusy = false);
                      }
                    },
              child: Text(
                profileBusy
                    ? 'Kaydediliyor…'
                    : widget.useDemoCatalogue
                    ? 'Keşfetmeye başla'
                    : 'Profilimi kaydet',
              ),
            ),
            if (!widget.useDemoCatalogue) ...[
              const SizedBox(height: 20),
              OutlinedButton.icon(
                onPressed: accountBusy || profileBusy
                    ? null
                    : () => Navigator.push<void>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => IngredientReactionsPage(
                            api: community,
                            session: account!,
                          ),
                        ),
                      ),
                icon: const Icon(Icons.fact_check_outlined),
                label: const Text('Bildirdiğim içerikler'),
              ),
              const Text(
                'Bildiğin içerik alerjilerini ve hassasiyetlerini ayrı kaydet. Ürün geçmişinden otomatik eklenmez.',
                style: TextStyle(fontSize: 11, color: muted),
              ),
            ],
            const SizedBox(height: 24),
            Text(
              widget.useDemoCatalogue
                  ? 'Kayıtlar bu cihaz / tarayıcıya özeldir. Demo teşhis veya tedavi önerisi sunmaz.'
                  : 'Özel geçmişin yalnızca sana açıktır. Paylaştığın yorumlar ürün altında görünür. Uygulama teşhis veya tedavi önerisi sunmaz.',
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
          ],
        );
}

/// Distinct packaging illustrations drawn locally for the fictional catalogue.
class CareIllustration extends CustomPainter {
  final int index;
  final bool hero;
  const CareIllustration({this.index = 0, this.hero = false});
  @override
  void paint(Canvas canvas, Size size) {
    // A normalized art board keeps tiny cards and large detail views consistent.
    final scale = math.min(size.width / 180, size.height / 190);
    canvas.save();
    canvas.translate(
      (size.width - 180 * scale) / 2,
      (size.height - 190 * scale) / 2,
    );
    canvas.scale(scale);
    final paint = Paint()..isAntiAlias = true;
    final palettes = [
      const Color(0xFF8DAD99),
      const Color(0xFFE2AB9A),
      const Color(0xFFE2C777),
      const Color(0xFF96B3C8),
      const Color(0xFFBBA7C7),
      const Color(0xFFA2C5C0),
    ];
    final body = palettes[index % 6];
    final cap = Color.lerp(body, const Color(0xFF263D33), .46)!;
    paint.color = Colors.white.withValues(alpha: .23);
    canvas.drawOval(const Rect.fromLTWH(24, 25, 145, 175), paint);
    // Subtle architectural backdrop and a pedestal, rather than floating icons.
    final arch = Path()
      ..moveTo(25, 166)
      ..lineTo(25, 90)
      ..cubicTo(25, 5, 157, 5, 157, 90)
      ..lineTo(157, 166);
    paint
      ..style = PaintingStyle.stroke
      ..strokeWidth = .8
      ..color = Colors.white.withValues(alpha: .6);
    canvas.drawPath(arch, paint);
    paint.style = PaintingStyle.fill;
    paint.color = const Color(0xFF6B665B).withValues(alpha: .08);
    canvas.drawOval(const Rect.fromLTWH(30, 152, 125, 20), paint);
    paint.color = Colors.white;
    paint.shader = const LinearGradient(
      colors: [Color(0xFFF8F6EB), Color(0xFFE8E4D6)],
    ).createShader(const Rect.fromLTWH(28, 155, 130, 25));
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(28, 155, 130, 25),
        const Radius.circular(5),
      ),
      paint,
    );
    paint.shader = null;
    paint.color = const Color(0xFFF9F7ED);
    canvas.drawOval(const Rect.fromLTWH(28, 147, 130, 18), paint);
    paint.color = Colors.black.withValues(alpha: .11);
    canvas.drawOval(const Rect.fromLTWH(64, 148, 64, 10), paint);
    void form(Rect rect, Color color, double radius, {bool gloss = true}) {
      paint.color = Colors.white;
      paint.shader = LinearGradient(
        colors: [
          Color.lerp(color, Colors.white, .20)!,
          color,
          Color.lerp(color, Colors.black, .09)!,
        ],
        stops: const [0, .52, 1],
      ).createShader(rect);
      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, Radius.circular(radius)),
        paint,
      );
      paint.shader = null;
      if (gloss) {
        paint.color = Colors.white.withValues(alpha: .20);
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromLTWH(
              rect.left + 4,
              rect.top + 6,
              3,
              math.max(2, rect.height - 12),
            ),
            const Radius.circular(2),
          ),
          paint,
        );
      }
    }

    void label(String line, double y, double width, {String? detail}) {
      paint.color = const Color(0xFFF8F6EE);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset(93, y + 12), width: width, height: 44),
          const Radius.circular(2),
        ),
        paint,
      );
      void type(String str, double fontSize, double yy, {double spacing = 1}) {
        final tp = TextPainter(
          text: TextSpan(
            text: str,
            style: TextStyle(
              fontFamily: 'Manrope',
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
              letterSpacing: spacing,
              color: ink,
            ),
          ),
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
        )..layout(maxWidth: width);
        tp.paint(canvas, Offset(93 - tp.width / 2, yy));
      }

      type(line, 9, y - 3, spacing: 1.1);
      type(detail ?? 'SKINCARE', 3.9, y + 13, spacing: .8);
      paint.color = body;
      canvas.drawRect(Rect.fromLTWH(84, y + 25, 18, 1.2), paint);
    }

    final brand = ['LUMA', 'NERA', 'SOLIS', 'LUMA', 'NERA', 'MIRA'][index % 6];
    if (index == 4) {
      form(const Rect.fromLTWH(52, 104, 82, 50), body, 12);
      form(const Rect.fromLTWH(49, 96, 88, 17), cap, 5, gloss: false);
      label(brand, 119, 63, detail: 'BARRIER CARE');
    } else if (index == 1 || index == 2) {
      final tube = Path()
        ..moveTo(54, 49)
        ..lineTo(132, 49)
        ..lineTo(124, 142)
        ..quadraticBezierTo(121, 146, 118, 146)
        ..lineTo(68, 146)
        ..quadraticBezierTo(63, 145, 62, 141)
        ..close();
      paint.color = Colors.white;
      paint.shader = LinearGradient(
        colors: [Color.lerp(body, Colors.white, .18)!, body],
      ).createShader(const Rect.fromLTWH(54, 49, 78, 97));
      canvas.drawPath(tube, paint);
      paint.shader = null;
      form(const Rect.fromLTWH(65, 143, 56, 14), cap, 3, gloss: false);
      paint.color = Colors.white.withValues(alpha: .3);
      canvas.drawLine(
        const Offset(58, 53),
        const Offset(129, 53),
        paint..strokeWidth = 2,
      );
      label(brand, 88, 58, detail: index == 2 ? 'DAILY SUN' : 'DAILY MOISTURE');
    } else {
      form(const Rect.fromLTWH(63, 51, 60, 106), body, index == 5 ? 17 : 11);
      if (index == 5) {
        form(const Rect.fromLTWH(70, 32, 46, 28), cap, 6, gloss: false);
        paint.color = Colors.white.withValues(alpha: .4);
        canvas.drawLine(
          const Offset(74, 36),
          const Offset(112, 36),
          paint..strokeWidth = 1,
        );
      } else {
        form(const Rect.fromLTWH(79, 33, 27, 24), cap, 3, gloss: false);
        form(const Rect.fromLTWH(80, 25, 47, 10), cap, 3, gloss: false);
        form(const Rect.fromLTWH(118, 29, 10, 11), cap, 1, gloss: false);
      }
      label(
        brand,
        93,
        49,
        detail: index == 5 ? 'MICELLAR WATER' : 'GENTLE CLEANSE',
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(CareIllustration oldDelegate) =>
      index != oldDelegate.index || hero != oldDelegate.hero;
}

class SenseMark extends CustomPainter {
  const SenseMark();
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final paint = Paint()..isAntiAlias = true;
    for (var i = 0; i < 4; i++) {
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(i * math.pi / 2);
      paint.color = i.isEven ? sage : const Color(0xFFBC8C72);
      canvas.drawOval(
        Rect.fromLTWH(
          -size.width * .14,
          -size.height * .48,
          size.width * .28,
          size.height * .40,
        ),
        paint,
      );
      canvas.restore();
    }
    paint.color = ink;
    canvas.drawCircle(c, size.width * .075, paint);
  }

  @override
  bool shouldRepaint(SenseMark oldDelegate) => false;
}

class JournalArt extends CustomPainter {
  const JournalArt();
  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width / 100, size.height / 130);
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(scale);
    canvas.rotate(.13);
    final paint = Paint()..isAntiAlias = true;
    paint.color = const Color(0xFFE5C6B7);
    canvas.drawCircle(const Offset(12, -4), 53, paint);
    final cover = RRect.fromRectAndRadius(
      const Rect.fromLTWH(-35, -46, 67, 92),
      const Radius.circular(8),
    );
    canvas.drawShadow(
      Path()..addRRect(cover),
      Colors.black.withValues(alpha: .25),
      5,
      true,
    );
    paint.color = const Color(0xFFF9F5E9);
    canvas.drawRRect(cover, paint);
    paint.color = const Color(0xFFA4B7A3);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-35, -46, 9, 92),
        const Radius.circular(4),
      ),
      paint,
    );
    paint
      ..color = const Color(0xFFE1DBCB)
      ..strokeWidth = 1;
    for (var y = -12.0; y < 27; y += 9) {
      canvas.drawLine(Offset(-15, y), Offset(20, y), paint);
    }
    paint.color = coral;
    canvas.drawCircle(const Offset(1, -29), 5, paint);
    canvas.rotate(-.55);
    paint.color = const Color(0xFF697F71);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(23, -16, 6, 62),
        const Radius.circular(2),
      ),
      paint,
    );
    final nib = Path()
      ..moveTo(23, 46)
      ..lineTo(29, 46)
      ..lineTo(26, 54)
      ..close();
    paint.color = const Color(0xFFBF9F7D);
    canvas.drawPath(nib, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(JournalArt oldDelegate) => false;
}
