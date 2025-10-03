import 'dart:io';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';
import 'package:zoom_boom/core/base/exceptions.dart';
import 'package:zoom_boom/core/services/ai/info_seek_ai.dart';
import 'package:zoom_boom/features/upload/data/data_source/upload_data_source.dart';

class UploadDataSourceImpl extends UploadDataSource {
  final SupabaseClient _supabase;

  UploadDataSourceImpl(this._supabase);

  // upload content
  @override
  Future<String> uploadContent({
    required String videoUrl,
    required String videoTitle,
    required List<String> hashtags,
    required int viralityScore,
    required String audience,
    required String goal,
  }) async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) {
        throw const ServerException('User not authenticated');
      }
      final contentId = const Uuid().v4();

      final response = await _supabase
          .from('content')
          .insert({
            'id': contentId,
            'video_url': videoUrl,
            'created_at': DateTime.now().toIso8601String(),
            'user_id': userId,
            'virality_score': viralityScore,
            'video_caption': videoTitle,
            'video_hashtags': hashtags.join(' '),
            'audience': audience,
            'goal': goal,
          })
          .select()
          .single();

      return response['id'] as String;
    } on PostgrestException catch (e) {
      throw ServerException('Database error: ${e.message}');
    } on StorageException catch (e) {
      throw ServerException('Storage error: ${e.message}');
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  /// upload content video file
  @override
  Future<String> uploadContentVideoFile({
    required File videoFile,
  }) async {
    try {
      final userId = _supabase.auth.currentUser?.id;
      if (userId == null) {
        throw const ServerException('User not authenticated');
      }
      final fileName = '${DateTime.now().millisecondsSinceEpoch}_${videoFile.path.split('/').last}';
      final storagePath = 'videos/$userId/$fileName';

      await _supabase.storage.from('videos').upload(storagePath, videoFile);

      final publicUrl = _supabase.storage.from('videos').getPublicUrl(storagePath);

      return publicUrl;
    } on DataSourceException catch (e) {
      throw ServerException('Storage error: ${e.message}');
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  /// upload content analytics
  @override
  Future<List<String>> uploadContentAnalytics({
    required String contentId,
    required FinalVideoAnalytics analytics,
  }) async {
    try {
      final contentAnalyticsData = analytics
          .toJson()
          .entries
          .map((entry) => {
                'id': const Uuid().v4(),
                'content_id': contentId,
                'key': entry.key,
                'value': entry.value,
                'value_type': 'string',
                'created_at': DateTime.now().toIso8601String(),
              })
          .toList();

      final response =
          await _supabase.from('content_analytics').insert(contentAnalyticsData).select('id');

      // Masalan, bir nechta id qaytadi
      return response.map((e) => e['id'] as String).toList();
    } on DataSourceException catch (e) {
      throw ServerException('Database error: ${e.message}');
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  /// upload content improvements request: content_improvements 
  /// requires id, content_id, key, value, created_at
  @override
  Future<List<String>> uploadContentImprovements({
    required String contentId,
    required FinalVideoImprovements improvements,
  }) async {
    try {
      final contentImprovementsData = improvements
          .toJson()
          .entries
          .map((entry) => {
                'id': const Uuid().v4(),
                'content_id': contentId,
                'key': entry.key,
                'value': entry.value,
                'created_at': DateTime.now().toIso8601String(),
              })
          .toList();

      final response =
          await _supabase.from('content_improvements').insert(contentImprovementsData).select('id');

      return response.map((e) => e['id'] as String).toList();
    } on DataSourceException catch (e) {
      throw ServerException('Database error: ${e.message}');
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }
}
