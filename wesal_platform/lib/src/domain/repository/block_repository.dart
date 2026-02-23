import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fpdart/fpdart.dart';
import 'package:preferences/preferences.dart';
import 'package:wesal/core/constants/app_constants.dart';
import 'package:wesal/src/data/block_model.dart';

class BlockRepository {
  final FirebaseFirestore _firestore;
  final WesalPreferences _preferences;

  BlockRepository({
    required FirebaseFirestore firestore,
    required WesalPreferences preferences,
  }) : _firestore = firestore,
       _preferences = preferences;

  /// Block a user
  TaskEither<Exception, void> blockUser(String userIdToBlock, {String? reason}) {
    return TaskEither.tryCatch(() async {
      final currentUserId = _preferences.getValue(AppConstants.uid, "");
      final blockId = _firestore.collection('blocks').doc().id;
      final blockModel = BlockModel(
        blockedUserId: userIdToBlock,
        blockedByUserId: currentUserId,
        blockedAt: DateTime.now(),
        reason: reason,
      );

      await _firestore
          .collection('blocks')
          .doc(blockId)
          .set(blockModel.toJson());
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Unblock a user
  TaskEither<Exception, void> unblockUser(String userIdToUnblock) {
    return TaskEither.tryCatch(() async {
      final currentUserId = _preferences.getValue(AppConstants.uid, "");
      
      // Find and delete the block record
      final blockQuery = await _firestore
          .collection('blocks')
          .where('blockedByUserId', isEqualTo: currentUserId)
          .where('blockedUserId', isEqualTo: userIdToUnblock)
          .get();

      for (final doc in blockQuery.docs) {
        await doc.reference.delete();
      }
      
      print("User $userIdToUnblock unblocked by $currentUserId");
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Check if a user is blocked by current user
  TaskEither<Exception, bool> isUserBlocked(String userId) {
    return TaskEither.tryCatch(() async {
      final currentUserId = _preferences.getValue(AppConstants.uid, "");
      
      final blockQuery = await _firestore
          .collection('blocks')
          .where('blockedByUserId', isEqualTo: currentUserId)
          .where('blockedUserId', isEqualTo: userId)
          .get();

      return blockQuery.docs.isNotEmpty;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Get list of blocked users
  TaskEither<Exception, List<String>> getBlockedUsers() {
    return TaskEither.tryCatch(() async {
      final currentUserId = _preferences.getValue(AppConstants.uid, "");
      
      final blockQuery = await _firestore
          .collection('blocks')
          .where('blockedByUserId', isEqualTo: currentUserId)
          .get();

      return blockQuery.docs.map((doc) => doc.data()['blockedUserId'] as String).toList();
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Get list of users who blocked current user
  TaskEither<Exception, List<String>> getUsersWhoBlockedMe() {
    return TaskEither.tryCatch(() async {
      final currentUserId = _preferences.getValue(AppConstants.uid, "");
      
      final blockQuery = await _firestore
          .collection('blocks')
          .where('blockedUserId', isEqualTo: currentUserId)
          .get();

      return blockQuery.docs.map((doc) => doc.data()['blockedByUserId'] as String).toList();
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Get real-time stream of blocked users (users I have blocked)
  TaskEither<Exception, Stream<List<String>>> getBlockedUsersStream() {
    return TaskEither.tryCatch(() async {
      final currentUserId = _preferences.getValue(AppConstants.uid, "");
      
      final stream = _firestore
          .collection('blocks')
          .where('blockedByUserId', isEqualTo: currentUserId)
          .snapshots()
          .map((snapshot) => snapshot.docs.map((doc) => doc.data()['blockedUserId'] as String).toList());

      return stream;
    }, (error, stackTrace) => Exception(error.toString()));
  }

  /// Get real-time stream of users who blocked me
  TaskEither<Exception, Stream<List<String>>> getUsersWhoBlockedMeStream() {
    return TaskEither.tryCatch(() async {
      final currentUserId = _preferences.getValue(AppConstants.uid, "");
      
      final stream = _firestore
          .collection('blocks')
          .where('blockedUserId', isEqualTo: currentUserId)
          .snapshots()
          .map((snapshot) => snapshot.docs.map((doc) => doc.data()['blockedByUserId'] as String).toList());

      return stream;
    }, (error, stackTrace) => Exception(error.toString()));
  }

}
