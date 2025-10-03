import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zoom_boom/core/base/either.dart';
import 'package:zoom_boom/core/base/exceptions.dart';
import 'package:zoom_boom/core/persistent_storage/token_store.dart';
import 'package:zoom_boom/features/auth/data/data_source/auth_data_source.dart';
import 'package:zoom_boom/features/auth/domain/repository/auth_repository.dart';

final class AuthRepositoryImpl implements AuthRepository {
  /// Auth data source
  final AuthDataSource _authDataSource;

  /// Token store
  final TokenStore _tokenStore;

  /// Constructor
  AuthRepositoryImpl(this._authDataSource, this._tokenStore);

  @override
  @override
  Future<Either<String, AuthResponse>> signInWithGoogle() async {
    try {
      final result = await _authDataSource.signInWithGoogle();

      return right(result);
    } on DataSourceException catch (e) {
      return left(e.message);
    } catch (e) {
      return left(e.toString());
    }
  }

  @override
  Future<Either<String, AuthResponse>> signInWithApple() async {
    try {
      final result = await _authDataSource.signInWithApple();
      if (result.session == null) {
        return left('Apple sign-in cancelled.');
      }
      return right(result);
    } on DataSourceException catch (e) {
      return left(e.message);
    } catch (e) {
      return left(e.toString());
    }
  }

  @override
  Future<String?> signOut() async {
    try {
      await _authDataSource.signOut();
      return null;
    } on DataSourceException catch (e) {
      return e.message;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> setUserStatus({
    required bool isNewUser,
  }) async {
    try {
      await _tokenStore.setNewUser(isNewUser: isNewUser);
    } catch (e) {
      rethrow;
    }
  }
}
