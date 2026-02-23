part of 'blocked_users_bloc.dart';

@freezed
class BlockedUsersEvent with _$BlockedUsersEvent {
  const factory BlockedUsersEvent.loadBlockedUsers() = _LoadBlockedUsers;
  const factory BlockedUsersEvent.unblockUser(String userId) = _UnblockUser;
  const factory BlockedUsersEvent.refreshBlockedUsers() = _RefreshBlockedUsers;
}
