import 'package:app_tracking_transparency/app_tracking_transparency.dart';
import 'package:appsflyer_sdk/appsflyer_sdk.dart';
import 'package:flutter/foundation.dart';
import 'package:zoom_boom/core/config/environment_config.dart';
import 'package:zoom_boom/core/services/analytics/analytics_reporter.dart';

final class AppsflyerReporter implements AnalyticsReporter {
  final EnvConfig envConfig;
  late final AppsflyerSdk appsflyerSdk;

  AppsflyerReporter(this.envConfig);

  Future<String?> initializeAppsflyerSdk() async {
    final trackingStatus = await AppTrackingTransparency.trackingAuthorizationStatus;

    String? idfa;

    if (trackingStatus == TrackingStatus.notDetermined) {
      final updatedStatus = await AppTrackingTransparency.requestTrackingAuthorization();
      if (updatedStatus == TrackingStatus.authorized) {
        idfa = await AppTrackingTransparency.getAdvertisingIdentifier();
      }
    }

    final appsFlyerOptions = AppsFlyerOptions(
      afDevKey: envConfig.appsflyerDevKey,
      appId: envConfig.appsflyerAppId,
      showDebug: kDebugMode,
      timeToWaitForATTUserAuthorization: 10,
      disableAdvertisingIdentifier: false,
      disableCollectASA: false,
      manualStart: true,
    );
    debugPrint('AppsFlyer Options: ${envConfig.appsflyerAppId}');

    appsflyerSdk = AppsflyerSdk(appsFlyerOptions);

    await appsflyerSdk.initSdk(
      registerConversionDataCallback: true,
      registerOnAppOpenAttributionCallback: true,
      registerOnDeepLinkingCallback: true,
    );

    appsflyerSdk.startSDK(
      onSuccess: () {
        debugPrint('AppsFlyer SDK initialized successfully.');
      },
      onError: (errorCode, errorMessage) {
        debugPrint('Error initializing AppsFlyer SDK: Code $errorCode - $errorMessage');
      },
    );

    if (idfa != null && idfa.isNotEmpty) {
      return idfa;
    } else {
      return null;
    }
  }

  Future<String?> getIDFA() async {
    try {
      final trackingStatus = await AppTrackingTransparency.trackingAuthorizationStatus;
      if (trackingStatus == TrackingStatus.authorized) {
        return await AppTrackingTransparency.getAdvertisingIdentifier();
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  @override
  Future<void> clearUser() async {}

  @override
  Future<void> introduceUser({required AnalyticsUser user}) async {}

  @override
  Future<void> logEvent({required AnalyticsEvent event}) async {
    final properties = <String, Object>{};
    for (final param in event.parameters) {
      properties[param.name] = param.value;
    }
    await appsflyerSdk.logEvent(event.name, properties);
  }

  @override
  Future<String?> getUserId() async {
    return await appsflyerSdk.getAppsFlyerUID();
  }
}
