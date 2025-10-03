part of 'auth_bloc.dart';

@freezed
class AuthState with _$AuthState {
  const factory AuthState({
    @Default(false) bool isLoading,
    @Default(false) bool isGoogleLoading,
    @Default(false) bool isAppleLoading,
    @Default(false) bool isSuccess,
    @Default(false) bool isGoogleSuccess,
    @Default(false) bool isAppleSuccess,
    @Default(null) String? errorMessage,
    @Default(null) String? successMessage,
    @Default(null) User? user,
  }) = _AuthState;
}
