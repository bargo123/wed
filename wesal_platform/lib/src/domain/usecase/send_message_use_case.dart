import 'package:fpdart/fpdart.dart';
import 'package:wesal/src/domain/repository/chat_repository.dart';

class SendMessageUseCase {
  final ChatRepository _chatRepository;

  SendMessageUseCase(this._chatRepository);

  TaskEither<Exception, void> call(String receiverId, String message) {
    return _chatRepository.sendMessage(receiverId, message);
  }

  TaskEither<Exception, void> sendImageMessage(String receiverId, String imageUrl, {String? caption}) {
    return _chatRepository.sendImageMessage(receiverId, imageUrl, caption: caption);
  }

  TaskEither<Exception, void> sendAudioMessage(String receiverId, String audioUrl) {
    return _chatRepository.sendAudioMessage(receiverId, audioUrl);
  }
}
