import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zoom_boom/core/persistent_storage/token_store.dart';
import 'package:zoom_boom/features/app/initializer/domain/repository/initializer_repository.dart';
import 'package:zoom_boom/features/auth/domain/repository/auth_repository.dart';

final class InitializerRepositoryImpl implements InitializerRepository {
  /// Supabase client
  final SupabaseClient _supabase;

  /// Auth repository
  final AuthRepository _authRepository;

  /// Token store
  final TokenStore _tokenStore;

  /// Constructor
  InitializerRepositoryImpl(
    this._supabase,
    this._authRepository,
    this._tokenStore,
  );

  @override
  Future<bool> checkNewUser() async {
    try {
      final isNewUser = await _tokenStore.isNewUser();
      return isNewUser;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> checkAuthState() async {
    try {
      final result = _supabase.auth.currentUser;

      return result != null;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> clearAuthState() async {
    try {
      final result = await _authRepository.signOut();
      return result == null;
    } catch (e) {
      return false;
    }
  }
}
