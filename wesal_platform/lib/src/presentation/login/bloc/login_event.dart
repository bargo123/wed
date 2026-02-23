part of 'login_bloc.dart';

@freezed
sealed  class LoginEvent with _$LoginEvent {
  const factory LoginEvent.googleSignin(
    void Function() onDismissLoadingToast,
  ) = _GoogleSignin;
  const factory LoginEvent.appleSignin(
    void Function() onDismissLoadingToast,
  ) = _AppleSignin;
  const factory LoginEvent.getAppleData(
    void Function() onDismissLoadingToast,
  ) = _GetAppleData;
  const factory LoginEvent.checkUserExistance(
    void Function() onDismissLoadingToast,
  ) = _CheckUserExistance;
}
