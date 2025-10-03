// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContentResponseDto _$ContentResponseDtoFromJson(Map<String, dynamic> json) =>
    ContentResponseDto(
      id: json['id'] as String,
      createdAt: json['created_at'] as String,
      userId: json['user_id'] as String,
      videoUrl: json['video_url'] as String,
      viralityScore: (json['virality_score'] as num).toInt(),
      videoCaption: json['video_caption'] as String,
      videoHashtags: json['video_hashtags'] as String,
      audience: json['audience'] as String,
      goal: json['goal'] as String,
      aiCaption: json['ai_caption'] as String?,
      aiHashtags: json['ai_hashtags'] as String?,
      aiViralityScore: (json['ai_virality_score'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ContentResponseDtoToJson(ContentResponseDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt,
      'user_id': instance.userId,
      'video_url': instance.videoUrl,
      'virality_score': instance.viralityScore,
      'video_caption': instance.videoCaption,
      'video_hashtags': instance.videoHashtags,
      'audience': instance.audience,
      'goal': instance.goal,
      'ai_caption': instance.aiCaption,
      'ai_hashtags': instance.aiHashtags,
      'ai_virality_score': instance.aiViralityScore,
    };
