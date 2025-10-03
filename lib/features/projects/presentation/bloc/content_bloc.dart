import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zoom_boom/features/projects/data/data_source/content_data_source.dart';
import 'package:zoom_boom/features/projects/domain/entities/content_entity.dart';
import 'package:zoom_boom/features/projects/domain/repository/content_repository.dart';

part 'content_bloc.freezed.dart';
part 'content_event.dart';
part 'content_state.dart';

class ContentBloc extends Bloc<ContentEvent, ContentState> {
  final ContentRepository _contentRepository;

  ContentBloc(this._contentRepository) : super(const _ContentState()) {
    on<ContentEvent>((event, emit) async {
      await event.map(
        getUserContents: (e) => _onGetUserContents(e, emit),
        getFullContentById: (e) => _onGetFullContentById(e, emit),
      );
    });
  }

  Future<void> _onGetUserContents(
    _GetUserContents event,
    Emitter<ContentState> emit,
  ) async {
    emit(state.copyWith(
        isLoading: true, errorMessage: null, successMessage: null, isSuccess: false));

    final userId = Supabase.instance.client.auth.currentUser?.id ?? '';

    if (userId.isEmpty) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: 'User not authenticated. Please log in again.',
        successMessage: null,
        isSuccess: false,
      ));
      return;
    }

    final result = await _contentRepository.getUserContents(userId);

    result.fold(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error,
        successMessage: null,
        isSuccess: false,
      )),
      (data) => emit(state.copyWith(
        isLoading: false,
        userContents: data,
        isSuccess: true,
      )),
    );
  }

  Future<void> _onGetFullContentById(
    _GetFullContentById event,
    Emitter<ContentState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
      isSuccess: false,
    ));

    final result = await _contentRepository.getFullContentById(event.contentId);

    result.fold(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error,
        successMessage: null,
        isSuccess: false,
      )),
      (data) => emit(state.copyWith(
        isLoading: false,
        fullContent: data,
        isSuccess: true,
      )),
    );
  }
}
