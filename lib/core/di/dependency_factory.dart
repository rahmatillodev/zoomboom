import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zoom_boom/core/config/environment_config.dart';
import 'package:zoom_boom/core/network/network_info.dart';
import 'package:zoom_boom/core/persistent_storage/token_store.dart';
import 'package:zoom_boom/core/services/ai/info_seek_ai.dart' show InfoSeekAI;
import 'package:zoom_boom/core/services/analytics/analytics_reporter.dart' show AnalyticsReporter;
import 'package:zoom_boom/core/services/analytics/appsflyer/appsflyer_reporter.dart';
import 'package:zoom_boom/core/services/analytics/posthog/posthog_reporter.dart';
import 'package:zoom_boom/core/services/iap/iap_handler.dart';
import 'package:zoom_boom/features/app/initializer/data_source/repository/initializer_repository_iml.dart';
import 'package:zoom_boom/features/app/initializer/domain/repository/initializer_repository.dart';
import 'package:zoom_boom/features/auth/data/data_source/auth_data_source_impl.dart';
import 'package:zoom_boom/features/auth/data/repository/auth_repository_impl.dart';
import 'package:zoom_boom/features/auth/domain/repository/auth_repository.dart';
import 'package:zoom_boom/features/profile/data/data_source/profile_data_source_impl.dart';
import 'package:zoom_boom/features/profile/data/repository/profile_repository_impl.dart';
import 'package:zoom_boom/features/profile/domain/repository/profile_repository.dart';
import 'package:zoom_boom/features/projects/data/data_source/content_data_source_impl.dart';
import 'package:zoom_boom/features/projects/data/repository/content_repository_impl.dart';
import 'package:zoom_boom/features/projects/domain/repository/content_repository.dart';
import 'package:zoom_boom/features/upload/data/data_source/upload_data_source_imp.dart';
import 'package:zoom_boom/features/upload/data/repository/upload_repository_imp.dart';
import 'package:zoom_boom/features/upload/domain/repository/upload_repository.dart';

/// Factory that creates an instance of [T].
///
/// This factory is used to create instances of [T] synchronously.
abstract class DependencyFactory<T> {
  /// Creates an instance of [T].
  ///
  /// This method is used to create an instance of [T].
  T create();
}

/// Factory that creates an instance of [T] asynchronously.
///
/// This factory is used to create instances of [T] asynchronously.
abstract class AsyncDependencyFactory<T> {
  /// Creates an instance of [T].
  ///
  /// This method is used to create an instance of [T] asynchronously.
  Future<T> create();
}

/// Factory that creates an instance of [NetworkInfoRepository].
final class NetworkInfoRepositoryFactory extends DependencyFactory<NetworkInfoRepository> {
  @override
  NetworkInfoRepository create() {
    return NetworkInfoRepositoryImpl(Connectivity());
  }
}

/// Factory that creates an instance of [TokenStore].
final class TokenStoreFactory extends AsyncDependencyFactory<TokenStore> {
  @override
  Future<TokenStore> create() async {
    return TokenStoreImpl(await SharedPreferences.getInstance());
  }
}

/// Factory that creates an instance of [InitializerRepository].
final class InitializerRepositoryFactory extends AsyncDependencyFactory<InitializerRepository> {
  /// The environment configuration.
  final EnvConfig envConfig;

  /// Creates an [InitializerRepositoryFactory].
  InitializerRepositoryFactory(this.envConfig);
  @override
  Future<InitializerRepository> create() async {
    /// Initialize token store
    final tokenStore = await TokenStoreFactory().create();

    /// Initialize supabase client
    final supabase = Supabase.instance.client;

    /// Initialize auth repository
    final authRepository = await AuthRepositoryFactory(envConfig).create();

    /// Initialize initializer repository
    return InitializerRepositoryImpl(
      supabase,
      authRepository,
      tokenStore,
    );
  }
}

/// Factory that creates an instance of [AuthRepository].
final class AuthRepositoryFactory extends AsyncDependencyFactory<AuthRepository> {
  /// The environment configuration.
  final EnvConfig envConfig;

  /// Creates an [AuthRepositoryFactory].
  AuthRepositoryFactory(this.envConfig);

  @override
  Future<AuthRepository> create() async {
    /// Initialize supabase client
    final supabase = Supabase.instance.client;

    /// Initialize mixpanel
    final mixpanel = await AnalyticsReporterFactory(envConfig).create();

    /// Initialize auth data source
    final authDataSource = AuthDataSourceImpl(supabase, envConfig, mixpanel);

    /// Initialize token store
    final tokenStore = await TokenStoreFactory().create();

    /// Initialize auth repository
    return AuthRepositoryImpl(authDataSource, tokenStore);
  }
}

/// Factory that creates an instance of [AnalyticsReporter].
final class AnalyticsReporterFactory extends AsyncDependencyFactory<AnalyticsReporter> {
  final EnvConfig envConfig;
  AnalyticsReporterFactory(this.envConfig);
  @override
  Future<AnalyticsReporter> create() async {
    return PostHogReporter(envConfig);
  }
}

/// Factory that creates an instance of [ProfileRepository].
final class ProfileRepositoryFactory extends AsyncDependencyFactory<ProfileRepository> {
  /// The environment configuration.
  final EnvConfig envConfig;

  /// Creates an [ProfileRepositoryFactory].
  ProfileRepositoryFactory(this.envConfig);

  @override
  Future<ProfileRepository> create() async {
    /// Initialize supabase client
    final supabase = Supabase.instance.client;

    /// Initialize token store
    final tokenStore = await TokenStoreFactory().create();

    /// Initialize iap handler
    final iapHandler = IAPHandlerImpl();

    /// Initialize profile data source
    final profileDataSource = ProfileDataSourceImpl(supabase);

    /// Initialize mixpanel
    final mixpanel = await AnalyticsReporterFactory(envConfig).create();

    /// Initialize profile repository
    return ProfileRepositoryImpl(profileDataSource, tokenStore, iapHandler, mixpanel);
  }
}

/// Factory that creates an instance of [ContentRepository].
final class ContentRepositoryFactory extends AsyncDependencyFactory<ContentRepository> {
  @override
  Future<ContentRepository> create() async {
    /// Initialize supabase client
    final supabase = Supabase.instance.client;

    /// Initialize content data source
    final contentDataSource = ContentDataSourceImpl(supabase);

    /// Initialize content repository
    return ContentRepositoryImpl(contentDataSource);
  }
}

/// Factory that creates an instance of [UploadRepository].
final class UploadRepositoryFactory extends AsyncDependencyFactory<UploadRepository> {
  @override
  Future<UploadRepository> create() async {
    /// Initialize supabase client
    final supabase = Supabase.instance.client;

    /// Initialize upload data source
    final uploadDataSource = UploadDataSourceImpl(supabase);

    /// Initialize upload repository
    return UploadRepositoryImpl(uploadDataSource);
  }
}

/// Factory that creates an instance of [InfoSeekAI].
final class AIServiceFactory extends AsyncDependencyFactory<InfoSeekAI> {
  AIServiceFactory(this.infoSeekAI);
  final InfoSeekAI infoSeekAI;
  @override
  Future<InfoSeekAI> create() async {
    /// Initialize info seek ai
    return infoSeekAI;
  }
}

/// Factory that creates an instance of [IAPHandler].
final class IAPHandlerFactory extends AsyncDependencyFactory<IAPHandler> {
  @override
  Future<IAPHandler> create() async {
    return IAPHandlerImpl();
  }
}

/// Factory that creates an instance of [AppsflyerReporter].
final class AppsflyerReporterFactory extends AsyncDependencyFactory<AppsflyerReporter> {
  final EnvConfig envConfig;
  AppsflyerReporterFactory(this.envConfig);
  @override
  Future<AppsflyerReporter> create() async {
    return AppsflyerReporter(envConfig);
  }
}
