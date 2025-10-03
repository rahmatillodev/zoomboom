/// Configuration for different environments in the application
///
/// Available application flavors.
enum AppFlavors {
  /// Development environment
  dev,

  /// Production environment
  prod,
}

/// Configuration for different environments in the application
class EnvConfig {
  /// Application name
  final String appName;

  /// Current application flavor
  final AppFlavors flavor;

  /// The base URL for API requests for supabase
  final String baseUrl;

  /// The anon key for the API
  /// The key for supabase
  final String anonKey;

  /// The Google client ID
  final String googleClientId;

  /// The Apple client ID
  final String webClientId;

  /// The token for appsflyer
  final String appsflyerDevKey;

  /// The app ID for appsflyer
  final String appsflyerAppId;

  /// Creates a new [EnvConfig] with the required configuration
  const EnvConfig({
    required this.appName,
    required this.flavor,
    required this.baseUrl,
    required this.anonKey,
    required this.googleClientId,
    required this.webClientId,
    required this.appsflyerDevKey,
    required this.appsflyerAppId,
  });

  @override
  String toString() => 'EnvConfig('
      'appName: $appName, '
      'flavor: $flavor, '
      'baseUrl: $baseUrl, '
      'anonKey: $anonKey, '
      'googleClientId: $googleClientId, '
      'webClientId: $webClientId, '
      'appsflyerDevKey: $appsflyerDevKey, '
      'appsflyerAppId: $appsflyerAppId)';
}
