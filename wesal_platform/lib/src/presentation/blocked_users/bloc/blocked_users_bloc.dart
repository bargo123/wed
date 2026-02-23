import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wesal/src/data/user_info_model.dart';
import 'package:wesal/src/domain/usecase/get_blocked_users_use_case.dart';
import 'package:wesal/src/domain/usecase/unblock_user_use_case.dart';
import 'package:wesal/src/domain/repository/user_info_repository.dart';

part 'blocked_users_event.dart';
part 'blocked_users_state.dart';
part 'blocked_users_bloc.freezed.dart';

class BlockedUsersBloc extends Bloc<BlockedUsersEvent, BlockedUsersState> {
  final GetBlockedUsersUseCase _getBlockedUsersUseCase;
  final UnblockUserUseCase _unblockUserUseCase;
  final UserInfoRepository _userInfoRepository;

  BlockedUsersBloc({
    required GetBlockedUsersUseCase getBlockedUsersUseCase,
    required UnblockUserUseCase unblockUserUseCase,
    required UserInfoRepository userInfoRepository,
  }) : _getBlockedUsersUseCase = getBlockedUsersUseCase,
       _unblockUserUseCase = unblockUserUseCase,
       _userInfoRepository = userInfoRepository,
       super(const BlockedUsersState()) {
    on<_LoadBlockedUsers>(_onLoadBlockedUsers);
    on<_UnblockUser>(_onUnblockUser);
    on<_RefreshBlockedUsers>(_onRefreshBlockedUsers);
  }

  FutureOr<void> _onLoadBlockedUsers(_LoadBlockedUsers event, Emitter<BlockedUsersState> emit) async {
    emit(state.copyWith(processState: BlockedUsersProcessState.loading()));

    final blockedUsersResult = await _getBlockedUsersUseCase().run();
    await blockedUsersResult.fold(
      (l) async {
        if (!emit.isDone) {
          emit(state.copyWith(processState: BlockedUsersProcessState.error(l.toString())));
        }
      },
      (r) async {
        if (r.isEmpty) {
          if (!emit.isDone) {
            emit(state.copyWith(
              processState: BlockedUsersProcessState.empty(),
              blockedUsers: [],
            ));
          }
          return;
        }

        // Get user info for each blocked user
        final userInfoList = <UserInfoModel>[];
        for (final userId in r) {
          final userResult = await _userInfoRepository.getUserInfoById(userId).run();
          userResult.fold(
            (l) => print('Error loading user info for $userId: $l'),
            (userInfo) => userInfoList.add(userInfo),
          );
        }

        if (!emit.isDone) {
          emit(state.copyWith(
            processState: BlockedUsersProcessState.success(),
            blockedUsers: userInfoList,
          ));
        }
      },
    );
  }

  FutureOr<void> _onUnblockUser(_UnblockUser event, Emitter<BlockedUsersState> emit) async {
    final result = await _unblockUserUseCase(event.userId).run();
    await result.fold(
      (l) async {
        if (!emit.isDone) {
          emit(state.copyWith(processState: BlockedUsersProcessState.error(l.toString())));
        }
      },
      (r) async {
        if (!emit.isDone) {
          // Remove the user from the blocked users list
          final updatedList = state.blockedUsers.where((user) => user.id != event.userId).toList();
          emit(state.copyWith(
            blockedUsers: updatedList,
            processState: updatedList.isEmpty 
                ? BlockedUsersProcessState.empty() 
                : BlockedUsersProcessState.success(),
          ));
        }
      },
    );
  }

  FutureOr<void> _onRefreshBlockedUsers(_RefreshBlockedUsers event, Emitter<BlockedUsersState> emit) async {
    // Reload blocked users
    final blockedUsersResult = await _getBlockedUsersUseCase().run();
    await blockedUsersResult.fold(
      (l) async {
        if (!emit.isDone) {
          emit(state.copyWith(processState: BlockedUsersProcessState.error(l.toString())));
        }
      },
      (r) async {
        if (r.isEmpty) {
          if (!emit.isDone) {
            emit(state.copyWith(
              processState: BlockedUsersProcessState.empty(),
              blockedUsers: [],
            ));
          }
          return;
        }

        // Get user info for each blocked user
        final userInfoList = <UserInfoModel>[];
        for (final userId in r) {
          final userResult = await _userInfoRepository.getUserInfoById(userId).run();
          userResult.fold(
            (l) => print('Error loading user info for $userId: $l'),
            (userInfo) => userInfoList.add(userInfo),
          );
        }

        if (!emit.isDone) {
          emit(state.copyWith(
            processState: BlockedUsersProcessState.success(),
            blockedUsers: userInfoList,
          ));
        }
      },
    );
  }
}
