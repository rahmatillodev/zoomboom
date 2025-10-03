part of 'auth_bloc.dart';

@freezed
class AuthEvent with _$AuthEvent {
  const factory AuthEvent.signInWithGoogle() = _SignInWithGoogleEvent;

  const factory AuthEvent.signInWithApple() = _SignInWithAppleEvent;

  const factory AuthEvent.setUserStatus({
    required bool isNewUser,
  }) = _SetUserStatusEvent;
}
