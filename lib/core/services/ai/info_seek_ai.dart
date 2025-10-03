// // ignore_for_file: avoid_slow_async_io

// import 'dart:convert';
// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
// import 'package:path_provider/path_provider.dart';
// import 'package:video_player/video_player.dart';
// import 'package:video_thumbnail/video_thumbnail.dart';
// import 'package:zoom_boom/core/services/ai/open_ai_config.dart';

// /// Interface for the Viral Video analysis pipeline (step 1 only).
// /// Exposes a single entry point to accept a video file input.
// abstract interface class InfoSeekAI {
//   /// Accepts a [videoFile] for analysis. For now (step 1), this only
//   /// validates input and performs no further processing.
//   ///
//   /// Throws [ArgumentError] if the file is invalid.
//   Future<FinalVideoAnalysisResult> analyzeVideo({
//     required File videoFile,
//     required String videoTitle,
//     required List<String> providedHashtags,
//     required String socialApp,
//     required String audience,
//     required String goal,
//   });
// }

// //  Default implementation for step 1: basic validation only.
// final class InfoSeekAIVideoImpl implements InfoSeekAI {
//   @override
//   Future<FinalVideoAnalysisResult> analyzeVideo({
//     required File videoFile,
//     required String videoTitle,
//     required List<String> providedHashtags,
//     required String socialApp,
//     required String audience,
//     required String goal,
//   }) async {
//     final totalSw = Stopwatch()..start();
//     debugPrint('🚀 [Pipeline] Started video analysis: ${videoFile.path}');

//     // Inline validation
//     if (videoFile.path.isEmpty) {
//       throw ArgumentError('Video file path is empty.');
//     }
//     final exists = await videoFile.exists();
//     if (!exists) {
//       throw ArgumentError('Video file does not exist: ${videoFile.path}');
//     }
//     final length = await videoFile.length();
//     if (length <= 0) {
//       throw ArgumentError('Video file is empty: ${videoFile.path}');
//     }

//     // Extract frames using a private helper (every 2 seconds)
//     final frames = await _extractFramesEveryTwoSeconds(
//       videoFile: videoFile,
//     );
//     if (frames.isEmpty) {
//       throw Exception('No frames were generated from the video.');
//     }

//     // Analyze frames with AI and collect results
//     final analyses = await _analyzeFramesWithAI(frames: frames);
//     // Keep results in-memory for now; later steps may persist or use them
//     if (analyses.isEmpty) {
//       throw Exception('Failed to analyze frames.');
//     }

//     // Final video analysis using all scenes (no transcript for now)

//     final finalResult = await _finalizeVideoAnalysis(
//       sceneAnalyses: analyses,
//       outputDir: frames.first.parent,
//       videoTitle: videoTitle,
//       providedHashtags: providedHashtags,
//       socialApp: socialApp,
//       audience: audience,
//       goal: goal,
//     );
//     totalSw.stop();
//     debugPrint('🏁 [Pipeline] Finished analysis. Total time: ${totalSw.elapsed.inSeconds}s');

//     return finalResult;
//   }

//   Future<List<File>> _extractFramesEveryTwoSeconds({
//     required File videoFile,
//   }) async {
//     final sw = Stopwatch()..start();
//     debugPrint('🎬 [Frames] Extracting frames...');

//     // Prepare output directory
//     final baseTempDir = await getTemporaryDirectory();
//     final sessionDirName = 'video_frames_${DateTime.now().millisecondsSinceEpoch}';
//     final framesDir = Directory('${baseTempDir.path}/$sessionDirName');
//     if (!(await framesDir.exists())) {
//       await framesDir.create(recursive: true);
//     }

//     // Determine duration using video_player
//     final controller = VideoPlayerController.file(videoFile);
//     var duration = Duration.zero;
//     try {
//       await controller.initialize();
//       duration = controller.value.duration;
//     } finally {
//       await controller.dispose();
//     }

//     final totalMs = duration.inMilliseconds;
//     var stepMs = 2000;

//     if (totalMs > 10000) {
//       stepMs = 4000;
//     }

//     final outputFiles = <File>[];
//     var index = 1;

//     Future<void> generateAt(int timeMs) async {
//       final tempPath = await VideoThumbnail.thumbnailFile(
//         video: videoFile.path,
//         timeMs: timeMs,
//         imageFormat: ImageFormat.JPEG,
//         quality: 90,
//         thumbnailPath: framesDir.path,
//       );
//       if (tempPath == null) return;
//       final numberedName = 'frame_${index.toString().padLeft(4, '0')}.jpg';
//       final target = File('${framesDir.path}/$numberedName');
//       try {
//         final moved = await File(tempPath).rename(target.path);
//         outputFiles.add(moved);
//       } catch (_) {
//         try {
//           final copied = await File(tempPath).copy(target.path);
//           outputFiles.add(copied);
//           try {
//             await File(tempPath).delete();
//           } catch (_) {}
//         } catch (_) {
//           outputFiles.add(File(tempPath));
//         }
//       }
//       index += 1;
//     }

//     if (totalMs <= 0) {
//       await generateAt(0);
//       return outputFiles;
//     }

//     for (var t = 0; t < totalMs; t += stepMs) {
//       final frameSw = Stopwatch()..start();
//       await generateAt(t);
//       frameSw.stop();
//       debugPrint(
//           '🖼️ [Frames] Generated frame at ${t ~/ 1000}s in ${frameSw.elapsedMilliseconds}ms');
//     }

//     if (outputFiles.isEmpty) {
//       await generateAt(0);
//     }
//     sw.stop();
//     debugPrint('✅ [Frames] Total extracted: ${outputFiles.length}, took ${sw.elapsed.inSeconds}s');

//     return outputFiles;
//   }

//   Future<List<SceneAnalysisResult>> _analyzeFramesWithAI({
//     required List<File> frames,
//   }) async {
//     final sw = Stopwatch()..start();
//     debugPrint('🤖 [AI] Starting scene analysis for ${frames.length} frames');

//     final results = <SceneAnalysisResult>[];

//     for (final frame in frames) {
//       final frameSw = Stopwatch()..start();

//       try {
//         final dataUri = await _encodeImageAsDataUri(frame);
//         final requestBody = OpenAIConfig.buildSceneAnalysisRequest(imageDataUri: dataUri);

//         final response = await http.post(
//           Uri.parse(OpenAIConfig.openAiAPI),
//           headers: {
//             'Content-Type': 'application/json',
//             'Authorization': 'Bearer ${OpenAIConfig.openAiAPIKey}',
//           },
//           body: jsonEncode(requestBody),
//         );
//         sw.stop();
//         debugPrint(
//             '✅ [FinalAnalysis] Done in ${sw.elapsed.inSeconds}s (status: ${response.statusCode})');

//         if (response.statusCode != 200) {
//           results.add(
//             SceneAnalysisResult(
//               imagePath: frame.path,
//               sceneDescription: '',
//               visibleText: '',
//               error: 'HTTP ${response.statusCode}: ${response.body}',
//             ),
//           );
//           continue;
//         }

//         final data = jsonDecode(response.body) as Map<String, dynamic>;

//         // Parse response: find output -> message -> content -> output_text
//         final output = data['output'] as List<dynamic>?;
//         String? outputText;
//         if (output != null) {
//           for (final item in output) {
//             if (item is Map<String, dynamic> && item['type'] == 'message') {
//               final content = item['content'] as List<dynamic>?;
//               if (content != null) {
//                 for (final c in content) {
//                   if (c is Map<String, dynamic> && c['type'] == 'output_text') {
//                     outputText = c['text'] as String?;
//                     break;
//                   }
//                 }
//               }
//               break;
//             }
//           }
//         }

//         if (outputText == null || outputText.isEmpty) {
//           results.add(
//             SceneAnalysisResult(
//               imagePath: frame.path,
//               sceneDescription: '',
//               visibleText: '',
//               error: 'No output_text found in response',
//             ),
//           );
//           continue;
//         }

//         // The outputText is expected to be a JSON string matching our schema
//         Map<String, dynamic> sceneJson;
//         try {
//           sceneJson = jsonDecode(outputText) as Map<String, dynamic>;
//         } catch (_) {
//           results.add(
//             SceneAnalysisResult(
//               imagePath: frame.path,
//               sceneDescription: '',
//               visibleText: '',
//               error: 'Malformed JSON in output_text',
//             ),
//           );
//           continue;
//         }

//         final sceneDescription = (sceneJson['scene_description'] as String?)?.trim() ?? '';
//         final visibleText = (sceneJson['visible_text'] as String?)?.trim() ?? '';

//         results.add(
//           SceneAnalysisResult(
//             imagePath: frame.path,
//             sceneDescription: sceneDescription,
//             visibleText: visibleText,
//           ),
//         );
//         debugPrint(
//             '📊 [AI] Frame ${frame.path.split("/").last} analyzed in ${frameSw.elapsedMilliseconds}ms');
//       } catch (e) {
//         results.add(
//           SceneAnalysisResult(
//             imagePath: frame.path,
//             sceneDescription: '',
//             visibleText: '',
//             error: e.toString(),
//           ),
//         );
//         debugPrint('❌ [AI] Frame ${frame.path.split("/").last} failed: $e');
//       }
//     }
//     sw.stop();
//     debugPrint('✅ [AI] Completed analysis for ${frames.length} frames in ${sw.elapsed.inSeconds}s');

//     return results;
//   }

//   Future<FinalVideoAnalysisResult> _finalizeVideoAnalysis({
//     required List<SceneAnalysisResult> sceneAnalyses,
//     required Directory outputDir,
//     required String videoTitle,
//     required List<String> providedHashtags,
//     required String socialApp,
//     required String audience,
//     required String goal,
//   }) async {
//     final sw = Stopwatch()..start();
//     debugPrint('📦 [FinalAnalysis] Sending request with ${sceneAnalyses.length} scenes');

//     // Build compact scenes payload
//     final scenes = <Map<String, dynamic>>[];
//     for (var i = 0; i < sceneAnalyses.length; i++) {
//       final s = sceneAnalyses[i];
//       scenes.add({
//         'index': i,
//         't_sec': i * 2, // frames every 2 seconds
//         'scene_description': s.sceneDescription,
//         'visible_text': s.visibleText,
//       });
//     }

//     // Transcript is empty for now
//     const transcript = '';

//     final requestBody = OpenAIConfig.buildFinalVideoAnalysisRequest(
//       scenes: scenes,
//       transcript: transcript,
//       videoTitle: videoTitle,
//       providedHashtags: providedHashtags,
//       socialApp: socialApp,
//       audience: audience,
//       goal: goal,
//     );
//     final stopwatch = Stopwatch()..start();
//     debugPrint('🚀 [FinalAnalysis] Sending final analysis request at ${DateTime.now()}');

//     final response = await http.post(
//       Uri.parse(OpenAIConfig.openAiAPI),
//       headers: {
//         'Content-Type': 'application/json',
//         'Authorization': 'Bearer ${OpenAIConfig.openAiAPIKey}',
//       },
//       body: jsonEncode(requestBody),
//     );

//     stopwatch.stop();
//     debugPrint('✅ [FinalAnalysis] Response received at ${DateTime.now()} '
//         '(elapsed: ${stopwatch.elapsedMilliseconds} ms)');

//     if (response.statusCode != 200) {
//       return Future.error(
//         'Final analysis failed: HTTP ${response.statusCode}\n${response.body}',
//       );
//     }

//     final data = jsonDecode(response.body) as Map<String, dynamic>;

//     // Extract output_text from the response
//     final output = data['output'] as List<dynamic>?;
//     String? outputText;
//     if (output != null) {
//       for (final item in output) {
//         if (item is Map<String, dynamic> && item['type'] == 'message') {
//           final content = item['content'] as List<dynamic>?;
//           if (content != null) {
//             for (final c in content) {
//               if (c is Map<String, dynamic> && c['type'] == 'output_text') {
//                 outputText = c['text'] as String?;
//                 break;
//               }
//             }
//           }
//           break;
//         }
//       }
//     }

//     if (outputText == null || outputText.isEmpty) {
//       throw Exception('Final analysis: no output_text found in response');
//     }

//     Map<String, dynamic> finalJson;
//     try {
//       finalJson = jsonDecode(outputText) as Map<String, dynamic>;
//     } catch (_) {
//       throw Exception('Final analysis: malformed JSON in output_text');
//     }
//     debugPrint('[finalJson:] $finalJson');

//     return FinalVideoAnalysisResult.fromJson(finalJson);
//   }

//   Future<String> _encodeImageAsDataUri(File imageFile) async {
//     final List<int> bytes = await imageFile.readAsBytes();
//     final base64Data = base64Encode(bytes);
//     // Assume JPEGs from our extractor
//     return 'data:image/jpeg;base64,$base64Data';
//   }
// }

// final class SceneAnalysisResult {
//   final String imagePath;
//   final String sceneDescription;
//   final String visibleText;
//   final String? error;

//   const SceneAnalysisResult({
//     required this.imagePath,
//     required this.sceneDescription,
//     required this.visibleText,
//     this.error,
//   });
// }

// final class FinalVideoAnalysisResult {
//   final String id;
//   final File videoFile;
//   final String caption;
//   final int? viralityScore;
//   final String goal;
//   final String audience;
//   final List<String> hastags;
//   final FinalVideoAnalytics analytics;
//   final FinalVideoImprovements improvements;

//   const FinalVideoAnalysisResult({
//     required this.videoFile,
//     required this.id,
//     required this.caption,
//     required this.hastags,
//     required this.analytics,
//     required this.improvements,
//     required this.goal,
//     required this.audience,
//     this.viralityScore,
//   });

//   factory FinalVideoAnalysisResult.fromJson(Map<String, dynamic> json) {
//     return FinalVideoAnalysisResult(
//       viralityScore: json['virality_score'] as int? ?? 50,
//       goal: (json['goal'] as String? ?? '').trim(),
//       audience: (json['audience'] as String? ?? '').trim(),
//       videoFile: File(json['video_file'] as String? ?? ''),
//       id: (json['id'] as String? ?? '').trim(),
//       caption: (json['coption'] as String? ?? '').trim(),
//       hastags: ((json['hastags'] as List?) ?? const [])
//           .whereType<String>()
//           .map((e) => e.trim())
//           .toList(growable: false),
//       analytics: FinalVideoAnalytics.fromJson(
//         (json['analytics'] as Map?)?.cast<String, dynamic>() ?? <String, dynamic>{},
//       ),
//       improvements: FinalVideoImprovements.fromJson(
//         (json['improvements'] as Map?)?.cast<String, dynamic>() ?? <String, dynamic>{},
//       ),
//     );
//   }
// }

// final class FinalVideoAnalytics {
//   final String viralityPotential;
//   final String clickRate;
//   final String trendingSound;
//   final String shares;
//   final String likes;
//   final String views;
//   final String comments;
//   final String commentScore;
//   final String emotionalAppealScore;
//   final String shareabilityScore;
//   final String saveRate;
//   final String estimatedWatchTime;
//   final String averageViewDuration;
//   final String captionQuality;
//   final String cohesionScore;
//   final String emotionalStrength;

//   const FinalVideoAnalytics({
//     required this.viralityPotential,
//     required this.clickRate,
//     required this.trendingSound,
//     required this.shares,
//     required this.likes,
//     required this.views,
//     required this.comments,
//     required this.commentScore,
//     required this.emotionalAppealScore,
//     required this.shareabilityScore,
//     required this.saveRate,
//     required this.estimatedWatchTime,
//     required this.averageViewDuration,
//     required this.captionQuality,
//     required this.cohesionScore,
//     required this.emotionalStrength,
//   });

//   factory FinalVideoAnalytics.fromJson(Map<String, dynamic> json) {
//     String s(String key) => (json[key] as String? ?? '').trim();
//     return FinalVideoAnalytics(
//       viralityPotential: s('virality_potential'),
//       clickRate: s('click_rate'),
//       trendingSound: s('trending_sound'),
//       shares: s('shares'),
//       likes: s('likes'),
//       views: s('views'),
//       comments: s('comments'),
//       commentScore: s('comment_score'),
//       emotionalAppealScore: s('emotional_appeal_score'),
//       shareabilityScore: s('shareability_score'),
//       saveRate: s('save_rate'),
//       estimatedWatchTime: s('estimated_watch_time'),
//       averageViewDuration: s('avarage_view_duration'),
//       captionQuality: s('caption_quality'),
//       cohesionScore: s('cohesion_score'),
//       emotionalStrength: s('emotional_strength'),
//     );
//   }
//   Map<String, dynamic> toJson() {
//     return {
//       'virality_potential': viralityPotential,
//       'click_rate': clickRate,
//       'trending_sound': trendingSound,
//       'shares': shares,
//       'likes': likes,
//       'views': views,
//       'comments': comments,
//       'comment_score': commentScore,
//       'emotional_appeal_score': emotionalAppealScore,
//       'shareability_score': shareabilityScore,
//       'save_rate': saveRate,
//       'estimated_watch_time': estimatedWatchTime,
//       'average_view_duration': averageViewDuration,
//       'caption_quality': captionQuality,
//       'cohesion_score': cohesionScore,
//       'emotional_strength': emotionalStrength,
//     };
//   }
// }

// final class FinalVideoImprovements {
//   final String discovery;
//   final String engagement;
//   final String sharingAndReach;
//   final String retention;
//   final String conversion;

//   const FinalVideoImprovements({
//     required this.discovery,
//     required this.engagement,
//     required this.sharingAndReach,
//     required this.retention,
//     required this.conversion,
//   });

//   factory FinalVideoImprovements.fromJson(Map<String, dynamic> json) {
//     String s(String key) => (json[key] as String? ?? '').trim();
//     return FinalVideoImprovements(
//       discovery: s('discovery'),
//       engagement: s('engagement'),
//       sharingAndReach: s('sharing_and_reach'),
//       retention: s('retention'),
//       conversion: s('conversion'),
//     );
//   }
//   Map<String, dynamic> toJson() {
//     return {
//       'discovery': discovery,
//       'engagement': engagement,
//       'sharing_and_reach': sharingAndReach,
//       'retention': retention,
//       'conversion': conversion,
//     };
//   }
// }

// : avoid_slow_async_io

import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:video_player/video_player.dart';
import 'package:video_thumbnail/video_thumbnail.dart';
import 'package:zoom_boom/core/services/ai/open_ai_config.dart';

/// Interface for the Viral Video analysis pipeline (step 1 only).
/// Exposes a single entry point to accept a video file input.
abstract interface class InfoSeekAI {
  /// Accepts a [videoFile] for analysis. For now (step 1), this only
  /// validates input and performs no further processing.
  ///
  /// Throws [ArgumentError] if the file is invalid.
  Future<FinalVideoAnalysisResult> analyzeVideo({
    required File videoFile,
    required String videoTitle,
    required List<String> providedHashtags,
    required String socialApp,
    required String audience,
    required String goal,
  });
}

//  Default implementation for step 1: basic validation only.
final class InfoSeekAIVideoImpl implements InfoSeekAI {
  @override
  Future<FinalVideoAnalysisResult> analyzeVideo({
    required File videoFile,
    required String videoTitle,
    required List<String> providedHashtags,
    required String socialApp,
    required String audience,
    required String goal,
  }) async {
    // Inline validation
    if (videoFile.path.isEmpty) {
      throw ArgumentError('Video file path is empty.');
    }
    final exists = videoFile.existsSync();
    if (!exists) {
      throw ArgumentError('Video file does not exist: ${videoFile.path}');
    }
    final length = await videoFile.length();
    if (length <= 0) {
      throw ArgumentError('Video file is empty: ${videoFile.path}');
    }

    // Extract frames using a private helper (every 2 seconds)
    final frames = await _extractFramesEveryTwoSeconds(
      videoFile: videoFile,
    );
    if (frames.isEmpty) {
      throw Exception('No frames were generated from the video.');
    }

    // Analyze frames with AI and collect results
    final analyses = await _analyzeFramesWithAI(frames: frames);
    // Keep results in-memory for now; later steps may persist or use them
    if (analyses.isEmpty) {
      throw Exception('Failed to analyze frames.');
    }

    // Final video analysis using all scenes (no transcript for now)

    final finalResult = await _finalizeVideoAnalysis(
      sceneAnalyses: analyses,
      outputDir: frames.first.parent,
      videoTitle: videoTitle,
      providedHashtags: providedHashtags,
      socialApp: socialApp,
      audience: audience,
      goal: goal,
    );

    return finalResult;
  }

  Future<List<File>> _extractFramesEveryTwoSeconds({
    required File videoFile,
  }) async {
    // Prepare output directory
    final baseTempDir = await getTemporaryDirectory();
    final sessionDirName = 'video_frames_${DateTime.now().millisecondsSinceEpoch}';
    final framesDir = Directory('${baseTempDir.path}/$sessionDirName');
    if (!framesDir.existsSync()) {
      await framesDir.create(recursive: true);
    }

    // Determine duration using video_player
    final controller = VideoPlayerController.file(videoFile);
    var duration = Duration.zero;
    try {
      await controller.initialize();
      duration = controller.value.duration;
    } finally {
      await controller.dispose();
    }

    final totalMs = duration.inMilliseconds;
    var stepMs = 2000;

    if (totalMs > 10000) {
      stepMs = 4000;
    }

    final outputFiles = <File>[];
    var index = 1;

    // Future<void> generateAt(int timeMs) async {
    //   final tempPath = await VideoThumbnail.thumbnailFile(
    //     video: videoFile.path,
    //     timeMs: timeMs,
    //     imageFormat: ImageFormat.WEBP,
    //     quality: 90,
    //     thumbnailPath: framesDir.path,
    //   );
    //   if (tempPath == null) return;
    //   final numberedName = 'frame_${index.toString().padLeft(4, '0')}.webp';
    //   final target = File('${framesDir.path}/$numberedName');
    //   try {
    //     final moved = await File(tempPath).rename(target.path);
    //     outputFiles.add(moved);
    //   } catch (_) {
    //     try {
    //       final copied = await File(tempPath).copy(target.path);
    //       outputFiles.add(copied);
    //       try {
    //         await File(tempPath).delete();
    //       } catch (_) {}
    //     } catch (_) {
    //       outputFiles.add(File(tempPath));
    //     }
    //   }
    //   index += 1;
    // }
    Future<void> generateAt(int timeMs) async {
      final tempPath = await VideoThumbnail.thumbnailFile(
        video: videoFile.path,
        timeMs: timeMs,
        imageFormat: ImageFormat.JPEG,
        quality: 80, // dastlab yuqori, keyin compress qilamiz
        thumbnailPath: framesDir.path,
      );
      if (tempPath == null) return;

      final numberedName = 'frame_${index.toString().padLeft(4, '0')}.jpg';
      final target = File('${framesDir.path}/$numberedName');

      try {
        final rawBytes = await File(tempPath).readAsBytes();

        final compressedBytes = await FlutterImageCompress.compressWithList(
          rawBytes,
          minWidth: 512,
          minHeight: 512,
          quality: 35,
          format: CompressFormat.webp,
        );

        await target.writeAsBytes(compressedBytes, flush: true);
        outputFiles.add(target);

        try {
          await File(tempPath).delete();
        } catch (_) {}
      } catch (_) {
        // fallback agar compress ishlamasa
        try {
          final copied = await File(tempPath).copy(target.path);
          outputFiles.add(copied);
        } catch (_) {
          outputFiles.add(File(tempPath));
        }
      }
      index += 1;
    }

    if (totalMs <= 0) {
      await generateAt(0);
      return outputFiles;
    }

    for (var t = 0; t < totalMs; t += stepMs) {
      await generateAt(t);
    }

    if (outputFiles.isEmpty) {
      await generateAt(0);
    }

    return outputFiles;
  }

  Future<List<SceneAnalysisResult>> _analyzeFramesWithAI({
    required List<File> frames,
  }) async {
    final results = <SceneAnalysisResult>[];

    for (final frame in frames) {
      try {
        final dataUri = await _encodeImageAsDataUri(frame);
        final requestBody = OpenAIConfig.buildSceneAnalysisRequest(imageDataUri: dataUri);

        final response = await http.post(
          Uri.parse(OpenAIConfig.openAiAPI),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer ${OpenAIConfig.openAiAPIKey}',
          },
          body: jsonEncode(requestBody),
        );

        if (response.statusCode != 200) {
          results.add(
            SceneAnalysisResult(
              imagePath: frame.path,
              sceneDescription: '',
              visibleText: '',
              error: 'HTTP ${response.statusCode}: ${response.body}',
            ),
          );
          continue;
        }

        final data = jsonDecode(response.body) as Map<String, dynamic>;

        // Parse response: find output -> message -> content -> output_text
        final output = data['output'] as List<dynamic>?;
        String? outputText;
        if (output != null) {
          for (final item in output) {
            if (item is Map<String, dynamic> && item['type'] == 'message') {
              final content = item['content'] as List<dynamic>?;
              if (content != null) {
                for (final c in content) {
                  if (c is Map<String, dynamic> && c['type'] == 'output_text') {
                    outputText = c['text'] as String?;
                    break;
                  }
                }
              }
              break;
            }
          }
        }

        if (outputText == null || outputText.isEmpty) {
          results.add(
            SceneAnalysisResult(
              imagePath: frame.path,
              sceneDescription: '',
              visibleText: '',
              error: 'No output_text found in response',
            ),
          );
          continue;
        }

        // The outputText is expected to be a JSON string matching our schema
        Map<String, dynamic> sceneJson;
        try {
          sceneJson = jsonDecode(outputText) as Map<String, dynamic>;
        } catch (_) {
          results.add(
            SceneAnalysisResult(
              imagePath: frame.path,
              sceneDescription: '',
              visibleText: '',
              error: 'Malformed JSON in output_text',
            ),
          );
          continue;
        }

        final sceneDescription = (sceneJson['scene_description'] as String?)?.trim() ?? '';
        final visibleText = (sceneJson['visible_text'] as String?)?.trim() ?? '';

        results.add(
          SceneAnalysisResult(
            imagePath: frame.path,
            sceneDescription: sceneDescription,
            visibleText: visibleText,
          ),
        );
      } catch (e) {
        results.add(
          SceneAnalysisResult(
            imagePath: frame.path,
            sceneDescription: '',
            visibleText: '',
            error: e.toString(),
          ),
        );
      }
    }

    return results;
  }

  Future<FinalVideoAnalysisResult> _finalizeVideoAnalysis({
    required List<SceneAnalysisResult> sceneAnalyses,
    required Directory outputDir,
    required String videoTitle,
    required List<String> providedHashtags,
    required String socialApp,
    required String audience,
    required String goal,
  }) async {
    // Build compact scenes payload
    final scenes = <Map<String, dynamic>>[];
    for (var i = 0; i < sceneAnalyses.length; i++) {
      final s = sceneAnalyses[i];
      scenes.add({
        'index': i,
        't_sec': i * 2, // frames every 2 seconds
        'scene_description': s.sceneDescription,
        'visible_text': s.visibleText,
      });
    }

    // Transcript is empty for now
    const transcript = '';

    final requestBody = OpenAIConfig.buildFinalVideoAnalysisRequest(
      scenes: scenes,
      transcript: transcript,
      videoTitle: videoTitle,
      providedHashtags: providedHashtags,
      socialApp: socialApp,
      audience: audience,
      goal: goal,
    );

    final response = await http.post(
      Uri.parse(OpenAIConfig.openAiAPI),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer ${OpenAIConfig.openAiAPIKey}',
      },
      body: jsonEncode(requestBody),
    );

    if (response.statusCode != 200) {
      return Future.error(
        'Final analysis failed: HTTP ${response.statusCode}\n${response.body}',
      );
    }

    final data = jsonDecode(response.body) as Map<String, dynamic>;

    // Extract output_text from the response
    final output = data['output'] as List<dynamic>?;
    String? outputText;
    if (output != null) {
      for (final item in output) {
        if (item is Map<String, dynamic> && item['type'] == 'message') {
          final content = item['content'] as List<dynamic>?;
          if (content != null) {
            for (final c in content) {
              if (c is Map<String, dynamic> && c['type'] == 'output_text') {
                outputText = c['text'] as String?;
                break;
              }
            }
          }
          break;
        }
      }
    }

    if (outputText == null || outputText.isEmpty) {
      throw Exception('Final analysis: no output_text found in response');
    }

    Map<String, dynamic> finalJson;
    try {
      finalJson = jsonDecode(outputText) as Map<String, dynamic>;
    } catch (_) {
      throw Exception('Final analysis: malformed JSON in output_text');
    }
    debugPrint('[finalJson:] $finalJson');

    return FinalVideoAnalysisResult.fromJson(finalJson);
  }

  Future<String> _encodeImageAsDataUri(File imageFile) async {
    final List<int> bytes = await imageFile.readAsBytes();
    final base64Data = base64Encode(bytes);
    // Assume JPEGs from our extractor
    return 'data:image/jpeg;base64,$base64Data';
  }
}

final class SceneAnalysisResult {
  final String imagePath;
  final String sceneDescription;
  final String visibleText;
  final String? error;

  const SceneAnalysisResult({
    required this.imagePath,
    required this.sceneDescription,
    required this.visibleText,
    this.error,
  });
}

final class FinalVideoAnalysisResult {
  final String id;
  final File videoFile;
  final String caption;
  final int? viralityScore;
  final String goal;
  final String audience;
  final List<String> hastags;
  final FinalVideoAnalytics analytics;
  final FinalVideoImprovements improvements;

  const FinalVideoAnalysisResult({
    required this.videoFile,
    required this.id,
    required this.caption,
    required this.hastags,
    required this.analytics,
    required this.improvements,
    required this.goal,
    required this.audience,
    this.viralityScore,
  });

  factory FinalVideoAnalysisResult.fromJson(Map<String, dynamic> json) {
    final analytics = FinalVideoAnalytics.fromJson(
      (json['analytics'] as Map?)?.cast<String, dynamic>() ?? <String, dynamic>{},
    );

    return FinalVideoAnalysisResult(
      viralityScore: json['virality_score'] as int? ?? int.parse(analytics.viralityPotential),
      goal: (json['goal'] as String? ?? '').trim(),
      audience: (json['audience'] as String? ?? '').trim(),
      videoFile: File(json['video_file'] as String? ?? ''),
      id: (json['id'] as String? ?? '').trim(),
      caption: (json['coption'] as String? ?? '').trim(),
      hastags: ((json['hastags'] as List?) ?? const [])
          .whereType<String>()
          .map((e) => e.trim())
          .toList(growable: false),
      analytics: analytics,
      improvements: FinalVideoImprovements.fromJson(
        (json['improvements'] as Map?)?.cast<String, dynamic>() ?? <String, dynamic>{},
      ),
    );
  }
}

final class FinalVideoAnalytics {
  final String viralityPotential;
  final String clickRate;
  final String trendingSound;
  final String shares;
  final String likes;
  final String views;
  final String comments;
  final String commentScore;
  final String emotionalAppealScore;
  final String shareabilityScore;
  final String saveRate;
  final String subscriberGrowth;
  final String audienceRetention;
  final String estimatedWatchTime;
  final String averageViewDuration;
  final String captionQuality;
  final String cohesionScore;
  final String emotionalStrength;

  const FinalVideoAnalytics({
    required this.viralityPotential,
    required this.clickRate,
    required this.trendingSound,
    required this.shares,
    required this.likes,
    required this.views,
    required this.comments,
    required this.commentScore,
    required this.emotionalAppealScore,
    required this.shareabilityScore,
    required this.saveRate,
    required this.subscriberGrowth,
    required this.audienceRetention,
    required this.estimatedWatchTime,
    required this.averageViewDuration,
    required this.captionQuality,
    required this.cohesionScore,
    required this.emotionalStrength,
  });

  factory FinalVideoAnalytics.fromJson(Map<String, dynamic> json) {
    String s(String key) => (json[key] as String? ?? '').trim();
    return FinalVideoAnalytics(
      viralityPotential: s('virality_potential'),
      clickRate: s('click_rate'),
      trendingSound: s('trending_sound'),
      shares: s('shares'),
      likes: s('likes'),
      views: s('views'),
      comments: s('comments'),
      commentScore: s('comment_score'),
      emotionalAppealScore: s('emotional_appeal_score'),
      shareabilityScore: s('shareability_score'),
      saveRate: s('save_rate'),
      subscriberGrowth: s('subscriber_growth'),
      audienceRetention: s('audience_retention'),
      estimatedWatchTime: s('estimated_watch_time'),
      averageViewDuration: s('avarage_view_duration'),
      captionQuality: s('caption_quality'),
      cohesionScore: s('cohesion_score'),
      emotionalStrength: s('emotional_strength'),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'virality_potential': viralityPotential,
      'click_rate': clickRate,
      'trending_sound': trendingSound,
      'shares': shares,
      'likes': likes,
      'views': views,
      'comments': comments,
      'comment_score': commentScore,
      'emotional_appeal_score': emotionalAppealScore,
      'shareability_score': shareabilityScore,
      'save_rate': saveRate,
      'subscriber_growth': subscriberGrowth,
      'audience_retention': audienceRetention,
      'estimated_watch_time': estimatedWatchTime,
      'average_view_duration': averageViewDuration,
      'caption_quality': captionQuality,
      'cohesion_score': cohesionScore,
      'emotional_strength': emotionalStrength,
    };
  }
}

final class FinalVideoImprovements {
  final String discovery;
  final String engagement;
  final String sharingAndReach;
  final String retention;
  final String conversion;

  const FinalVideoImprovements({
    required this.discovery,
    required this.engagement,
    required this.sharingAndReach,
    required this.retention,
    required this.conversion,
  });

  factory FinalVideoImprovements.fromJson(Map<String, dynamic> json) {
    String s(String key) => (json[key] as String? ?? '').trim();
    return FinalVideoImprovements(
      discovery: s('discovery'),
      engagement: s('engagement'),
      sharingAndReach: s('sharing_and_reach'),
      retention: s('retention'),
      conversion: s('conversion'),
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'discovery': discovery,
      'engagement': engagement,
      'sharing_and_reach': sharingAndReach,
      'retention': retention,
      'conversion': conversion,
    };
  }
}
