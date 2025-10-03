import 'package:zoom_boom/features/profile/data/DTOs/response/user_dto.dart';
import 'package:zoom_boom/features/profile/domain/entities/user_entity.dart';

abstract class ProfileDataSource {
  /// Delete account
  Future<void> deleteAccount(
    String userId,
  );

  /// Save user to DB
  Future<UserDto> saveUserToDB(UserEntity user);

  /// Get user from DB
  Future<UserDto> getUserFromDB();
}
