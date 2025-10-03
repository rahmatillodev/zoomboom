/// Interface for the Initializer Repository.
abstract class InitializerRepository {
  /// Checks if the user is authenticated.
  Future<bool> checkAuthState();

  /// Checks if the user is new.
  Future<bool> checkNewUser();

  /// Clears the authentication state.
  Future<bool> clearAuthState();
}
