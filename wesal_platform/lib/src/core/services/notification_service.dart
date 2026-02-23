import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';

import 'package:preferences/preferences.dart';
import 'package:wesal/core/constants/app_constants.dart';
import 'package:wesal/src/domain/repository/token_repository.dart';

class NotificationService {
  final FirebaseMessaging _firebaseMessaging;
  final WesalPreferences _preferences;
  final TokenRepository _tokenRepository;

  NotificationService(this._firebaseMessaging, this._preferences, this._tokenRepository);

  String? _fcmToken;

  String? get fcmToken => _fcmToken;

  /// Initialize Firebase Cloud Messaging
  Future<void> initialize() async {
    // Request permission for notifications
    await _requestPermission();

    // Get FCM token
    await _getFCMToken();

    // Configure message handlers
    _configureMessageHandlers();

    // Listen for token refresh
    _firebaseMessaging.onTokenRefresh.listen((token) {
      _fcmToken = token;
      _saveFCMToken(token);
    });
  }

  /// Request notification permissions
  Future<void> _requestPermission() async {
    final settings = await _firebaseMessaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (kDebugMode) {
      print('Notification permission status: ${settings.authorizationStatus}');
    }
  }

  /// Get FCM token
  Future<void> _getFCMToken() async {
    try {
      _fcmToken = await _firebaseMessaging.getToken();
      if (_fcmToken != null) {
        await _saveFCMToken(_fcmToken!);
        if (kDebugMode) {
          print('FCM Token: $_fcmToken');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error getting FCM token: $e');
      }
    }
  }

  /// Save FCM token to preferences
  Future<void> _saveFCMToken(String token) async {
    final saveToken = await _tokenRepository.saveToken(token).run();
    saveToken.fold(
      (l) {
        if (kDebugMode) {
          print('Error saving FCM token: $l');
        }
      },
      (r) {
        if (kDebugMode) {
          print('FCM token saved');
        }
      },
    );

    await _preferences.setValue(AppConstants.fcmToken, token);
  }

  /// Configure message handlers
  void _configureMessageHandlers() {
    // Handle background messages
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // Handle foreground messages
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // Handle notification tap when app is in background
    FirebaseMessaging.onMessageOpenedApp.listen(_handleNotificationTap);

    // Handle notification tap when app is terminated
    _handleInitialMessage();
  }

  /// Handle foreground messages
  void _handleForegroundMessage(RemoteMessage message) {
    if (kDebugMode) {
      print('Received foreground message: ${message.messageId}');
      print('Title: ${message.notification?.title}');
      print('Body: ${message.notification?.body}');
      print('Data: ${message.data}');
    }

    // Show local notification for foreground messages
    _showLocalNotification(message);
  }

  /// Handle notification tap
  void _handleNotificationTap(RemoteMessage message) {
    if (kDebugMode) {
      print('Notification tapped: ${message.data}');
    }

    // Handle navigation based on notification type
    _handleNotificationNavigation(message.data);
  }

  /// Handle initial message (when app is terminated)
  Future<void> _handleInitialMessage() async {
    final RemoteMessage? initialMessage = await _firebaseMessaging.getInitialMessage();
    if (initialMessage != null) {
      _handleNotificationNavigation(initialMessage.data);
    }
  }

  /// Show local notification
  void _showLocalNotification(RemoteMessage message) {
    // You can implement local notifications here using flutter_local_notifications
    // For now, we'll just log the notification
    if (kDebugMode) {
      print('Showing local notification: ${message.notification?.title}');
    }
  }

  /// Handle notification navigation
  void _handleNotificationNavigation(Map<String, dynamic> data) {
    final String? type = data['type'];
    final String? targetId = data['target_id'];

    if (kDebugMode) {
      print('Navigating based on notification type: $type, targetId: $targetId');
    }

    // Handle different notification types
    switch (type) {
      case 'like_sent':
        // Navigate to likes screen
        break;
      case 'like_accepted':
        // Navigate to matches or chat screen
        break;
      case 'chat_message':
        // Navigate to specific chat
        break;
      default:
        // Navigate to home screen
        break;
    }
  }

  /// Send notification to a specific user
  Future<void> sendNotification({
    required String targetUserId,
    required String title,
    required String body,
    required String type,
    String? targetId,
    Map<String, dynamic>? additionalData,
  }) async {

    try {

      final token = await _tokenRepository.getToken(targetUserId).run();
      token.fold(
        (l) {
          if (kDebugMode) {
            print('Error getting FCM token: $l');
          }
        },
        (r) {
            final notificationData = {
        'to': targetUserId,
        'notification': {
          'title': title,
          'body': body,
        },
        'data': {
          'type': type,
          'target_id': targetId ?? '',
          ...?additionalData,
        },
      };
        },
      );
      // This would typically be done from your backend
      // For now, we'll just log the notification
      if (kDebugMode) {
        print('Sending notification to user: $targetUserId');
        print('Title: $title');
        print('Body: $body');
        print('Type: $type');
        print('Target ID: $targetId');
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error sending notification: $e');
      }
    }
  }

  /// Send like notification
  Future<void> sendLikeNotification({
    required String targetUserId,
    required String senderName,
  }) async {
    await sendNotification(
      targetUserId: targetUserId,
      title: 'New Like! 💖',
      body: '$senderName liked your profile',
      type: 'like_sent',
    );
  }

  /// Send like accepted notification
  Future<void> sendLikeAcceptedNotification({
    required String targetUserId,
    required String senderName,
  }) async {
    await sendNotification(
      targetUserId: targetUserId,
      title: 'It\'s a Match! 🎉',
      body: 'You and $senderName liked each other!',
      type: 'like_accepted',
    );
  }

  /// Send chat message notification
  Future<void> sendChatNotification({
    required String targetUserId,
    required String senderName,
    required String message,
  }) async {
    await sendNotification(
      targetUserId: targetUserId,
      title: senderName,
      body: message,
      type: 'chat_message',
      targetId: targetUserId,
    );
  }
}

/// Background message handler
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  if (kDebugMode) {
    print('Handling background message: ${message.messageId}');
    print('Title: ${message.notification?.title}');
    print('Body: ${message.notification?.body}');
    print('Data: ${message.data}');
  }
}
