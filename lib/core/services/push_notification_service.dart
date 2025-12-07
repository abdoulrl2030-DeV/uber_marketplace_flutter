import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:logger/logger.dart';

class PushNotificationService {
  static final _logger = Logger();
  static final _firebaseMessaging = FirebaseMessaging.instance;

  /// Initialize push notifications
  static Future<void> initialize() async {
    try {
      // Request permission for iOS
      await _firebaseMessaging.requestPermission();

      // Get FCM token
      final token = await _firebaseMessaging.getToken();
      _logger.i('FCM Token: $token');

      // Handle foreground messages
      FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

      // Handle background messages
      FirebaseMessaging.onBackgroundMessage(_handleBackgroundMessage);

      // Handle notification when app is opened
      FirebaseMessaging.instance.getInitialMessage().then(_handleInitialMessage);

      // Handle notification tap
      FirebaseMessaging.onMessageOpenedApp.listen(_handleMessageOpenedApp);
    } catch (e) {
      _logger.e('Error initializing push notifications: $e');
    }
  }

  /// Subscribe to topic
  static Future<void> subscribeToTopic(String topic) async {
    try {
      await _firebaseMessaging.subscribeToTopic(topic);
      _logger.i('Subscribed to topic: $topic');
    } catch (e) {
      _logger.e('Error subscribing to topic: $e');
    }
  }

  /// Unsubscribe from topic
  static Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _firebaseMessaging.unsubscribeFromTopic(topic);
      _logger.i('Unsubscribed from topic: $topic');
    } catch (e) {
      _logger.e('Error unsubscribing from topic: $e');
    }
  }

  /// Handle foreground messages
  static Future<void> _handleForegroundMessage(RemoteMessage message) async {
    _logger.i('Foreground message: ${message.notification?.title}');
    // Handle foreground notification
  }

  /// Handle background messages
  static Future<void> _handleBackgroundMessage(RemoteMessage message) async {
    _logger.i('Background message: ${message.notification?.title}');
    // Handle background notification
  }

  /// Handle initial message
  static Future<void> _handleInitialMessage(RemoteMessage? message) async {
    if (message != null) {
      _logger.i('Initial message: ${message.notification?.title}');
    }
  }

  /// Handle message opened app
  static void _handleMessageOpenedApp(RemoteMessage message) {
    _logger.i('App opened from notification: ${message.notification?.title}');
  }
}
