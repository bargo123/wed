import 'package:fpdart/fpdart.dart';
import 'package:wesal/src/domain/repository/chat_repository.dart';

class DeleteChatUseCase {
  final ChatRepository _chatRepository;

  DeleteChatUseCase(this._chatRepository);

  TaskEither<Exception, void> call(String chatUserId) {
    return _chatRepository.deleteChat(chatUserId);
  }
}
