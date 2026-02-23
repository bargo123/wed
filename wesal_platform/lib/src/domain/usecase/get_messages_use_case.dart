import 'package:fpdart/fpdart.dart';
import 'package:wesal/src/data/message_model.dart';
import 'package:wesal/src/domain/repository/chat_repository.dart';


class GetChatMessagesUseCase {
  final ChatRepository _chatRepository;

  GetChatMessagesUseCase(this._chatRepository);

  TaskEither<Exception, Stream<List<MessageModel>>> call(String userId) {
    return _chatRepository.getMessages(userId);
  }
}
