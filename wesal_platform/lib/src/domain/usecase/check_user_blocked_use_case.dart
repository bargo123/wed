import 'package:fpdart/fpdart.dart';
import 'package:wesal/src/domain/repository/block_repository.dart';

class CheckUserBlockedUseCase {
  final BlockRepository _blockRepository;

  CheckUserBlockedUseCase(this._blockRepository);

  TaskEither<Exception, bool> call(String userId) {
    return _blockRepository.isUserBlocked(userId);
  }
}
