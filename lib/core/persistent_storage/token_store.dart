import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Interface for managing authentication tokens in persistent storage
abstract class TokenStore {
  /// Gets the stored token entity
  Future<TokenEntity?> getToken();

  /// Gets the stored user id
  Future<String> getUserId();

  /// Saves the token entity to storage
  Future<bool> setToken(TokenEntity token);

  /// Clears the stored token
  Future<bool> clearToken();

  /// Checks if the user is a new user
  Future<bool> isNewUser();

  /// Sets the new user status
  Future<bool> setNewUser({
    required bool isNewUser,
  });

  /// Sets the FCM token
  Future<bool> setFCMToken({
    required String fcmToken,
  });

  /// Gets the FCM token
  Future<String> getFCMToken();
}

/// Entity representing an authentication token
final class TokenEntity {
  /// Access token
  final String accessToken;

  /// Refresh token
  final String refreshToken;

  /// Id token
  final String idToken;

  /// User id
  final String userId;

  /// Token type
  final String tokenType;

  /// Token expiration date
  final DateTime expirationDate;

  /// Creates a new [TokenEntity] with the given properties
  const TokenEntity({
    required this.accessToken,
    required this.refreshToken,
    required this.idToken,
    required this.userId,
    required this.tokenType,
    required this.expirationDate,
  });

  /// Creates a new [TokenEntity] from a JSON map
  factory TokenEntity.fromJson(Map<String, dynamic> json) => TokenEntity(
        accessToken: json['accessToken'].toString(),
        refreshToken: json['refreshToken'].toString(),
        idToken: json['idToken'].toString(),
        userId: json['userId'].toString(),
        tokenType: json['tokenType'].toString(),
        expirationDate: DateTime.parse(json['expirationDate'].toString()),
      );

  /// Converts the token entity to a JSON map
  Map<String, dynamic> toJson() => {
        'accessToken': accessToken,
        'refreshToken': refreshToken,
        'idToken': idToken,
        'userId': userId,
        'tokenType': tokenType,
        'expirationDate': expirationDate.toIso8601String(),
      };
}

/// Implementation of [TokenStore] using SharedPreferences
final class TokenStoreImpl implements TokenStore {
  /// Key used for storing tokens in SharedPreferences
  static const _tokenKey = 'auth_params';

  /// Key used for storing new user status in SharedPreferences
  static const _newUserKey = 'new_user';

  /// Key used for storing FCM token in SharedPreferences
  static const _fcmTokenKey = 'fcm_token';

  /// SharedPreferences instance used for persistent storage
  final SharedPreferences _preferences;

  /// Creates a new [TokenStoreImpl] with the given SharedPreferences instance
  const TokenStoreImpl(this._preferences);

  @override
  Future<bool> clearToken() => _preferences.remove(_tokenKey);

  @override
  Future<String> getUserId() async {
    final token = await getToken();
    return token?.userId ?? '';
  }

  @override
  Future<TokenEntity?> getToken() async {
    final json = _preferences.getString(_tokenKey);
    if (json == null) {
      return null;
    }

    final map = jsonDecode(json) as Map<String, dynamic>;
    return TokenEntity.fromJson(map);
  }

  @override
  Future<bool> setToken(TokenEntity token) =>
      _preferences.setString(_tokenKey, jsonEncode(token.toJson()));

  @override
  Future<bool> setNewUser({
    required bool isNewUser,
  }) =>
      _preferences.setBool(_newUserKey, isNewUser);

  @override
  Future<bool> isNewUser() async {
    final isNewUser = _preferences.getBool(_newUserKey);

    // Default to true to show onboarding for new installations
    return isNewUser ?? true;
  }

  @override
  Future<bool> setFCMToken({
    required String fcmToken,
  }) =>
      _preferences.setString(_fcmTokenKey, fcmToken);

  @override
  Future<String> getFCMToken() async {
    final fcmToken = _preferences.getString(_fcmTokenKey);
    return fcmToken ?? '';
  }
}
