import 'package:zoom_boom/features/projects/data/DTOs/response/content_response_dto.dart';

class ContentEntity {
  final String id;
  final String userId;
  final String videoUrl;
  final int viralityScore;
  final String videoCaption;
  final String videoHashtags;
  final String audience;
  final String goal;
  final String createdAt;

  ContentEntity({
    required this.id,
    required this.userId,
    required this.videoUrl,
    required this.viralityScore,
    required this.videoCaption,
    required this.videoHashtags,
    required this.audience,
    required this.goal,
    required this.createdAt,
  });

  static ContentEntity empty = ContentEntity(
    id: '',
    userId: '',
    videoUrl: '',
    viralityScore: 0,
    videoCaption: '',
    videoHashtags: '',
    audience: '',
    goal: '',
    createdAt: '',
  );

  @override
  String toString() {
    return 'ProjectEntity(id: $id, userId: $userId, videoUrl: $videoUrl, viralityScore: $viralityScore, videoCaption: $videoCaption, videoHashtags: $videoHashtags, audience: $audience, goal: $goal, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ContentEntity &&
        other.id == id &&
        other.userId == userId &&
        other.videoUrl == videoUrl &&
        other.viralityScore == viralityScore &&
        other.videoCaption == videoCaption &&
        other.videoHashtags == videoHashtags &&
        other.audience == audience &&
        other.goal == goal &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        userId.hashCode ^
        videoUrl.hashCode ^
        viralityScore.hashCode ^
        videoCaption.hashCode ^
        videoHashtags.hashCode ^
        audience.hashCode ^
        goal.hashCode ^
        createdAt.hashCode;
  }
}

extension ToContentEntity on ContentResponseDto {
  ContentEntity get toContentEntity => ContentEntity(
        id: id,
        userId: userId,
        videoUrl: videoUrl,
        viralityScore: viralityScore,
        videoCaption: videoCaption,
        videoHashtags: videoHashtags,
        audience: audience,
        goal: goal,
        createdAt: createdAt,
      );
}
