import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import 'catalogue.dart';
import 'google_login.dart';
import 'presentation_accounts.dart';

class AuthException implements Exception {
  final String message;
  final String? code;
  const AuthException(this.message, {this.code});
}

class AuthSession {
  final String token, userId, email, displayName;
  const AuthSession({
    required this.token,
    required this.userId,
    required this.email,
    required this.displayName,
  });
  factory AuthSession.fromJson(Map<String, dynamic> data) {
    final user = data['user'] as Map<String, dynamic>;
    return AuthSession(
      token: data['token'] as String,
      userId: user['id'] as String,
      email: user['email'] as String,
      displayName: user['displayName'] as String,
    );
  }
}

class AuthApi {
  final String baseUrl;
  final http.Client? client;
  AuthApi({this.baseUrl = apiBaseUrl, this.client});

  Future<Map<String, dynamic>> _post(
    String route,
    Map<String, dynamic> body, {
    String? token,
  }) async {
    final connection = client ?? http.Client();
    try {
      final response = await connection
          .post(
            Uri.parse('$baseUrl/auth/$route'),
            headers: {
              'Content-Type': 'application/json',
              if (token != null) 'Authorization': 'Bearer $token',
            },
            body: jsonEncode(body),
          )
          .timeout(const Duration(seconds: 15));
      final data =
          jsonDecode(utf8.decode(response.bodyBytes)) as Map<String, dynamic>;
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw AuthException(
          data['message'] as String? ?? 'İşlem tamamlanamadı.',
          code: data['code'] as String?,
        );
      }
      return data;
    } on TimeoutException {
      throw const AuthException(
        'Sunucu yanıt vermedi. Bağlantını kontrol edip tekrar dene.',
      );
    } on http.ClientException {
      throw const AuthException(
        'Sunucuya bağlanılamadı. İnternet bağlantını kontrol et.',
      );
    } on FormatException {
      throw const AuthException('Sunucudan geçersiz yanıt geldi.');
    } finally {
      if (client == null) connection.close();
    }
  }

  Future<AuthSession> login(String email, String password) async =>
      AuthSession.fromJson(
        await _post('login', {'email': email.trim(), 'password': password}),
      );
  Future<AuthSession> register(
    String name,
    String email,
    String password,
  ) async => AuthSession.fromJson(
    await _post('register', {
      'displayName': name.trim(),
      'email': email.trim(),
      'password': password,
    }),
  );
  Future<AuthSession> google(String idToken, {String? password}) async =>
      AuthSession.fromJson(
        await _post('google', {'idToken': idToken, 'password': ?password}),
      );
  Future<void> logout(AuthSession session) async {
    await _post('logout', {}, token: session.token);
  }
}

class AuthPage extends StatefulWidget {
  final AuthApi api;
  final GoogleLoginProvider googleLogin;
  const AuthPage({
    super.key,
    required this.api,
    this.googleLogin = const NativeGoogleLogin(),
  });
  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final form = GlobalKey<FormState>();
  final name = TextEditingController(),
      email = TextEditingController(),
      password = TextEditingController();
  bool registering = false, busy = false, obscure = true, googleBusy = false;
  String? error;
  String? pendingGoogleIdToken;
  String? selectedDemoKey;
  @override
  void dispose() {
    name.dispose();
    email.dispose();
    password.dispose();
    super.dispose();
  }

  void selectDemo(PresentationAccount account) {
    if (busy) return;
    FocusScope.of(context).unfocus();
    form.currentState?.reset();
    setState(() {
      selectedDemoKey = account.key;
      email.text = account.email;
      password.text = account.password;
      obscure = true;
      error = null;
    });
  }

  Widget demoAccountsCard() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.primaryContainer
          .withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
            Icon(Icons.groups_outlined, size: 22),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Sunum için demo hesaplar',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16),
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Text(
          'Bir profil seç; giriş bilgileri otomatik dolsun.',
          style: TextStyle(fontSize: 12),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) => Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final account in presentationAccounts)
                SizedBox(
                  width: (constraints.maxWidth - 8) / 2,
                  child: OutlinedButton(
                    key: ValueKey('demo.${account.key}'),
                    onPressed: busy ? null : () => selectDemo(account),
                    style: OutlinedButton.styleFrom(
                      backgroundColor: selectedDemoKey == account.key
                          ? Theme.of(context).colorScheme.primaryContainer
                          : Theme.of(context).colorScheme.surface,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          selectedDemoKey == account.key
                              ? Icons.check_circle
                              : Icons.person_outline,
                          size: 18,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                account.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                account.subtitle,
                                style: const TextStyle(fontSize: 10),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          selectedDemoKey == null
              ? 'Örnek yorumlar ve ürün geçmişleri hazır.'
              : 'Hesap seçildi. Aşağıdaki Giriş yap düğmesine dokun.',
          style: const TextStyle(fontSize: 11),
        ),
      ],
    ),
  );

  Future<void> submit() async {
    if (busy || !form.currentState!.validate()) return;
    setState(() {
      busy = true;
      error = null;
    });
    try {
      final session = pendingGoogleIdToken != null
          ? await widget.api.google(
              pendingGoogleIdToken!,
              password: password.text,
            )
          : registering
          ? await widget.api.register(name.text, email.text, password.text)
          : await widget.api.login(email.text, password.text);
      if (mounted) Navigator.pop(context, session);
    } on AuthException catch (e) {
      if (mounted) setState(() => error = e.message);
    } catch (_) {
      if (mounted) {
        setState(() => error = 'Hesap işlemi tamamlanamadı. Tekrar dene.');
      }
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> submitGoogle() async {
    if (busy) return;
    setState(() {
      busy = true;
      googleBusy = true;
      error = null;
    });
    try {
      final credentials = await widget.googleLogin.authenticate();
      if (credentials == null || !mounted) return;
      try {
        final session = await widget.api.google(credentials.idToken);
        if (mounted) Navigator.pop(context, session);
      } on AuthException catch (exception) {
        if (!mounted) return;
        setState(() {
          error = exception.message;
          if (exception.code == 'GOOGLE_ACCOUNT_LINK_REQUIRED') {
            pendingGoogleIdToken = credentials.idToken;
            email.text = credentials.email;
            password.clear();
            registering = false;
          }
        });
      }
    } on GoogleLoginException catch (exception) {
      if (mounted) setState(() => error = exception.message);
    } catch (_) {
      if (mounted) {
        setState(() => error = 'Google ile giriş tamamlanamadı. Tekrar dene.');
      }
    } finally {
      if (mounted) {
        setState(() {
          busy = false;
          googleBusy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(registering ? 'Hesap oluştur' : 'Giriş yap')),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Form(
            key: form,
            child: ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const Text(
                  'DermoSense’e hoş geldin.',
                  style: TextStyle(fontFamily: 'DermoDisplay', fontSize: 32),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Deneyimlerin ve cilt profilin için kendine ait bir hesap oluştur.',
                ),
                const SizedBox(height: 28),
                if (widget.googleLogin.isConfigured &&
                    pendingGoogleIdToken == null) ...[
                  OutlinedButton.icon(
                    onPressed: busy ? null : submitGoogle,
                    icon: googleBusy
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.account_circle_outlined),
                    label: const Text('Google ile devam et'),
                  ),
                  const SizedBox(height: 16),
                  const Center(child: Text('veya e-posta ile devam et')),
                  const SizedBox(height: 20),
                ],
                if (!registering && pendingGoogleIdToken == null) ...[
                  demoAccountsCard(),
                  const SizedBox(height: 24),
                ],
                if (registering) ...[
                  TextFormField(
                    controller: name,
                    enabled: !busy,
                    maxLength: 80,
                    textInputAction: TextInputAction.next,
                    autofillHints: const [AutofillHints.name],
                    decoration: const InputDecoration(
                      labelText: 'Adın',
                      counterText: '',
                    ),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Adını yaz.'
                        : null,
                  ),
                  const SizedBox(height: 16),
                ],
                TextFormField(
                  controller: email,
                  onChanged: (_) => setState(() => selectedDemoKey = null),
                  enabled: !busy,
                  readOnly: pendingGoogleIdToken != null,
                  maxLength: 254,
                  keyboardType: TextInputType.emailAddress,
                  autocorrect: false,
                  textInputAction: TextInputAction.next,
                  autofillHints: const [AutofillHints.email],
                  decoration: const InputDecoration(
                    labelText: 'E-posta',
                    counterText: '',
                  ),
                  validator: (value) =>
                      value == null ||
                          !RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$')
                              .hasMatch(value.trim())
                      ? 'Geçerli bir e-posta yaz.'
                      : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: password,
                  onChanged: (_) => setState(() => selectedDemoKey = null),
                  enabled: !busy,
                  obscureText: obscure,
                  maxLength: 128,
                  autocorrect: false,
                  enableSuggestions: false,
                  textInputAction: TextInputAction.done,
                  autofillHints: [
                    registering
                        ? AutofillHints.newPassword
                        : AutofillHints.password,
                  ],
                  decoration: InputDecoration(
                    labelText: pendingGoogleIdToken != null
                        ? 'Mevcut DermoSense şifren'
                        : 'Şifre',
                    helperText: 'En az 8 karakter',
                    counterText: '',
                    suffixIcon: IconButton(
                      tooltip: obscure ? 'Şifreyi göster' : 'Şifreyi gizle',
                      onPressed: () => setState(() => obscure = !obscure),
                      icon: Icon(
                        obscure
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                      ),
                    ),
                  ),
                  onFieldSubmitted: (_) => submit(),
                  validator: (value) => value == null || value.length < 8
                      ? 'Şifre en az 8 karakter olmalı.'
                      : null,
                ),
                const SizedBox(height: 20),
                if (error != null) ...[
                  Text(
                    error!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                FilledButton(
                  onPressed: busy ? null : submit,
                  child: busy && !googleBusy
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          pendingGoogleIdToken != null
                              ? 'Hesabımı Google’a bağla'
                              : registering
                              ? 'Hesap oluştur'
                              : 'Giriş yap',
                        ),
                ),
                TextButton(
                  onPressed: busy
                      ? null
                      : () => setState(() {
                          registering = pendingGoogleIdToken != null
                              ? false
                              : !registering;
                          pendingGoogleIdToken = null;
                          selectedDemoKey = null;
                          password.clear();
                          error = null;
                          form.currentState?.reset();
                        }),
                  child: Text(
                    pendingGoogleIdToken != null
                        ? 'E-posta ile girişe dön'
                        : registering
                        ? 'Hesabın var mı? Giriş yap'
                        : 'Hesabın yok mu? Kayıt ol',
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Şimdilik uygulamayı tamamen kapattığında tekrar giriş yapman gerekir.',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
