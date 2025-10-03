// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_improvements_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContentImprovementsDto _$ContentImprovementsDtoFromJson(
        Map<String, dynamic> json) =>
    ContentImprovementsDto(
      id: json['id'] as String,
      contentId: json['content_id'] as String,
      createdAt: json['created_at'] as String,
      key: json['key'] as String,
      value: json['value'] as String,
    );

Map<String, dynamic> _$ContentImprovementsDtoToJson(
        ContentImprovementsDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'content_id': instance.contentId,
      'created_at': instance.createdAt,
      'key': instance.key,
      'value': instance.value,
    };
