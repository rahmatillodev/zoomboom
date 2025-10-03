import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:zoom_boom/core/base/either.dart';
import 'package:zoom_boom/core/base/exceptions.dart';
import 'package:zoom_boom/core/persistent_storage/token_store.dart';
import 'package:zoom_boom/core/services/analytics/analytics_reporter.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/services/iap/iap_handler.dart';
import 'package:zoom_boom/features/profile/data/data_source/profile_data_source.dart';
import 'package:zoom_boom/features/profile/domain/entities/user_entity.dart';
import 'package:zoom_boom/features/profile/domain/repository/profile_repository.dart';

final class ProfileRepositoryImpl implements ProfileRepository {
  /// Profile data source
  final ProfileDataSource _profileDataSource;

  /// Token store
  final TokenStore _tokenStore;

  /// IAP repository
  final IAPHandler _iapHandler;

  /// Mixpanel
  final AnalyticsReporter _mixpanel;

  /// Constructor
  ProfileRepositoryImpl(
      this._profileDataSource, this._tokenStore, this._iapHandler, this._mixpanel);

  /// Save user to DB
  @override
  Future<Either<String, UserEntity>> saveUserToDB(UserEntity user) async {
    try {
      final fcmToken = await _tokenStore.getFCMToken();

      final updatedUser = UserEntity(
        id: user.id,
        createdAt: user.createdAt,
        firstName: user.firstName,
        lastName: user.lastName,
        email: user.email,
        fcmToken: fcmToken,
      );

      final result = await _profileDataSource.saveUserToDB(updatedUser);
      await _mixpanel.logEvent(event: UserSavedToDB(result.toString()));
      return right(result.toUserEntity);
    } on DataSourceException catch (e) {
      await _mixpanel.logEvent(event: UserSavedToDBExceptionThrown(e.message));
      return left(e.message);
    } catch (e) {
      await _mixpanel.logEvent(event: UserSavedToDBExceptionThrown(e.toString()));
      rethrow;
    }
  }

  /// Get user from DB
  @override
  Future<Either<String, UserEntity>> getUserFromDB() async {
    try {
      final result = await _profileDataSource.getUserFromDB();
      await _mixpanel.logEvent(event: GetUserFromDB(result.toString()));
      return right(result.toUserEntity);
    } on DataSourceException catch (e) {
      await _mixpanel.logEvent(event: GetUserFromDBExceptionThrown(e.message));
      return left(e.message);
    } catch (e) {
      await _mixpanel.logEvent(event: GetUserFromDBExceptionThrown(e.toString()));
      rethrow;
    }
  }

  /// Get current subscription
  @override
  Future<Either<String, EntitlementInfo?>> getCurrentSubscription() async {
    try {
      final result = await _iapHandler.getCurrentSubscription();
      await _mixpanel.logEvent(event: GetCurrentSubscription(result.toString()));
      return right(result);
    } on DataSourceException catch (e) {
      await _mixpanel.logEvent(event: GetCurrentSubscriptionExceptionThrown(e.message));
      return left(e.message);
    } catch (e) {
      await _mixpanel.logEvent(event: GetCurrentSubscriptionExceptionThrown(e.toString()));
      rethrow;
    }
  }

  @override
  Future<Either<String, void>> checkIfUserIsAnonymous({
    required String userId,
    required String email,
    required String displayName,
  }) async {
    try {
      final isAnonymous = await _iapHandler.isAnonymousUser();
      if (isAnonymous) {
        await _iapHandler.logIn(
          userId: userId,
          email: email,
          displayName: displayName,
        );
      }

      return right(null);
    } on DataSourceException catch (e) {
      return left(e.message);
    } catch (e) {
      rethrow;
    }
  }

  /// Delete account
  @override
  Future<Either<String, void>> deleteAccount(String userId) async {
    try {
      await _profileDataSource.deleteAccount(userId);
      await _mixpanel.logEvent(event: DeleteAccount(userId));
      await _tokenStore.setNewUser(isNewUser: true);
      await _mixpanel.logEvent(event: DeleteAccountResult(userId));

      return right(null);
    } on DataSourceException catch (e) {
      await _mixpanel.logEvent(event: DeleteAccountExceptionThrown(e.message));
      return left(e.message);
    } catch (e) {
      await _mixpanel.logEvent(event: DeleteAccountExceptionThrown(e.toString()));
      rethrow;
    }
  }
}
