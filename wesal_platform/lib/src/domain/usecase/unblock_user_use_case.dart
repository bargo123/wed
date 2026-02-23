import 'package:fpdart/fpdart.dart';
import 'package:wesal/src/domain/repository/block_repository.dart';

class UnblockUserUseCase {
  final BlockRepository _blockRepository;
   
  UnblockUserUseCase(this._blockRepository);

  TaskEither<Exception, void> call(String userIdToUnblock) {
    return _blockRepository.unblockUser(userIdToUnblock);
  }
}




