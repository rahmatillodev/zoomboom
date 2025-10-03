import 'package:json_annotation/json_annotation.dart';

part 'content_analytics_dto.g.dart';

@JsonSerializable()
class ContentAnalyticsDto {
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'key')
  final String key;
  @JsonKey(name: 'value')
  final String value;
  @JsonKey(name: 'content_id')
  final String contentId;

  ContentAnalyticsDto({
    required this.id,
    required this.contentId,
    required this.createdAt,
    required this.key,
    required this.value,
  });

  factory ContentAnalyticsDto.fromJson(Map<String, dynamic> json) =>
      _$ContentAnalyticsDtoFromJson(json);

  static List<ContentAnalyticsDto> fromJsonList(List<dynamic> json) =>
      json.map((e) => ContentAnalyticsDto.fromJson(e as Map<String, dynamic>)).toList();

  Map<String, dynamic> toJson() => _$ContentAnalyticsDtoToJson(this);
}
