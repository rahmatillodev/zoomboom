part of 'upload_bloc.dart';

@freezed
class UploadEvent with _$UploadEvent {
  const factory UploadEvent.uploadContent({
    required String videoUrl,
    required String videoTitle,
    required List<String> hashtags,
    required int viralityScore,
    required String audience,
    required String goal,
  }) = _UploadContent;
  const factory UploadEvent.uploadContentVideoFile({
    required File videoFile,
  }) = _UploadContentVideoFile;
  const factory UploadEvent.uploadContentAnalytics({
    required String contentId,
    required FinalVideoAnalytics analytics,
  }) = _UploadContentAnalytics;
  const factory UploadEvent.uploadContentImprovements({
    required String contentId,
    required FinalVideoImprovements improvements,
  }) = _UploadContentImprovements;
  const factory UploadEvent.analyzeVideo({
    required File videoFile,
    required String videoTitle,
    required List<String> hashtags,
    required String socialApp,
    required String audience,
    required String goal,
  }) = _AnalyzeVideo;
}
