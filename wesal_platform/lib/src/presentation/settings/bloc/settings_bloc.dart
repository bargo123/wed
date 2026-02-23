import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wesal/src/data/user_info_model.dart';
import 'package:wesal/src/domain/usecase/get_current_user_info_use_case.dart';
import 'package:wesal/src/domain/usecase/signout_use_case.dart';
import 'package:wesal/src/domain/usecase/delete_account_use_case.dart';

part 'settings_event.dart';
part 'settings_state.dart';
part 'settings_bloc.freezed.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  final GetCurrentUserInfoUseCase _getCurrentUserInfoUseCase;
  final SignoutUseCase _signoutUseCase;
  final DeleteAccountUseCase _deleteAccountUseCase;

  SettingsBloc({
    required GetCurrentUserInfoUseCase getCurrentUserInfoUseCase,
    required SignoutUseCase signoutUseCase,
    required DeleteAccountUseCase deleteAccountUseCase,
  }) : _getCurrentUserInfoUseCase = getCurrentUserInfoUseCase,
       _signoutUseCase = signoutUseCase,
       _deleteAccountUseCase = deleteAccountUseCase,
       super(const _SettingsState()) {
    on<_GetCurrentUserInfo>(_onGetCurrentUserInfo);
    on<_SignOut>(_onSignOut);
    on<_DeleteAccount>(_onDeleteAccount);
    on<_EmitUserInfo>(_onEmitUserInfo);
  }

  StreamSubscription<UserInfoModel>? _userInfoSubscription;

  FutureOr<void> _onGetCurrentUserInfo(
    _GetCurrentUserInfo event,
    Emitter<SettingsState> emit,
  ) async {
    emit(state.copyWith(processState: SettingsProcessState.loading()));
    final result = await _getCurrentUserInfoUseCase().run();
    result.fold(
      (l) {
        emit(
          state.copyWith(
            processState: SettingsProcessState.error(l.toString()),
          ),
        );
      },
      (r) async {
        _userInfoSubscription = r.listen((userInfo) {
          add(SettingsEvent.emitUserInfo(userInfo));
        });
      },
    );
  }

  FutureOr<void> _onEmitUserInfo(
    _EmitUserInfo event,
    Emitter<SettingsState> emit,
  ) {
    emit(
      state.copyWith(
        currentUserInfo: event.user,
        processState: SettingsProcessState.success(),
      ),
    );
  }

  FutureOr<void> _onSignOut(_SignOut event, Emitter<SettingsState> emit) async {
    final result = await _signoutUseCase().run();
    result.fold(
      (l) {
        print("Something went wrong $l");
      },
      (r) async{
        event.onSignoutSuccess();
      },
    );
  }

  FutureOr<void> _onDeleteAccount(_DeleteAccount event, Emitter<SettingsState> emit) async {
    final result = await _deleteAccountUseCase().run();
    result.fold(
      (authFailure) {
        print("Failed to delete account: ${authFailure.message}");
      },
      (r) async {
        event.onDeleteSuccess();
      },
    );
  }

  @override
  Future<void> close() {
    _userInfoSubscription?.cancel();
    return super.close();
  }
}
