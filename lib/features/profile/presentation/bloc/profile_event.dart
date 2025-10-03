part of 'profile_bloc.dart';

@freezed
class ProfileEvent with _$ProfileEvent {
  const factory ProfileEvent.clearAllStates() = _ClearAllStates;

  const factory ProfileEvent.deleteAccount() = _DeleteAccount;

  const factory ProfileEvent.saveUserToDB({
    required String? appsflyerId,
  }) = _SaveUserToDBEvent;

  const factory ProfileEvent.checkIfUserIsAnonymous() = _CheckIfUserIsAnonymousEvent;

  const factory ProfileEvent.getCurrentSubscription() = _GetCurrentSubscriptionEvent;

  const factory ProfileEvent.getUserFromDB() = _GetUserFromDBEvent;

  const factory ProfileEvent.setUserName(String userName, String lastName) = _SetUserNameEvent;
}
