import 'package:zoom_boom/core/base/either.dart';
import 'package:zoom_boom/core/base/exceptions.dart';
import 'package:zoom_boom/features/projects/data/data_source/content_data_source.dart';
import 'package:zoom_boom/features/projects/domain/entities/content_entity.dart';
import 'package:zoom_boom/features/projects/domain/repository/content_repository.dart';

final class ContentRepositoryImpl implements ContentRepository {
  final ContentDataSource _contentDataSource;

  ContentRepositoryImpl(this._contentDataSource);

  @override
  Future<Either<String, List<ContentEntity>>> getUserContents(String userId) async {
    try {
      final result = await _contentDataSource.getUserContents(userId);
      return right(result.map((e) => e.toContentEntity).toList());
    } on DataSourceException catch (e) {
      return left(e.message);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Either<String, FullContentDto>> getFullContentById(String contentId) async {
    try {
      final result = await _contentDataSource.getFullContentById(contentId);
      return right(result);
    } on DataSourceException catch (e) {
      return left(e.message);
    } catch (e) {
      rethrow;
    }
  }

  // @override
  // Future<Either<String, String>> uploadContentWithAnalysis({
  //   required File videoFile,
  //   required String videoTitle,
  //   required List<String> hashtags,
  //   required FinalVideoAnalytics analysis,
  //   required FinalVideoImprovements improvements,
  //   required int viralityScore,
  //   required String audience,
  //   required String goal,
  // }) async {
  //   try {
  //     final contentId = await _contentDataSource.uploadContentWithAnalysis(
  //       videoFile: videoFile,
  //       videoTitle: videoTitle,
  //       hashtags: hashtags,
  //       analytics: analysis,
  //       improvements: improvements,
  //       viralityScore: viralityScore,
  //       audience: audience,
  //       goal: goal,
  //     );
  //     return right(contentId);
  //   } on DataSourceException catch (e) {
  //     return left(e.message);
  //   } catch (e) {
  //     rethrow;
  //   }
  // }
}
