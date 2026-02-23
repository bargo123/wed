import 'package:fpdart/fpdart.dart';
import 'package:wesal/src/domain/repository/block_repository.dart';
import 'package:wesal/src/domain/repository/chat_repository.dart';
import 'package:wesal/src/domain/repository/like_repository.dart';

class BlockUserUseCase {
  final BlockRepository _blockRepository;
  final LikeRepository _likeRepository;
  final ChatRepository _chatRepository;
  BlockUserUseCase(this._blockRepository, this._likeRepository, this._chatRepository);

  TaskEither<Exception, void> call(String userIdToBlock, {String? reason}) {
    return TaskEither.tryCatch(
      () async {
        final removeLikeResult = await _likeRepository.removeLike(userIdToBlock).run();  
        removeLikeResult.fold(
          (exception) => throw Exception('Failed to remove like: $exception'),
          (unit) => unit,
        );
        final deleteChatResult = await _chatRepository.deleteChat(userIdToBlock, isBothUsers: true).run();
        deleteChatResult.fold(
          (exception) => throw Exception('Failed to delete chat: $exception'),
          (unit) => unit,
        );
        final blockUserResult = await _blockRepository.blockUser(userIdToBlock, reason: reason).run();
        blockUserResult.fold(
          (exception) => throw Exception('Failed to block user: $exception'),
          (unit) => unit,
        );
      }, (error, stackTrace) => Exception(error.toString()));
  }
}
