import 'package:fpdart/fpdart.dart';
import 'package:wesal/src/domain/repository/auth_repository.dart';
import 'package:wesal/src/domain/repository/chat_repository.dart';
import 'package:wesal/src/domain/repository/like_repository.dart';
import 'package:wesal/src/domain/repository/user_info_repository.dart';
import 'package:wesal/src/domain/exceptions/auth_exception.dart';

class DeleteAccountUseCase {
  final AuthRepository _authRepository;
  final UserInfoRepository _userInfoRepository;
  final LikeRepository _likeRepository;
  final ChatRepository _chatRepository;

  DeleteAccountUseCase(
    this._authRepository,
    this._userInfoRepository,
    this._likeRepository,
    this._chatRepository,
  );

  /// Deletes the user's account and all associated data.
  /// Returns a [TaskEither] containing either an [AuthFailure] or [Unit].
  TaskEither<AuthFailure, Unit> call() {
    return TaskEither.tryCatch(
      () async {
        final deleteLikesResult = await _likeRepository.deleteAllLikes().run();
        deleteLikesResult.fold(
          (exception) => throw Exception('Failed to delete likes: $exception'),
          (unit) => unit,
        );
        final deleteChatsResult = await _chatRepository.deleteAllChats().run();
        
        deleteChatsResult.fold(
          (exception) => throw Exception('Failed to delete chats: $exception'),
          (unit) => unit,
        );
        // Delete user data from Firestore (this will also handle cleanup)
        final deleteDataResult = await _userInfoRepository.deleteUserData().run();
        deleteDataResult.fold(
          (exception) => throw Exception('Failed to delete user data: $exception'),
          (unit) => unit,
        );
        
        // Delete the Firebase Auth account
        final deleteAccountResult = await _authRepository.deleteAccount().run();
        deleteAccountResult.fold(
          (authFailure) => throw Exception('Failed to delete account: ${authFailure.message}'),
          (unit) => unit,
        );
        
        return unit;
      },
      (error, stackTrace) => AuthFailure(message: 'Failed to delete account: $error'),
    );
  }
}
