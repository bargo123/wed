import 'package:fpdart/fpdart.dart';
import 'package:wesal/src/domain/repository/like_repository.dart';

class RemoveLikeUseCase {
  final LikeRepository _likeRepository;

  RemoveLikeUseCase({required LikeRepository likeRepository})
    : _likeRepository = likeRepository;

  TaskEither<Exception, void> call(String userId) {
    return _likeRepository.removeLike(userId);
  }
}
