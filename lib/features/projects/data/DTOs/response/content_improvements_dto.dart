import 'package:json_annotation/json_annotation.dart';

part 'content_improvements_dto.g.dart';

@JsonSerializable()
class ContentImprovementsDto {
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'content_id')
  final String contentId;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'key')
  final String key;
  @JsonKey(name: 'value')
  final String value;

  ContentImprovementsDto({
    required this.id,
    required this.contentId,
    required this.createdAt,
    required this.key,
    required this.value,
  });

  factory ContentImprovementsDto.fromJson(Map<String, dynamic> json) =>
      _$ContentImprovementsDtoFromJson(json);

  static List<ContentImprovementsDto> fromJsonList(List<dynamic> json) =>
      json.map((e) => ContentImprovementsDto.fromJson(e as Map<String, dynamic>)).toList();

  Map<String, dynamic> toJson() => _$ContentImprovementsDtoToJson(this);
}
