import 'package:zoom_boom/core/config/environment_config.dart';
import 'package:zoom_boom/core/di/dependencies_container.dart';
import 'package:zoom_boom/core/di/dependency_factory.dart';
import 'package:zoom_boom/core/services/ai/info_seek_ai.dart';

/// Composer for creating and managing dependencies
final class DependencyComposer {
  /// Creates a new [DependencyComposer] with the required factories
  /// [envConfig] is the environment configuration

  /// [envConfig] is the environment configuration

  const DependencyComposer({
    required this.envConfig,
  });

  /// Environment configuration
  final EnvConfig envConfig;

  /// Creates a [DependenciesContainer] with all required dependencies
  Future<DependenciesContainer> compose() async {
    /// Initialize repositories
    final initializerRepository = await InitializerRepositoryFactory(envConfig).create();

    /// Initialize network info facade
    final networkInfoRepository = NetworkInfoRepositoryFactory().create();

    /// Initialize auth data source
    final authRepository = await AuthRepositoryFactory(envConfig).create();

    /// Initialize analytics reporter
    final analyticsReporter = await AnalyticsReporterFactory(envConfig).create();

    /// Initialize profile repository
    final profileRepository = await ProfileRepositoryFactory(envConfig).create();

    /// Initialize content repository
    final contentRepository = await ContentRepositoryFactory().create();

    /// Initialize upload repository
    final uploadRepository = await UploadRepositoryFactory().create();

    /// Initialize ai service
    final aiService = await AIServiceFactory(InfoSeekAIVideoImpl()).create();

    /// Initialize iap handler
    final iapHandler = await IAPHandlerFactory().create();

    /// Initialize appsflyer reporter
    final appsflyerReporter = await AppsflyerReporterFactory(envConfig).create();

    /// Initialize token store
    final tokenStore = await TokenStoreFactory().create();

    return DependenciesContainer(
      envConfig: envConfig,
      networkInfoRepository: networkInfoRepository,
      initializerRepository: initializerRepository,
      authRepository: authRepository,
      analyticsReporter: analyticsReporter,
      profileRepository: profileRepository,
      contentRepository: contentRepository,
      uploadRepository: uploadRepository,
      aiService: aiService,
      iapHandler: iapHandler,
      appsflyerReporter: appsflyerReporter,
      tokenStore: tokenStore,
    );
  }
}
