import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wesal/src/domain/repository/chat_repository.dart';

@injectable
class GetUserPresenceUseCase {
  final ChatRepository _chatRepository;

  GetUserPresenceUseCase(this._chatRepository);

  /// Get user presence information (online status + last seen)
  TaskEither<Exception, Stream<Map<String, dynamic>>> call(String userId) {
    return _chatRepository.getUserPresence(userId);
  }
}
