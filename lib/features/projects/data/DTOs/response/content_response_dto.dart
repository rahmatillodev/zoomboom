import 'package:json_annotation/json_annotation.dart';

part 'content_response_dto.g.dart';

@JsonSerializable()
class ContentResponseDto {
  @JsonKey(name: 'id')
  final String id;

  @JsonKey(name: 'created_at')
  final String createdAt;

  @JsonKey(name: 'user_id')
  final String userId;

  @JsonKey(name: 'video_url')
  final String videoUrl;

  @JsonKey(name: 'virality_score')
  final int viralityScore;

  @JsonKey(name: 'video_caption')
  final String videoCaption;

  @JsonKey(name: 'video_hashtags')
  final String videoHashtags;

  @JsonKey(name: 'audience')
  final String audience;

  @JsonKey(name: 'goal')
  final String goal;

  @JsonKey(name: 'ai_caption')
  final String? aiCaption;

  @JsonKey(name: 'ai_hashtags')
  final String? aiHashtags;

  @JsonKey(name: 'ai_virality_score')
  final int? aiViralityScore;

  ContentResponseDto({
    required this.id,
    required this.createdAt,
    required this.userId,
    required this.videoUrl,
    required this.viralityScore,
    required this.videoCaption,
    required this.videoHashtags,
    required this.audience,
    required this.goal,
    this.aiCaption,
    this.aiHashtags,
    this.aiViralityScore,
  });

  /// Factory constructor for creating a new UserDto instance from JSON data
  factory ContentResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ContentResponseDtoFromJson(json);

  /// Create DTO from entity
  static List<ContentResponseDto> fromJsonList(List<dynamic> json) =>
      json.map((e) => ContentResponseDto.fromJson(e as Map<String, dynamic>)).toList();

  // factory ContentResponseDto.fromEntity(ContentEntity entity) => ContentResponseDto(
  //       id: entity.id,
  //       createdAt: entity.createdAt,
  //       userId: entity.userId,
  //       videoUrl: entity.videoUrl,
  //       viralityScore: entity.viralityScore,
  //       videoCaption: entity.videoCaption,
  //       videoHashtags: entity.videoHashtags,
  //       audience: entity.audience,
  //       goal: entity.goal,
  //     );

  Map<String, dynamic> toJson() => _$ContentResponseDtoToJson(this);
}
