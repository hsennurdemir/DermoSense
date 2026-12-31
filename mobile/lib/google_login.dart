import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'google_config.dart';

class GoogleLoginCredentials {
  final String idToken, email;
  const GoogleLoginCredentials({required this.idToken, required this.email});
}

class GoogleLoginException implements Exception {
  final String message;
  const GoogleLoginException(this.message);
}

abstract interface class GoogleLoginProvider {
  bool get isConfigured;
  Future<GoogleLoginCredentials?> authenticate();
}

class NativeGoogleLogin implements GoogleLoginProvider {
  const NativeGoogleLogin();
  static Future<void>? _initialization;

  @override
  bool get isConfigured =>
      !kIsWeb &&
      googleServerClientId.isNotEmpty &&
      ((defaultTargetPlatform == TargetPlatform.iOS &&
              googleIosClientId.isNotEmpty) ||
          defaultTargetPlatform == TargetPlatform.android);

  @override
  Future<GoogleLoginCredentials?> authenticate() async {
    if (!isConfigured) {
      throw const GoogleLoginException(
        'Google ile giriş bu cihaz için henüz yapılandırılmadı.',
      );
    }
    try {
      _initialization ??= GoogleSignIn.instance.initialize(
        clientId: defaultTargetPlatform == TargetPlatform.iOS
            ? googleIosClientId
            : null,
        serverClientId: googleServerClientId,
      );
      await _initialization;
      // Explicitly choose an account each time, including after an app logout.
      await GoogleSignIn.instance.signOut();
      final account = await GoogleSignIn.instance.authenticate();
      final idToken = account.authentication.idToken;
      if (idToken == null || idToken.isEmpty) {
        throw const GoogleLoginException(
          'Google kimliği alınamadı. Tekrar dene.',
        );
      }
      return GoogleLoginCredentials(idToken: idToken, email: account.email);
    } on GoogleSignInException catch (error) {
      if (error.code == GoogleSignInExceptionCode.canceled) return null;
      throw const GoogleLoginException(
        'Google ile giriş tamamlanamadı. Bağlantını kontrol edip tekrar dene.',
      );
    }
  }
}
