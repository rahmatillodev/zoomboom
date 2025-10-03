// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_analytics_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContentAnalyticsDto _$ContentAnalyticsDtoFromJson(Map<String, dynamic> json) =>
    ContentAnalyticsDto(
      id: json['id'] as String,
      contentId: json['content_id'] as String,
      createdAt: json['created_at'] as String,
      key: json['key'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$ContentAnalyticsDtoToJson(
        ContentAnalyticsDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt,
      'key': instance.key,
      'value': instance.value,
      'content_id': instance.contentId,
    };
