import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:preferences/preferences.dart';
import 'package:wesal/core/constants/app_constants.dart';
import 'package:wesal/src/core/services/notification_service.dart';
import 'package:wesal/src/data/message_model.dart';
import 'package:wesal/src/data/user_info_model.dart';

class ChatRepository {
  final FirebaseFirestore _firestore;
  final WesalPreferences _preferences;
  final NotificationService _notificationService;

  ChatRepository({
    required FirebaseFirestore firestore,
    required WesalPreferences preferences,
    required NotificationService notificationService,
  }) : _firestore = firestore,
       _preferences = preferences,
       _notificationService = notificationService;

  /// Send a message to a user
  TaskEither<Exception, void> sendMessage(String receiverId, String message) {
    return TaskEither.tryCatch(() async {
      final senderId = _preferences.getValue(AppConstants.uid, "");
      final messageId = _firestore.collection(AppConstants.messages).doc().id;
      final timestamp = DateTime.now();

      final messageModel = MessageModel(
        id: messageId,
        senderId: senderId,
        receiverId: receiverId,
        message: message,
        timestamp: timestamp,
        isRead: false,
      );

      // Add message to both sender's and receiver's chat collections
      final batch = _firestore.batch();
      
      // Add to sender's sent messages
      final senderRef = _firestore
          .collection(AppConstants.users)
          .doc(senderId)
          .collection(
            AppConstants.chats
          )
          .doc(receiverId)
          .collection(
            AppConstants.messages
          )
          .doc(messageId);
      
      // Add to receiver's received messages
      final receiverRef = _firestore
          .collection(
            AppConstants.users
          )
          .doc(receiverId)
          .collection(
            AppConstants.chats
          )
          .doc(senderId)
          .collection(
            AppConstants.messages
          )
          .doc(messageId);

      batch.set(senderRef, MessageModelX.toFirestore(messageModel));
      batch.set(receiverRef, MessageModelX.toFirestore(messageModel));

      // Update chat metadata for both users
      final senderChatRef = _firestore
          .collection(
            AppConstants.users
          )
          .doc(senderId)
          .collection(
            AppConstants.chats
          )
          .doc(receiverId);
      
      final receiverChatRef = _firestore
          .collection(
            AppConstants.users
          )
          .doc(receiverId)
          .collection(
            AppConstants.chats
          )
          .doc(senderId);

      batch.set(senderChatRef, {
        'lastMessage': message,
        'lastMessageTime': Timestamp.fromDate(timestamp),
        'unreadCount': 0, // Sender has no unread messages
      }, SetOptions(merge: true));

      batch.set(receiverChatRef, {
        'lastMessage': message,
        'lastMessageTime': Timestamp.fromDate(timestamp),
        'unreadCount': FieldValue.increment(1), // Increment receiver's unread count
      }, SetOptions(merge: true));

      await batch.commit();
      
      // Get sender's name for notification
      final senderDoc = await _firestore
          .collection(AppConstants.users)
          .doc(senderId)
          .get();
      final senderName = senderDoc.data()?['name'] ?? 'Someone';
      
      // Send chat notification
      await _notificationService.sendChatNotification(
        targetUserId: receiverId,
        senderName: senderName,
        message: message,
      );
      
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Send an image message to a user
  TaskEither<Exception, void> sendImageMessage(String receiverId, String imageUrl, {String? caption}) {
    return TaskEither.tryCatch(() async {
      final senderId = _preferences.getValue(AppConstants.uid, "");
      final messageId = _firestore.collection(AppConstants.messages).doc().id;
      final timestamp = DateTime.now();

      final messageModel = MessageModel(
        id: messageId,
        senderId: senderId,
        receiverId: receiverId,
        message: caption ?? '',
        timestamp: timestamp,
        isRead: false,
        messageType: const MessageType.image(),
        imageUrl: imageUrl,
      );

      // Add message to both sender's and receiver's chat collections
      final batch = _firestore.batch();
      
      // Add to sender's sent messages
      final senderRef = _firestore
          .collection(AppConstants.users)
          .doc(senderId)
          .collection(AppConstants.chats)
          .doc(receiverId)
          .collection(AppConstants.messages)
          .doc(messageId);
      
      // Add to receiver's received messages
      final receiverRef = _firestore
          .collection(AppConstants.users)
          .doc(receiverId)
          .collection(AppConstants.chats)
          .doc(senderId)
          .collection(AppConstants.messages)
          .doc(messageId);

      batch.set(senderRef, MessageModelX.toFirestore(messageModel));
      batch.set(receiverRef, MessageModelX.toFirestore(messageModel));

      // Update chat metadata for both users
      final senderChatRef = _firestore
          .collection(AppConstants.users)
          .doc(senderId)
          .collection(AppConstants.chats)
          .doc(receiverId);
      
      final receiverChatRef = _firestore
          .collection(AppConstants.users)
          .doc(receiverId)
          .collection(AppConstants.chats)
          .doc(senderId);

      final lastMessageText = caption != null ? '📷 $caption' : '📷 Image';
      
      batch.set(senderChatRef, {
        'lastMessage': lastMessageText,
        'lastMessageTime': Timestamp.fromDate(timestamp),
        'unreadCount': 0, // Sender has no unread messages
      }, SetOptions(merge: true));

      batch.set(receiverChatRef, {
        'lastMessage': lastMessageText,
        'lastMessageTime': Timestamp.fromDate(timestamp),
        'unreadCount': FieldValue.increment(1), // Increment receiver's unread count
      }, SetOptions(merge: true));

      await batch.commit();
      
      // Get sender's name for notification
      final senderDoc = await _firestore
          .collection(AppConstants.users)
          .doc(senderId)
          .get();
      final senderName = senderDoc.data()?['name'] ?? 'Someone';
      
      // Send chat notification
      await _notificationService.sendChatNotification(
        targetUserId: receiverId,
        senderName: senderName,
        message: lastMessageText,
      );
      
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Send an audio message to a user
  TaskEither<Exception, void> sendAudioMessage(String receiverId, String audioUrl) {
    return TaskEither.tryCatch(() async {
      final senderId = _preferences.getValue(AppConstants.uid, "");
      final messageId = _firestore.collection(AppConstants.messages).doc().id;
      final timestamp = DateTime.now();

      final messageModel = MessageModel(
        id: messageId,
        senderId: senderId,
        receiverId: receiverId,
        message: '',
        timestamp: timestamp,
        isRead: false,
        messageType: const MessageType.audio(),
        audioUrl: audioUrl,
      );

      // Add message to both sender's and receiver's chat collections
      final batch = _firestore.batch();
      
      // Add to sender's sent messages
      final senderRef = _firestore
          .collection(AppConstants.users)
          .doc(senderId)
          .collection(AppConstants.chats)
          .doc(receiverId)
          .collection(AppConstants.messages)
          .doc(messageId);
      
      // Add to receiver's received messages
      final receiverRef = _firestore
          .collection(AppConstants.users)
          .doc(receiverId)
          .collection(AppConstants.chats)
          .doc(senderId)
          .collection(AppConstants.messages)
          .doc(messageId);

      batch.set(senderRef, MessageModelX.toFirestore(messageModel));
      batch.set(receiverRef, MessageModelX.toFirestore(messageModel));

      // Update chat metadata for both users
      final senderChatRef = _firestore
          .collection(AppConstants.users)
          .doc(senderId)
          .collection(AppConstants.chats)
          .doc(receiverId);
      
      final receiverChatRef = _firestore
          .collection(AppConstants.users)
          .doc(receiverId)
          .collection(AppConstants.chats)
          .doc(senderId);

      final lastMessageText = '🎵 Audio message';
      
      batch.set(senderChatRef, {
        'lastMessage': lastMessageText,
        'lastMessageTime': Timestamp.fromDate(timestamp),
        'unreadCount': 0, // Sender has no unread messages
      }, SetOptions(merge: true));

      batch.set(receiverChatRef, {
        'lastMessage': lastMessageText,
        'lastMessageTime': Timestamp.fromDate(timestamp),
        'unreadCount': FieldValue.increment(1), // Increment receiver's unread count
      }, SetOptions(merge: true));

      await batch.commit();
      
      // Get sender's name for notification
      final senderDoc = await _firestore
          .collection(AppConstants.users)
          .doc(senderId)
          .get();
      final senderName = senderDoc.data()?['name'] ?? 'Someone';
      
      // Send chat notification
      await _notificationService.sendChatNotification(
        targetUserId: receiverId,
        senderName: senderName,
        message: lastMessageText,
      );
      
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Get messages between current user and another user
  TaskEither<Exception, Stream<List<MessageModel>>> getMessages(String userId) {
    return TaskEither.tryCatch(() async {
      final currentUserId = _preferences.getValue(AppConstants.uid, "");
      
      final messagesRef = _firestore
          .collection(AppConstants.users)
          .doc(currentUserId)
          .collection(
            AppConstants.chats
          )
          .doc(userId)
          .collection(AppConstants.messages)
          .orderBy('timestamp', descending: false);

      return messagesRef.snapshots().map((snapshot) {
        return snapshot.docs
            .map((doc) => MessageModelX.fromFirestore(doc.data()))
            .toList();
      });
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Mark messages as read
  TaskEither<Exception, void> markMessagesAsRead(String userId) {
    return TaskEither.tryCatch(() async {
      final currentUserId = _preferences.getValue(AppConstants.uid, "");
      
      final messagesRef = _firestore
          .collection(AppConstants.users)
          .doc(currentUserId)
          .collection(AppConstants.chats)
          .doc(userId)
          .collection(AppConstants.messages)
          .where('isRead', isEqualTo: false)
          .where('senderId', isEqualTo: userId);

      final batch = _firestore.batch();
      final snapshot = await messagesRef.get();
      
      for (final doc in snapshot.docs) {
        batch.update(doc.reference, {'isRead': true});
      }

      // Reset unread count
      final chatRef = _firestore
          .collection(
            AppConstants.users
          )
          .doc(currentUserId)
          .collection(
            AppConstants.chats
          )
          .doc(userId);
      
      batch.update(chatRef, {'unreadCount': 0});
      
      await batch.commit();
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Get unread message count for a user
  TaskEither<Exception, Stream<int>> getUnreadCount(String userId) {
    return TaskEither.tryCatch(() async {
      final currentUserId = _preferences.getValue(AppConstants.uid, "");
      
      final chatRef = _firestore
          .collection(
            AppConstants.users
          )
          .doc(currentUserId)
          .collection(
            AppConstants.chats
          )
          .doc(userId);

      return chatRef.snapshots().map((snapshot) {
        final data = snapshot.data();
        return data?['unreadCount'] ?? 0;
      });
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Get all chat conversations with real-time online status
TaskEither<Exception, Stream<Map<String, UserInfoModel>>> getAllChats() {
  return TaskEither.tryCatch(() async {
    final myUserId = _preferences.getValue(AppConstants.uid, "");
    
    // Create a stream that combines chat list changes with user presence updates
    final chatStream = _firestore
        .collection(AppConstants.users)
        .doc(myUserId)
        .collection(AppConstants.chats)
        .orderBy('lastMessageTime', descending: true)
        .snapshots()
        .asyncExpand((chatQuery) {
          final chatDocs = chatQuery.docs;
          if (chatDocs.isEmpty) {
            return Stream.value(<String, UserInfoModel>{});
          }

          // Create a stream that emits whenever any user's status changes
          // Using a more frequent update for better real-time experience
          return Stream.periodic(const Duration(milliseconds: 500)).asyncMap((_) async {
            // Get fresh chat documents on each poll to ensure we have the latest list
            final freshChatQuery = await _firestore
                .collection(AppConstants.users)
                .doc(myUserId)
                .collection(AppConstants.chats)
                .orderBy('lastMessageTime', descending: true)
                .get(const GetOptions(source: Source.server));
            
            final freshChatDocs = freshChatQuery.docs;
            final Map<String, UserInfoModel> chatMap = {};
            
            for (final chatDoc in freshChatDocs) {
              final chatData = chatDoc.data();
              final userId = chatDoc.id;
              final lastMessage = chatData['lastMessage'] as String? ?? '';
              
              try {
                final userDoc = await _firestore
                    .collection(AppConstants.users)
                    .doc(userId)
                    .get(const GetOptions(source: Source.server));
                
                if (userDoc.exists && userDoc.data() != null) {
                  final userInfo = UserInfoModel.fromFirestore(userDoc.data()!);
                  chatMap[lastMessage] = userInfo;
                }
              } catch (e) {
                print('Error fetching user $userId: $e');
              }
            }
            
            return chatMap;
          });
        });
    
    return chatStream;
  }, (error, stackTrace) => Exception(error.toString()));
}

  /// Delete all chat conversations and their messages
  TaskEither<Exception, void> deleteAllChats() {
    return TaskEither.tryCatch(() async {
      final userId = _preferences.getValue(AppConstants.uid, "");
      final chats = await _firestore
          .collection(AppConstants.users)
          .doc(userId)
          .collection(AppConstants.chats)
          .get();
      
      for (final chatDoc in chats.docs) {
        final chatUserId = chatDoc.id;
        final result = await deleteChat(chatUserId).run();
        result.fold(
          (exception) => print("Failed to delete chat with $chatUserId: ${exception.toString()}"),
          (unit) => print("Chat with $chatUserId deleted"),
        );
      }
      return;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Delete a specific chat conversation and all its messages
  TaskEither<Exception, void> deleteChat(String chatUserId,{bool isBothUsers = false}) {
    return TaskEither.tryCatch(() async {
      final userId = _preferences.getValue(AppConstants.uid, "");
      
      // Delete all messages in this chat
      final messagesResult = await deleteAllMessages(chatUserId).run();
      messagesResult.fold(
        (exception) => print("Failed to delete messages: ${exception.toString()}"),
        (unit) => print("Messages deleted"),
      );
      
      // Delete the chat document itself
      await _firestore
          .collection(AppConstants.users)
          .doc(userId)
          .collection(AppConstants.chats)
          .doc(chatUserId)
          .delete();

          if(isBothUsers) {
            await _firestore
                .collection(AppConstants.users)
                .doc(chatUserId)
                .collection(AppConstants.chats)
                .doc(userId)
                .delete();
          }
      
      return;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Delete all messages in a specific chat
  TaskEither<Exception, void> deleteAllMessages(String chatUserId) {
    return TaskEither.tryCatch(() async {
      final userId = _preferences.getValue(AppConstants.uid, "");
      final messages = await _firestore
          .collection(AppConstants.users)
          .doc(userId)
          .collection(AppConstants.chats)
          .doc(chatUserId)
          .collection(AppConstants.messages)
          .get();
      
      final batch = _firestore.batch();
      for (final messageDoc in messages.docs) {
        batch.delete(messageDoc.reference);
      }
      await batch.commit();
      
      return;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Get user online status
  TaskEither<Exception, Stream<bool>> getUserOnlineStatus(String userId) {
    return TaskEither.tryCatch(() async {
      final Stream<bool> stream = _firestore
          .collection(AppConstants.users)
          .doc(userId)
          .snapshots()
          .map((doc) => doc.data()?['isOnline'] ?? false);
      
      return stream;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Get user last seen timestamp
  TaskEither<Exception, Stream<DateTime?>> getUserLastSeen(String userId) {
    return TaskEither.tryCatch(() async {
      final stream = _firestore
          .collection(AppConstants.users)
          .doc(userId)
          .snapshots()
          .map((doc) {
        final lastSeen = doc.data()?['lastSeen'];
        if (lastSeen is Timestamp) {
          return lastSeen.toDate();
        }
        return null;
      });
      
      return stream;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Get user presence info (online status + last seen)
  TaskEither<Exception, Stream<Map<String, dynamic>>> getUserPresence(String userId) {
    return TaskEither.tryCatch(() async {
      final stream = _firestore
          .collection(AppConstants.users)
          .doc(userId)
          .snapshots()
          .map((doc) {
        final data = doc.data();
        final isOnline = data?['isOnline'] ?? false;
        final lastSeen = data?['lastSeen'];
        
        DateTime? lastSeenDate;
        if (lastSeen is Timestamp) {
          lastSeenDate = lastSeen.toDate();
        }
        
        return {
          'isOnline': isOnline,
          'lastSeen': lastSeenDate,
        };
      });
      
      return stream;
    }, (error, stackTrace) => Exception(error.toString()));
  }

}
