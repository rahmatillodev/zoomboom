import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zoom_boom/core/base/exceptions.dart';
import 'package:zoom_boom/features/projects/data/DTOs/response/content_analytics_dto.dart';
import 'package:zoom_boom/features/projects/data/DTOs/response/content_improvements_dto.dart';
import 'package:zoom_boom/features/projects/data/DTOs/response/content_response_dto.dart';
import 'package:zoom_boom/features/projects/data/data_source/content_data_source.dart';

class ContentDataSourceImpl extends ContentDataSource {
  final SupabaseClient _supabase;

  ContentDataSourceImpl(this._supabase);

  @override
  Future<List<ContentResponseDto>> getUserContents(String userId) async {
    try {
      if (userId.isEmpty) {
        throw const ServerException('User not authenticated');
      }
      final contentRes = await _supabase
          .from('content')
          .select()
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      return ContentResponseDto.fromJsonList(contentRes);
    } on PostgrestException catch (e) {
      throw ServerException('Database error: ${e.message}');
    } on DataSourceException {
      rethrow;
    } catch (e) {
      throw ServerException('Unexpected error: $e');
    }
  }

  @override
  Future<FullContentDto> getFullContentById(String contentId) async {
    try {
      final contentRes =
          await _supabase.from('content').select().eq('id', contentId).limit(1).single();

      final content = ContentResponseDto.fromJson(contentRes);

      final improvementsRes =
          await _supabase.from('content_improvements').select().eq('content_id', contentId);

      final improvements = ContentImprovementsDto.fromJsonList(improvementsRes);

      final analyticsRes =
          await _supabase.from('content_analytics').select().eq('content_id', contentId);

      final analytics = ContentAnalyticsDto.fromJsonList(analyticsRes);

      return FullContentDto(improvements: improvements, analytics: analytics, content: content);
    } on DataSourceException {
      rethrow;
    }
  }
}
