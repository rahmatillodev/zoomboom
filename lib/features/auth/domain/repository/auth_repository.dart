import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zoom_boom/core/base/either.dart';

abstract class AuthRepository {
  /// Sign in with Google
  Future<Either<String, AuthResponse>> signInWithGoogle();

  /// Sign in with Apple
  Future<Either<String, AuthResponse>> signInWithApple();

  /// Sign out
  Future<String?> signOut();

  /// Set the user as new
  Future<void> setUserStatus({
    required bool isNewUser,
  });
}
