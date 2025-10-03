import 'dart:io';

import 'package:zoom_boom/core/base/either.dart';
import 'package:zoom_boom/core/services/ai/info_seek_ai.dart';

abstract class UploadRepository {
  Future<Either<String, String>> uploadContent({
    required String videoUrl,
    required String videoTitle,
    required List<String> hashtags,
    required int viralityScore,
    required String audience,
    required String goal,
  });

  Future<Either<String, String>> uploadContentVideoFile({
    required File videoFile,
  });

  Future<Either<String, String>> uploadContentAnalytics({
    required String contentId,
    required FinalVideoAnalytics analytics,
  });

  Future<Either<String, String>> uploadContentImprovements({
    required String contentId,
    required FinalVideoImprovements improvements,
  });
}
