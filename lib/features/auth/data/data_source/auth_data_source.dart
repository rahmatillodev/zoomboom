import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthDataSource {
  /// Sign in with Google
  Future<AuthResponse> signInWithGoogle();

  /// Sign in with Apple
  Future<AuthResponse> signInWithApple();

  /// Sign out
  Future<void> signOut();
}
