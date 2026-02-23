# Push Notifications Setup Guide

This guide explains how to set up and use the push notification system in the Wesal app.

## Features Implemented

✅ **Like Notifications**: Send notification when someone likes your profile  
✅ **Match Notifications**: Send notification when both users like each other  
✅ **Chat Notifications**: Send notification when someone sends you a message  
✅ **FCM Integration**: Firebase Cloud Messaging setup  
✅ **Notification Permissions**: Request and handle notification permissions  
✅ **Background/Foreground Handling**: Handle notifications in all app states  

## Setup Instructions

### 1. Firebase Configuration

1. **Enable Firebase Cloud Messaging** in your Firebase Console:
   - Go to Firebase Console → Project Settings → Cloud Messaging
   - Enable Cloud Messaging API

2. **Add FCM to your project**:
   - The `firebase_messaging: ^15.1.3` dependency is already added
   - FCM is initialized in `main.dart`

### 2. Platform-Specific Setup

#### iOS Setup
1. **Enable Push Notifications** in Xcode:
   - Open `ios/Runner.xcworkspace`
   - Select Runner target → Signing & Capabilities
   - Add "Push Notifications" capability

2. **Add APNs Key** to Firebase:
   - Go to Firebase Console → Project Settings → Cloud Messaging
   - Upload your APNs authentication key

#### Android Setup
1. **Add FCM to Android**:
   - The `google-services.json` file should already be configured
   - FCM is automatically enabled with Firebase

### 3. Backend Setup (Optional)

For production use, you'll need a backend service to send notifications. See `notification_backend_service.dart` for an example implementation.

## How It Works

### 1. Notification Service (`NotificationService`)

The `NotificationService` handles:
- FCM token generation and storage
- Notification permission requests
- Message handling (foreground, background, terminated)
- Navigation based on notification type

### 2. Integration Points

#### Like Notifications
- **Trigger**: When `LikeRepository.submitLike()` is called
- **Notification**: "New Like! 💖 [Sender Name] liked your profile"
- **Type**: `like_sent`

#### Match Notifications  
- **Trigger**: When both users like each other (detected in `getIncomingLikes()`)
- **Notification**: "It's a Match! 🎉 You and [Sender Name] liked each other!"
- **Type**: `like_accepted`

#### Chat Notifications
- **Trigger**: When `ChatRepository.sendMessage()` is called
- **Notification**: "[Sender Name]: [Message Content]"
- **Type**: `chat_message`

### 3. Notification Flow

```
User Action → Repository → NotificationService → FCM → Target User's Device
```

## Usage Examples

### Sending a Like (with notification)
```dart
// This automatically sends a notification to the liked user
final likeRepository = diContainer<LikeRepository>();
await likeRepository.submitLike(targetUserId).run();
```

### Sending a Chat Message (with notification)
```dart
// This automatically sends a notification to the receiver
final chatRepository = diContainer<ChatRepository>();
await chatRepository.sendMessage(receiverId, message).run();
```

### Manual Notification Sending
```dart
final notificationService = diContainer<NotificationService>();
await notificationService.sendLikeNotification(
  targetUserId: 'user123',
  senderName: 'John Doe',
);
```

## Testing Notifications

### 1. Test on Device
- Notifications only work on physical devices, not simulators
- Make sure the app has notification permissions

### 2. Test Different States
- **Foreground**: App is open and visible
- **Background**: App is minimized but running
- **Terminated**: App is completely closed

### 3. Test Notification Types
- Send a like to another user
- Like back someone who liked you (should trigger match notification)
- Send a chat message

## Troubleshooting

### Common Issues

1. **Notifications not received**:
   - Check if FCM token is generated: `print(notificationService.fcmToken)`
   - Verify notification permissions are granted
   - Check Firebase Console for delivery status

2. **Build errors**:
   - Run `flutter clean && flutter pub get`
   - Run `flutter packages pub run build_runner build --delete-conflicting-outputs`

3. **iOS notifications not working**:
   - Verify APNs key is uploaded to Firebase
   - Check iOS capabilities in Xcode
   - Test on physical device

### Debug Information

The notification service logs debug information:
```dart
// Check FCM token
print('FCM Token: ${notificationService.fcmToken}');

// Check notification permissions
final settings = await FirebaseMessaging.instance.getNotificationSettings();
print('Permission status: ${settings.authorizationStatus}');
```

## Production Considerations

### 1. Backend Implementation
- Implement a proper backend service for sending notifications
- Store FCM tokens in your database
- Handle token refresh and cleanup

### 2. Security
- Never expose FCM server key in client code
- Use proper authentication for notification endpoints
- Validate user permissions before sending notifications

### 3. Performance
- Batch notifications when possible
- Implement notification queuing for high-volume scenarios
- Monitor FCM quotas and limits

### 4. User Experience
- Allow users to disable specific notification types
- Implement notification preferences
- Handle notification tap navigation properly

## Files Modified/Created

### New Files
- `lib/src/core/services/notification_service.dart` - Main notification service
- `lib/src/core/services/notification_backend_service.dart` - Backend service example
- `PUSH_NOTIFICATIONS_SETUP.md` - This setup guide

### Modified Files
- `pubspec.yaml` - Added firebase_messaging and http dependencies
- `lib/main.dart` - Initialize notification service
- `lib/core/constants/app_constants.dart` - Added FCM token constant
- `lib/src/di/app_module.dart` - Register notification service in DI
- `lib/src/domain/repository/like_repository.dart` - Added notification triggers
- `lib/src/domain/repository/chat_repository.dart` - Added notification triggers

## Next Steps

1. **Test the implementation** on physical devices
2. **Set up a backend service** for production use
3. **Configure Firebase** with your APNs key (iOS)
4. **Add notification preferences** for users
5. **Implement notification analytics** to track engagement

## Support

For issues or questions:
1. Check the troubleshooting section above
2. Review Firebase Cloud Messaging documentation
3. Check Flutter FCM plugin documentation






