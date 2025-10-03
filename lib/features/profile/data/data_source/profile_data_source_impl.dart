import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zoom_boom/core/base/exceptions.dart';
import 'package:zoom_boom/features/profile/data/DTOs/response/user_dto.dart';
import 'package:zoom_boom/features/profile/data/data_source/profile_data_source.dart';
import 'package:zoom_boom/features/profile/domain/entities/user_entity.dart';

class ProfileDataSourceImpl extends ProfileDataSource {
  /// Supabase client
  final SupabaseClient _supabase;

  /// Constructor
  ProfileDataSourceImpl(this._supabase);

  /// Save user to DB
  @override
  Future<UserDto> saveUserToDB(UserEntity user) async {
    try {
      final userDto = UserDto.fromEntity(user).toJson();

      // Check if user already exists
      final existingUser =
          await _supabase.from('users').select().eq('id', user.id ?? '').maybeSingle();

      if (existingUser != null) {
        return UserDto.fromJson(existingUser);
      }

      final res = await _supabase.from('users').insert(userDto).select().single();

      return UserDto.fromJson(res);
    } on DataSourceException {
      rethrow;
    }
  }

  /// Get user from DB
  @override
  Future<UserDto> getUserFromDB() async {
    try {
      final userId = _supabase.auth.currentUser?.id ?? '';

      final user = await _supabase.from('users').select().eq('id', userId).single();

      return UserDto.fromJson(user);
    } on DataSourceException {
      rethrow;
    }
  }

  /// Save user to DB
  @override
  Future<void> deleteAccount(
    String userId,
  ) async {
    try {
      await _supabase.from('users').delete().eq('id', userId);

      await _supabase.auth.signOut();
    } on DataSourceException {
      rethrow;
    }
  }
}
