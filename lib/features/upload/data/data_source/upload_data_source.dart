import 'dart:io';

import 'package:zoom_boom/core/services/ai/info_seek_ai.dart';

abstract class UploadDataSource {
  Future<String> uploadContent({
    required String videoUrl,
    required String videoTitle,
    required List<String> hashtags,
    required int viralityScore,
    required String audience,
    required String goal,
  });

  Future<List<String>> uploadContentAnalytics({
    required String contentId,
    required FinalVideoAnalytics analytics,
  });

  Future<List<String>> uploadContentImprovements({
    required String contentId,
    required FinalVideoImprovements improvements,
  });

  Future<String> uploadContentVideoFile({
    required File videoFile,
  });
}
