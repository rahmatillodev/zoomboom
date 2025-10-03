import 'package:zoom_boom/core/config/environment_config.dart';
import 'package:zoom_boom/core/network/network_info.dart';
import 'package:zoom_boom/core/persistent_storage/token_store.dart';
import 'package:zoom_boom/core/services/ai/info_seek_ai.dart';
import 'package:zoom_boom/core/services/analytics/analytics_reporter.dart';
import 'package:zoom_boom/core/services/analytics/appsflyer/appsflyer_reporter.dart';
import 'package:zoom_boom/core/services/iap/iap_handler.dart';
import 'package:zoom_boom/features/app/initializer/domain/repository/initializer_repository.dart';
import 'package:zoom_boom/features/auth/domain/repository/auth_repository.dart';
import 'package:zoom_boom/features/profile/domain/repository/profile_repository.dart';
import 'package:zoom_boom/features/projects/domain/repository/content_repository.dart';
import 'package:zoom_boom/features/upload/domain/repository/upload_repository.dart';

/// Container for managing application-wide dependencies
final class DependenciesContainer {
  /// Configuration for the environment
  final EnvConfig envConfig;

  /// Repository for initializing the app
  final InitializerRepository initializerRepository;

  /// Network info facade
  final NetworkInfoRepository networkInfoRepository;

  /// Auth repository
  final AuthRepository authRepository;

  /// Analytics reporter
  final AnalyticsReporter analyticsReporter;

  /// Profile repository
  final ProfileRepository profileRepository;

  /// Content repository
  final ContentRepository contentRepository;

  /// Upload repository
  final UploadRepository uploadRepository;

  /// AI service
  final InfoSeekAI aiService;

  /// IAP handler
  final IAPHandler iapHandler;

  final AppsflyerReporter appsflyerReporter;

  /// Token store
  final TokenStore tokenStore;

  /// Creates a new [DependenciesContainer] with the required dependencies
  DependenciesContainer({
    required this.envConfig,
    required this.networkInfoRepository,
    required this.initializerRepository,
    required this.authRepository,
    required this.analyticsReporter,
    required this.profileRepository,
    required this.contentRepository,
    required this.uploadRepository,
    required this.aiService,
    required this.iapHandler,
    required this.appsflyerReporter,
    required this.tokenStore,
  });
}
