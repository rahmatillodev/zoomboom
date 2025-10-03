import 'package:zoom_boom/features/profile/data/DTOs/response/user_dto.dart';

class UserEntity {
  /// User ID
  final String? id;

  /// User created at
  final DateTime? createdAt;

  /// User first name
  final String? firstName;

  /// User last name
  final String? lastName;

  /// User email
  final String? email;

  /// User FCM token
  final String? fcmToken;

  /// User Appsflyer ID
  final String? appsflyerId;

  /// User constructor
  const UserEntity({
    this.id,
    this.createdAt,
    this.firstName,
    this.lastName,
    this.email,
    this.fcmToken,
    this.appsflyerId,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is UserEntity &&
        other.id == id &&
        other.createdAt == createdAt &&
        other.firstName == firstName &&
        other.lastName == lastName &&
        other.email == email &&
        other.fcmToken == fcmToken &&
        other.appsflyerId == appsflyerId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        createdAt.hashCode ^
        firstName.hashCode ^
        lastName.hashCode ^
        email.hashCode ^
        fcmToken.hashCode ^
        appsflyerId.hashCode;
  }

  @override
  String toString() {
    return 'UserEntity(id: $id, createdAt: $createdAt, firstName: $firstName, lastName: $lastName, email: $email, fcmToken: $fcmToken, appsflyerId: $appsflyerId)';
  }
}

extension ToUserEntity on UserDto {
  UserEntity get toUserEntity => UserEntity(
        id: id,
        createdAt: createdAt,
        firstName: firstName,
        lastName: lastName,
        email: email,
        fcmToken: fcmToken,
        appsflyerId: appsflyerId,
      );
}
