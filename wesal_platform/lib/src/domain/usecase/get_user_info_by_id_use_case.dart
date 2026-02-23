import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wesal/src/data/user_info_model.dart';
import 'package:wesal/src/domain/repository/user_info_repository.dart';

class GetUserInfoByIdUseCase {
  final UserInfoRepository _userInfoRepository;

  GetUserInfoByIdUseCase(this._userInfoRepository);

  TaskEither<Exception, UserInfoModel> call(String userId) {
    return _userInfoRepository.getUserInfoById(userId);
  }
}
