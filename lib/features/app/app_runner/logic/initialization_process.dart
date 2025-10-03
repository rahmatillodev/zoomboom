import 'package:firebase_core/firebase_core.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:zoom_boom/core/config/environment_config.dart';
import 'package:zoom_boom/core/services/notifications/firebase_messaging_service.dart';
import 'package:zoom_boom/core/services/notifications/local_notification_service.dart';
import 'package:zoom_boom/firebase_options.dart';

/// A class responsible for the initialization process of the application.
///
/// This class handles the initialization of core services and configurations
/// required for the application to run.
abstract final class InitializationProcess {
  /// Private constructor to prevent instantiation
  const InitializationProcess._();

  /// Runs the initialization process.
  ///
  /// This method initializes the persistent store, Supabase, and localization.
  static Future<void> run(EnvConfig envConfig) async {
    /// Initialize Supabase
    await Supabase.initialize(
      url: envConfig.baseUrl,
      anonKey: envConfig.anonKey,
    );

    final isConfigured = await Purchases.isConfigured;
    if (!isConfigured) {
      await Purchases.configure(
        PurchasesConfiguration('appl_uXNguocsNzqDznxqzbqnuMOBBQo'),
      );
    }

    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    final localNotificationService = LocalNotificationService.instance();
    await localNotificationService.init();

    final firebaseMessagingService = FirebaseMessagingService.instance();
    await firebaseMessagingService.init(localNotificationService: localNotificationService);

    // if (envConfig.flavor == AppFlavors.prod) {
    //   // SDK Options
    //   final options = AppsFlyerOptions(
    //     afDevKey: envConfig.appsflyerDevKey,
    //     appId: envConfig.appsflyerAppId,
    //     showDebug: kDebugMode,
    //     timeToWaitForATTUserAuthorization: 90,
    //     manualStart: true,
    //   );
    //   final appsflyerSdk = AppsflyerSdk(options);

    //   // Initialization of the AppsFlyer SDK
    //   await appsflyerSdk.initSdk(
    //     registerConversionDataCallback: true,
    //     registerOnAppOpenAttributionCallback: true,
    //     registerOnDeepLinkingCallback: true,
    //   );

    //   // Starting the SDK with optional success and error callbacks
    //   appsflyerSdk.startSDK();
    // }
  }
}
