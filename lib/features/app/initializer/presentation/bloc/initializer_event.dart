part of 'initializer_bloc.dart';

/// Events for the InitializerBloc.
@freezed
class InitializerEvent with _$InitializerEvent {
  /// Event to check the status of the initializer.
  const factory InitializerEvent.checkStatus() = _CheckStatus;

  /// Event to log out of the initializer.
  const factory InitializerEvent.logOut() = _LogOut;
}
