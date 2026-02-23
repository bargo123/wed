import 'package:fpdart/fpdart.dart';
import 'package:wesal/src/domain/repository/block_repository.dart';

class GetUsersWhoBlockedMeStreamUseCase {
  final BlockRepository _blockRepository;

  GetUsersWhoBlockedMeStreamUseCase(this._blockRepository);

  TaskEither<Exception, Stream<List<String>>> call() {
    return _blockRepository.getUsersWhoBlockedMeStream();
  }
}
