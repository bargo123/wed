import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wesal/src/domain/usecase/check_user_existance_use_case.dart';
import 'package:wesal/src/domain/usecase/google_signin_use_case.dart';
import 'package:wesal/src/domain/usecase/apple_signin_use_case.dart';
import 'package:wesal/src/domain/usecase/get_apple_signin_data_use_case.dart';

part 'login_event.dart';
part 'login_state.dart';
part 'login_bloc.freezed.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final GoogleSigninUseCase _googleSigninUseCase;
  final AppleSigninUseCase _appleSigninUseCase;
  final GetAppleSigninDataUseCase _getAppleSigninDataUseCase;
  final CheckUserExistanceUseCase _checkUserExistanceUseCase;
  LoginBloc({
    required GoogleSigninUseCase googleSigninUseCase,
    required AppleSigninUseCase appleSigninUseCase,
    required GetAppleSigninDataUseCase getAppleSigninDataUseCase,
    required CheckUserExistanceUseCase checkUserExistanceUseCase,
  }) : _googleSigninUseCase = googleSigninUseCase,
       _appleSigninUseCase = appleSigninUseCase,
       _getAppleSigninDataUseCase = getAppleSigninDataUseCase,
       _checkUserExistanceUseCase = checkUserExistanceUseCase,
       super(LoginState()) {
    on<_GoogleSignin>(_googleSignin);
    on<_AppleSignin>(_appleSignin);
    on<_GetAppleData>(_getAppleData);
    on<_CheckUserExistance>(_checkUserExistance);
  }

  FutureOr<void> _googleSignin(event, Emitter<LoginState> emit) async {
    emit(state.copyWith(proccessState: LoginProccessState.loading()));
    final result = await _googleSigninUseCase().run();
    result.fold(
      (error) {
        print(error.message);
        event.onDismissLoadingToast();
        emit(
          state.copyWith(
            proccessState: LoginProccessState.error(error.message),
          ),
        );
      },
      (data) {
        add(_CheckUserExistance((){}));
      },
    );
  }

  FutureOr<void> _appleSignin(event, Emitter<LoginState> emit) async {
    emit(state.copyWith(proccessState: LoginProccessState.loading()));
    
    // First get Apple data for pre-populating registration
    final appleDataResult = await _getAppleSigninDataUseCase().run();
    appleDataResult.fold(
      (error) {
        print("Error getting Apple data: ${error.message}");
        // Continue with sign-in even if Apple data fails
        _proceedWithAppleSignin(event, emit);
      },
      (appleData) {
        print("LoginBloc: Apple data received: $appleData");
        // Store Apple data for registration form
        emit(state.copyWith(
          proccessState: LoginProccessState.appleDataReceived(appleData),
        ));
        // Proceed with sign-in
        _proceedWithAppleSignin(event, emit);
      },
    );
  }

  FutureOr<void> _getAppleData(event, Emitter<LoginState> emit) async {
    emit(state.copyWith(proccessState: LoginProccessState.loading()));
    final result = await _getAppleSigninDataUseCase().run();
    result.fold(
      (error) {
        print(error.message);
        event.onDismissLoadingToast();
        emit(
          state.copyWith(
            proccessState: LoginProccessState.error(error.message),
          ),
        );
      },
      (appleData) {
        event.onDismissLoadingToast();
        emit(state.copyWith(
          proccessState: LoginProccessState.appleDataReceived(appleData),
        ));
      },
    );
  }

  FutureOr<void> _proceedWithAppleSignin(event, Emitter<LoginState> emit) async {
    final result = await _appleSigninUseCase().run();
    result.fold(
      (error) {
        print(error.message);
        event.onDismissLoadingToast();
        emit(
          state.copyWith(
            proccessState: LoginProccessState.error(error.message),
          ),
        );
      },
      (data) {
        add(_CheckUserExistance((){}));
      },
    );
  }

  FutureOr<void> _checkUserExistance(
    _CheckUserExistance event,
    Emitter<LoginState> emit,
  ) async {
    final result = await _checkUserExistanceUseCase().run();

    result.fold(
      (error) {
        emit(
          state.copyWith(
            proccessState: LoginProccessState.error(error.toString()),
          ),
        );
      },
      (data) {
        emit(state.copyWith(proccessState: LoginProccessState.success(data)));
        event.onDismissLoadingToast();
      },
    );
  }
}
