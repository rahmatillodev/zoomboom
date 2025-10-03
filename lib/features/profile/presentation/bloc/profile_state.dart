part of 'profile_bloc.dart';

@freezed
class ProfileState with _$ProfileState {
  const factory ProfileState({
    /// Is loading
    @Default(false) bool isLoading,

    /// Is success
    @Default(false) bool isSuccess,

    /// Is delete account success
    @Default(false) bool isDeleteAccountSuccess,

    /// Error message
    @Default(null) String? errorMessage,

    /// Success message
    @Default(null) String? successMessage,

    /// User from DB
    @Default(null) UserEntity? userFromDB,

    /// Current subscription
    @Default(null) EntitlementInfo? currentSubscription,

    /// username
    @Default(null) String? userName,

    /// lastname
    @Default(null) String? lastName,
  }) = _ProfileState;
}
