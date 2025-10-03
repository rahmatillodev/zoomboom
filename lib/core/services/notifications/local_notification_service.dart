import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class LocalNotificationService {
  // private constructor for singleton pattern
  LocalNotificationService._internal();

  // singleton instance
  static final LocalNotificationService _instance = LocalNotificationService._internal();

  // factory constructor to return the singleton instance
  factory LocalNotificationService.instance() => _instance;

  // main plugin instance for handling local notifications
  late FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin;

  // ios initialization settings with required permissions
  final _iosInitializationSettings = const DarwinInitializationSettings();

  final bool _isFlutterLocalotificationsInitialized = false;

  // genertate unique notification id
  final int _notificationIdCounter = 0;

  // initialize the plugin
  Future<void> init() async {
    // check if the plugin is already initialized
    if (_isFlutterLocalotificationsInitialized) {
      return;
    }

    // create the plugin instance
    _flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

    // initialize the plugin with the ios initialization settings
    final initializationSettings = InitializationSettings(
      iOS: _iosInitializationSettings,
    );

    // initialize the plugin
    await _flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) async {
        // handle the notification response
        debugPrint('Notification response: ${response.payload}.');
      },
    );
  }

  Future<void> showNotification({
    required String title,
    required String body,
    required String payload,
  }) async {
    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const notificationDetails = NotificationDetails(iOS: iosDetails);

    // display the notification
    await _flutterLocalNotificationsPlugin.show(
      _notificationIdCounter + 1,
      title,
      body,
      notificationDetails,
      payload: payload,
    );
  }
}
