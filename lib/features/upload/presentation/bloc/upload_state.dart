part of 'upload_bloc.dart';

@freezed
class UploadState with _$UploadState {
  const factory UploadState({
    @Default(false) bool isLoading,
    @Default(false) bool isSuccess,
    @Default(null) String? errorMessage,
    @Default(null) String? successMessage,
    @Default(null) String? contentId,
    @Default(null) dynamic result,
    @Default(null) String? videoUrl,
  }) = _UploadState;
}
