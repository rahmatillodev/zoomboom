import 'package:zoom_boom/core/base/either.dart';
import 'package:zoom_boom/features/projects/data/data_source/content_data_source.dart';
import 'package:zoom_boom/features/projects/domain/entities/content_entity.dart';

abstract class ContentRepository {
  Future<Either<String, List<ContentEntity>>> getUserContents(String userId);

  Future<Either<String, FullContentDto>> getFullContentById(String contentId);
}
