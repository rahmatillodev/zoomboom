part of 'initializer_bloc.dart';

/// States for the InitializerBloc.
@freezed
class InitializerState with _$InitializerState {
  /// Initial state of the InitializerBloc.
  const factory InitializerState.load() = _Loading;

  /// State when the user is authenticated.
  const factory InitializerState.authenticated() = _Authenticated;

  /// State when the user is unauthenticated.
  const factory InitializerState.unAuthenticated() = _UnAuthenticated;

  /// State when the user's subscription is expired.
  const factory InitializerState.subscriptionExpired() = _SubscriptionExpired;

  /// State when the user is not connected to the internet.
  const factory InitializerState.noConnection() = _NoConnection;

  /// State when the user is onboarding.
  const factory InitializerState.onboarding() = _Onboarding;
}
