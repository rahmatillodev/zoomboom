import 'dart:io';

import 'package:zoom_boom/core/base/either.dart';
import 'package:zoom_boom/core/base/exceptions.dart';
import 'package:zoom_boom/core/services/ai/info_seek_ai.dart';
import 'package:zoom_boom/features/upload/data/data_source/upload_data_source.dart';
import 'package:zoom_boom/features/upload/domain/repository/upload_repository.dart';

final class UploadRepositoryImpl implements UploadRepository {
  final UploadDataSource _uploadDataSource;

  UploadRepositoryImpl(this._uploadDataSource);

  @override
  Future<Either<String, String>> uploadContent({
    required String videoUrl,
    required String videoTitle,
    required List<String> hashtags,
    required int viralityScore,
    required String audience,
    required String goal,
  }) async {
    try {
      final result = await _uploadDataSource.uploadContent(
        videoUrl: videoUrl,
        videoTitle: videoTitle,
        hashtags: hashtags,
        viralityScore: viralityScore,
        audience: audience,
        goal: goal,
      );
      return right(result);
    } on DataSourceException catch (e) {
      return left(e.message);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Either<String, String>> uploadContentVideoFile({
    required File videoFile,
  }) async {
    try {
      final result = await _uploadDataSource.uploadContentVideoFile(
        videoFile: videoFile,
      );
      return right(result);
    } on DataSourceException catch (e) {
      return left(e.message);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Either<String, String>> uploadContentAnalytics({
    required String contentId,
    required FinalVideoAnalytics analytics,
  }) async {
    try {
      final result = await _uploadDataSource.uploadContentAnalytics(
        contentId: contentId,
        analytics: analytics,
      );
      return right(result.join(','));
    } on DataSourceException catch (e) {
      return left(e.message);
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<Either<String, String>> uploadContentImprovements({
    required String contentId,
    required FinalVideoImprovements improvements,
  }) async {
    try {
      final result = await _uploadDataSource.uploadContentImprovements(
        contentId: contentId,
        improvements: improvements,
      );
      return right(result.join(','));
    } on DataSourceException catch (e) {
      return left(e.message);
    } catch (e) {
      rethrow;
    }
  }
}
