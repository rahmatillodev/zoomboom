import 'package:zoom_boom/features/projects/data/DTOs/response/content_analytics_dto.dart';
import 'package:zoom_boom/features/projects/data/DTOs/response/content_improvements_dto.dart';
import 'package:zoom_boom/features/projects/data/DTOs/response/content_response_dto.dart';

abstract class ContentDataSource {
  Future<List<ContentResponseDto>> getUserContents(String userId);

  Future<FullContentDto> getFullContentById(String contentId);
}

class FullContentDto {
  final ContentResponseDto content;
  final List<ContentImprovementsDto> improvements;
  final List<ContentAnalyticsDto> analytics;

  FullContentDto({
    required this.content,
    required this.improvements,
    required this.analytics,
  });
}
