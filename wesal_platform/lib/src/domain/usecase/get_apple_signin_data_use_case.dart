import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:wesal/src/domain/exceptions/auth_exception.dart';
import 'package:wesal/src/domain/repository/auth_repository.dart';

@injectable
class GetAppleSigninDataUseCase {
  final AuthRepository _authRepository;

  GetAppleSigninDataUseCase({required AuthRepository authRepository})
      : _authRepository = authRepository;

  TaskEither<AuthFailure, Map<String, String?>> call() {
    return _authRepository.getAppleSignInData();
  }
}
























