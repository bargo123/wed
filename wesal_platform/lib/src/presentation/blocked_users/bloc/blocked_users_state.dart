part of 'blocked_users_bloc.dart';

@freezed
sealed class BlockedUsersState with _$BlockedUsersState {
  const factory BlockedUsersState({
    @Default([]) List<UserInfoModel> blockedUsers,
    @Default(BlockedUsersProcessState.loading()) BlockedUsersProcessState processState,
  }) = _BlockedUsersState;
}

@freezed
class BlockedUsersProcessState with _$BlockedUsersProcessState {
  const factory BlockedUsersProcessState.loading() = _Loading;
  const factory BlockedUsersProcessState.success() = _Success;
  const factory BlockedUsersProcessState.empty() = _Empty;
  const factory BlockedUsersProcessState.error(String message) = _Error;
}
































