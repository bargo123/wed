import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:preferences/preferences.dart';
import 'package:wesal/core/constants/app_constants.dart';
import 'package:wesal/src/core/services/notification_service.dart';
import 'package:wesal/src/data/user_info_model.dart';

class LikeRepository {
  final FirebaseFirestore _firestore;
  final WesalPreferences _preferences;
  final NotificationService _notificationService;

  LikeRepository({
    required FirebaseFirestore firestore,
    required WesalPreferences preferences,
    required NotificationService notificationService,
  }) : _firestore = firestore,
       _preferences = preferences,
       _notificationService = notificationService;

  TaskEither<Exception, void> submitLike(String likedUserId) {
    return TaskEither.tryCatch(() async {
      print("Liked user ID: $likedUserId");
      final userId = _preferences.getValue(AppConstants.uid, "");

      // Only write to target user's received likes
      final targetUserRef = _firestore
          .collection(AppConstants.users)
          .doc(likedUserId)
          .collection(AppConstants.likes)
          .doc(userId);
      await targetUserRef.set({'likedAt': FieldValue.serverTimestamp()});
      
      // Get sender's name for notification
      final senderDoc = await _firestore
          .collection(AppConstants.users)
          .doc(userId)
          .get();
      final senderName = senderDoc.data()?['name'] ?? 'Someone';
      
      // Send like notification
      await _notificationService.sendLikeNotification(
        targetUserId: likedUserId,
        senderName: senderName,
      );
      
      return;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  

  
  TaskEither<Exception, void> removeLike(String likedUserId) {
    return TaskEither.tryCatch(() async {
      final userId = _preferences.getValue(AppConstants.uid, "");
      // Remove like from current user's sent likes
      final currentUserRef = _firestore
          .collection(AppConstants.users)
          .doc(userId)
          .collection(AppConstants.likes)
          .doc(likedUserId);

      // Remove like from target user's received likes
      final targetUserRef = _firestore
          .collection(AppConstants.users)
          .doc(likedUserId)
          .collection(AppConstants.likes)
          .doc(userId);

      // Delete both documents in parallel
      await Future.wait([
        currentUserRef.delete(),
        targetUserRef.delete(),
      ]);
      
      return;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  TaskEither<Exception, Stream<bool>> isLiked(String targetUserId) {
    return TaskEither.tryCatch(() async {
      final userId = _preferences.getValue(AppConstants.uid, "");

      final docStream = _firestore
          .collection('users')
          .doc(targetUserId)
          .collection('likes')
          .doc(userId)
          .snapshots()
          .map((doc) => doc.exists);

      return docStream;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  TaskEither<Exception, Stream<Map<bool, UserInfoModel>>> getIncomingLikes() {
    return TaskEither.tryCatch(() async {
      final myUserId = _preferences.getValue(AppConstants.uid, "");
      final likesStream = _firestore
          .collection(AppConstants.users)
          .doc(myUserId)
          .collection(AppConstants.likes)
          .snapshots()
          .asyncMap((query) async {
            final likerIds = query.docs.map((d) => d.id).toList();
            if (likerIds.isEmpty) return <bool, UserInfoModel>{};

            final futures = likerIds.map((id) async {
              // Get the user info
              final userDoc = await _firestore
                  .collection(AppConstants.users)
                  .doc(id)
                  .get();
              final userInfo = UserInfoModel.fromFirestore(userDoc.data() ?? {});

              // Check if I like this user back
              final likeDoc = await _firestore
                  .collection(AppConstants.users)
                  .doc(id)
                  .collection(AppConstants.likes)
                  .doc(myUserId)
                  .get();
              final iLikeThisUser = likeDoc.exists;

              // If it's a match (both like each other), send match notification
              if (iLikeThisUser) {
                await _notificationService.sendLikeAcceptedNotification(
                  targetUserId: id,
                  senderName: userInfo.name,
                );
              }

              return MapEntry(iLikeThisUser, userInfo);
            });

            final results = await Future.wait(futures);
            return Map<bool, UserInfoModel>.fromEntries(results);
          });
      return likesStream;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  TaskEither<Exception, void> deleteAllLikes() {
    return TaskEither.tryCatch(() async {
      final userId = _preferences.getValue(AppConstants.uid, "");
      final likes = await _firestore.collection(AppConstants.users).doc(userId).collection(AppConstants.likes).get();
      for (final element in likes.docs) {
        final result = await removeLike(element.id).run();
        result.fold(
          (exception) => print(exception.toString()),
          (unit) => print("Like deleted"),
        );
      }
      return;
    }, (error, stackTrace) => Exception(error.toString()));
  }
}
