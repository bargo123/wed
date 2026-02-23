import 'package:fpdart/fpdart.dart';
import 'package:wesal/src/domain/repository/block_repository.dart';

class GetBlockedUsersStreamUseCase {
  final BlockRepository _blockRepository;

  GetBlockedUsersStreamUseCase(this._blockRepository);

  TaskEither<Exception, Stream<List<String>>> call() {
    return _blockRepository.getBlockedUsersStream();
  }
}
