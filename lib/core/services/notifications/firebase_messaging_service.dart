import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:zoom_boom/core/services/notifications/local_notification_service.dart';

class FirebaseMessagingService {
  // private constructor for singleton pattern
  FirebaseMessagingService._internal();

  // singleton instance
  static final FirebaseMessagingService _instance = FirebaseMessagingService._internal();

  // factory constructor to return the singleton instance
  factory FirebaseMessagingService.instance() => _instance;

  // main plugin instance for handling firebase messaging
  LocalNotificationService? _localNotificationService;

  /// Initialize Firebase messaging and set up notification listeners
  Future<void> init({required LocalNotificationService localNotificationService}) async {
    // init local notification service
    _localNotificationService = localNotificationService;

    // handler FCM token
    await _handlePushNotificationToken();

    // request user permission for notifications
    await _requestUserPermissionForNotifications();

    // register handler for background messages (app terminated)
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Listen for messages when the app is in foreground
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // listen for notification tabs when the app is in background but not terminated
    FirebaseMessaging.onMessageOpenedApp.listen(_onMessageOpenedApp);
  }

  /// Retrievs and manages the FCM token for push notifications
  Future<void> _handlePushNotificationToken() async {
    // get FCM token
    final fcmToken = await FirebaseMessaging.instance.getToken();

    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('fcm_token', fcmToken ?? '');
    debugPrint('FCM Token: $fcmToken');

    // listen to FCM token changes
    FirebaseMessaging.instance.onTokenRefresh.listen((fcmToken) {
      debugPrint('FCM Token: $fcmToken');

      // TODO(dev): optionally send token to server for targeting this device
    }).onError((Object error, StackTrace stackTrace) {
      debugPrint('Error: $error');
      debugPrint(stackTrace.toString());
    });
  }

  /// Request user permission for notifications
  Future<void> _requestUserPermissionForNotifications() async {
    // request user permission for notifications
    final result = await FirebaseMessaging.instance.requestPermission();
    debugPrint('User permission for notifications: ${result.authorizationStatus}');
  }

  /// Handle foreground messages
  void _handleForegroundMessage(RemoteMessage message) {
    debugPrint('Handling a foreground message: ${message.data}');
  }

  /// Handles notification tabs when the app is in background but not terminated
  void _onMessageOpenedApp(RemoteMessage message) {
    debugPrint('Handling a background message: ${message.data}');
    final notificationData = message.notification;
    if (notificationData != null) {
      _localNotificationService?.showNotification(
        title: notificationData.title ?? '',
        body: notificationData.body ?? '',
        payload: message.data as String,
      );
    }
  }
}

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('Handling a background message: ${message.data}');
}
