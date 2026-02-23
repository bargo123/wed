import 'package:fpdart/fpdart.dart';
import 'package:wesal/src/domain/repository/block_repository.dart';

class GetBlockedUsersUseCase {
  final BlockRepository _blockRepository;

  GetBlockedUsersUseCase(this._blockRepository);

  TaskEither<Exception, List<String>> call() {
    return _blockRepository.getBlockedUsers();
  }
}
