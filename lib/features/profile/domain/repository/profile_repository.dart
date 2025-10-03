import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:zoom_boom/core/base/either.dart';
import 'package:zoom_boom/features/profile/domain/entities/user_entity.dart';

abstract class ProfileRepository {
  /// Delete account
  Future<Either<String, void>> deleteAccount(String userId);

  /// Save user to DB
  Future<Either<String, UserEntity>> saveUserToDB(UserEntity user);

  /// Get current subscription
  Future<Either<String, EntitlementInfo?>> getCurrentSubscription();

  /// Get user from DB
  Future<Either<String, UserEntity>> getUserFromDB();

  /// Check if user is anonymous
  Future<Either<String, void>> checkIfUserIsAnonymous({
    required String userId,
    required String email,
    required String displayName,
  });
}
