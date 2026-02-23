import 'package:fpdart/fpdart.dart';
import 'package:wesal/src/domain/repository/block_repository.dart';

class GetUsersWhoBlockedMeUseCase {
  final BlockRepository _blockRepository;

  GetUsersWhoBlockedMeUseCase(this._blockRepository);

  TaskEither<Exception, List<String>> call() {
    return _blockRepository.getUsersWhoBlockedMe();
  }
}
