import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:zoom_boom/core/services/ai/info_seek_ai.dart';
import 'package:zoom_boom/features/upload/domain/repository/upload_repository.dart';

part 'upload_bloc.freezed.dart';
part 'upload_event.dart';
part 'upload_state.dart';

class UploadBloc extends Bloc<UploadEvent, UploadState> {
  final UploadRepository _uploadRepository;
  final InfoSeekAI _aiService;

  UploadBloc(this._uploadRepository, this._aiService) : super(const _UploadState()) {
    on<UploadEvent>((event, emit) async {
      await event.map(
        uploadContent: (e) => _onUploadContent(e, emit),
        uploadContentVideoFile: (e) => _onUploadContentVideoFile(e, emit),
        uploadContentAnalytics: (e) => _onUploadContentAnalytics(e, emit),
        uploadContentImprovements: (e) => _onUploadContentImprovements(e, emit),
        analyzeVideo: (e) => _onAnalyzeVideo(e, emit),
      );
    });
  }

  Future<void> _onUploadContent(
    _UploadContent event,
    Emitter<UploadState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      errorMessage: null,
      successMessage: null,
      isSuccess: false,
    ));

    final result = await _uploadRepository.uploadContent(
      videoUrl: event.videoUrl,
      videoTitle: event.videoTitle,
      hashtags: event.hashtags,
      viralityScore: event.viralityScore,
      audience: event.audience,
      goal: event.goal,
    );

    result.fold(
      (error) => emit(state.copyWith(
        isLoading: false,
        errorMessage: error,
        isSuccess: false,
      )),
      (contentId) => emit(state.copyWith(
        isLoading: false,
        successMessage: 'Content created successfully',
        contentId: contentId,
        isSuccess: true,
      )),
    );
  }

  Future<void> _onUploadContentVideoFile(
    _UploadContentVideoFile event,
    Emitter<UploadState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null, successMessage: null));

    final result = await _uploadRepository.uploadContentVideoFile(
      videoFile: event.videoFile,
    );

    result.fold(
      (error) => emit(state.copyWith(isLoading: false, errorMessage: error)),
      (publicUrl) => emit(state.copyWith(
        isLoading: false,
        successMessage: 'Video uploaded successfully',
        videoUrl: publicUrl,
      )),
    );
  }

  Future<void> _onUploadContentAnalytics(
    _UploadContentAnalytics event,
    Emitter<UploadState> emit,
  ) async {
    emit(state.copyWith(
        isLoading: true, errorMessage: null, successMessage: null, isSuccess: false));

    final result = await _uploadRepository.uploadContentAnalytics(
      contentId: event.contentId,
      analytics: event.analytics,
    );

    result.fold(
      (error) => emit(state.copyWith(isLoading: false, errorMessage: error, isSuccess: false)),
      (success) => emit(state.copyWith(isLoading: false, successMessage: success, isSuccess: true)),
    );
  }

  Future<void> _onUploadContentImprovements(
    _UploadContentImprovements event,
    Emitter<UploadState> emit,
  ) async {
    emit(state.copyWith(
        isLoading: true, errorMessage: null, successMessage: null, isSuccess: false));

    final result = await _uploadRepository.uploadContentImprovements(
      contentId: event.contentId,
      improvements: event.improvements,
    );

    result.fold(
      (error) => emit(state.copyWith(isLoading: false, errorMessage: error, isSuccess: false)),
      (success) => emit(state.copyWith(isLoading: false, successMessage: success, isSuccess: true)),
    );
  }

  Future<void> _onAnalyzeVideo(
    _AnalyzeVideo event,
    Emitter<UploadState> emit,
  ) async {
    emit(state.copyWith(
      isLoading: true,
      isSuccess: false,
      errorMessage: null,
      result: null,
    ));

    try {
      final result = await _aiService.analyzeVideo(
        videoFile: event.videoFile,
        videoTitle: event.videoTitle,
        providedHashtags: event.hashtags,
        socialApp: event.socialApp,
        audience: event.audience,
        goal: event.goal,
      );

      emit(state.copyWith(
        isLoading: false,
        isSuccess: true,
        result: result,
        successMessage: 'Video analyzed successfully',
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        isSuccess: false,
        errorMessage: e.toString(),
      ));
    }
  }
}
