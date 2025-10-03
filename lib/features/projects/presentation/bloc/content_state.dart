part of 'content_bloc.dart';

@freezed
class ContentState with _$ContentState {
  const factory ContentState({
    /// Is loading
    @Default(false) bool isLoading,

    /// Is success
    @Default(false) bool isSuccess,

    /// Error message
    @Default(null) String? errorMessage,

    /// Success message
    @Default(null) String? successMessage,

    /// User contents
    @Default(null) List<ContentEntity>? userContents,

    /// Full content
    @Default(null) FullContentDto? fullContent,
  }) = _ContentState;
}
