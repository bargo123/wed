import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wesal/src/data/user_info_model.dart';
import 'package:wesal/src/domain/repository/chat_repository.dart';

class GetAllChatsUseCase {
  final ChatRepository _chatRepository;

  GetAllChatsUseCase(this._chatRepository);

  TaskEither<Exception, Stream<Map<String, UserInfoModel>>> call() {
    return _chatRepository.getAllChats();
  }
}
