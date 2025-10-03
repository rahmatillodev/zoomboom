import 'package:json_annotation/json_annotation.dart';
import 'package:zoom_boom/features/profile/domain/entities/user_entity.dart';

part 'user_dto.g.dart';

@JsonSerializable()
class UserDto {
  @JsonKey(name: 'id')
  final String? id;

  @JsonKey(name: 'created_at')
  final DateTime? createdAt;

  @JsonKey(name: 'first_name')
  final String? firstName;

  @JsonKey(name: 'last_name')
  final String? lastName;

  @JsonKey(name: 'email')
  final String? email;

  @JsonKey(name: 'fcm_token')
  final String? fcmToken;

  @JsonKey(name: 'appsflyer_id')
  final String? appsflyerId;

  const UserDto({
    this.id,
    this.createdAt,
    this.firstName,
    this.lastName,
    this.email,
    this.fcmToken,
    this.appsflyerId,
  });

  /// Factory constructor for creating a new UserDto instance from JSON data
  factory UserDto.fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);

  /// Convert this DTO instance to JSON data
  Map<String, dynamic> toJson() => _$UserDtoToJson(this);

  /// Create DTO from entity
  factory UserDto.fromEntity(UserEntity entity) => UserDto(
        id: entity.id,
        createdAt: entity.createdAt ?? DateTime.now(),
        firstName: entity.firstName,
        lastName: entity.lastName,
        email: entity.email,
        fcmToken: entity.fcmToken,
        appsflyerId: entity.appsflyerId,
      );
}
