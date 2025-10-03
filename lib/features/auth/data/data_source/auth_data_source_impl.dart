import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zoom_boom/core/base/exceptions.dart';
import 'package:zoom_boom/core/config/environment_config.dart';
import 'package:zoom_boom/core/services/analytics/analytics_reporter.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/features/auth/data/data_source/auth_data_source.dart';

class AuthDataSourceImpl extends AuthDataSource {
  /// Supabase client
  final SupabaseClient _supabase;

  /// Environment config
  final EnvConfig _envConfig;

  /// Mixpanel
  final AnalyticsReporter _mixpanel;

  /// Constructor
  AuthDataSourceImpl(this._supabase, this._envConfig, this._mixpanel);

  @override
  Future<AuthResponse> signInWithGoogle() async {
    try {
      /// Web Client ID that you registered with Google Cloud.
      final webClientId = _envConfig.webClientId;
      await _mixpanel.logEvent(event: GoogleSignInWebClientIdGenerated(webClientId));

      /// iOS Client ID that you registered with Google Cloud.
      final iosClientId = _envConfig.googleClientId;
      await _mixpanel.logEvent(event: GoogleSignInIOSClientIdGenerated(iosClientId));

      final googleSignIn = GoogleSignIn(
        clientId: iosClientId,
        serverClientId: webClientId,
      );
      await _mixpanel.logEvent(event: GoogleSignInInitialized(googleSignIn.toString()));

      final googleUser = await googleSignIn.signIn();
      await _mixpanel.logEvent(event: GoogleSignInUserGenerated(googleUser.toString()));

      /// throw exception if user is null
      if (googleUser == null) {
        await _mixpanel.logEvent(event:  GoogleSignInUserNull());
        throw const UnhandledException('No Google User found.');
      }

      final googleAuth = await googleUser.authentication;
      await _mixpanel.logEvent(event: GoogleSignInAuthGenerated(googleAuth.toString()));
      final accessToken = googleAuth.accessToken;
      await _mixpanel.logEvent(event: GoogleSignInAccessTokenGenerated(accessToken ?? ''));
      final idToken = googleAuth.idToken;
      await _mixpanel.logEvent(event: GoogleSignInIDTokenGenerated(idToken ?? ''));

      if (accessToken == null) {
        await _mixpanel.logEvent(event:  GoogleSignInAccessTokenNull());
        throw const UnhandledException('No Access Token found.');
      }

      if (idToken == null) {
        await _mixpanel.logEvent(event:  GoogleSignInIDTokenNull());
        throw const UnhandledException('No ID Token found.');
      }

      final result = await _supabase.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: idToken,
        accessToken: accessToken,
      );
      await _mixpanel.logEvent(event: GoogleSignInResultGenerated(result.toString()));

      return result;
    } on DataSourceException {
      await _mixpanel.logEvent(event: GoogleSignInExceptionThrown('DataSourceException'));
      rethrow;
    } catch (e) {
      await _mixpanel.logEvent(event: GoogleSignInExceptionThrown('Exception: $e'));
      rethrow;
    }
  }

  @override
  Future<AuthResponse> signInWithApple() async {
    try {
      final rawNonce = _supabase.auth.generateRawNonce();
      await _mixpanel.logEvent(event: AppleSignInRawNonceGenerated(rawNonce));
      final hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();
      await _mixpanel.logEvent(event: AppleSignInRawNonceHashed(hashedNonce));

      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: hashedNonce,
      );
      await _mixpanel.logEvent(event: AppleSignInCredentialGenerated(credential.toString()));

      final idToken = credential.identityToken;
      await _mixpanel.logEvent(event: AppleSignInIDTokenGenerated(idToken ?? ''));

      if (idToken == null) {
        await _mixpanel.logEvent(event: const AppleSignInIDTokenNull());
        throw const UnhandledException('Could not find ID Token from generated credential.');
      }

      final result = await _supabase.auth.signInWithIdToken(
        provider: OAuthProvider.apple,
        idToken: idToken,
        nonce: rawNonce,
      );
      await _mixpanel.logEvent(event: AppleSignInResultGenerated(result.toString()));

      return result;
    } on DataSourceException {
      await _mixpanel.logEvent(event: AppleSignInExceptionThrown('DataSourceException'));
      rethrow;
    } on SignInWithAppleAuthorizationException {
      await _mixpanel.logEvent(
        event: AppleSignInExceptionThrown('SignInWithAppleAuthorizationException'),
      );
      rethrow;
    } catch (e) {
      await _mixpanel.logEvent(
        event: AppleSignInExceptionThrown('Exception: $e'),
      );
      rethrow;
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } on DataSourceException {
      rethrow;
    }
  }
}
