part of 'home_bloc.dart';

@freezed
class HomeEvent with _$HomeEvent {
  const factory HomeEvent.getUsers() = _GetUsers;
  const factory HomeEvent.signOut({required void Function() onSignoutSuccess}) =
      _SignOut;
  const factory HomeEvent.emitUsers(List<UserInfoModel> userInfoModel) =
      _EmitUsers;
  const factory HomeEvent.applyFilter(FilterModel filter) = _ApplyFilter;
  const factory HomeEvent.clearFilter() = _ClearFilter;
  const factory HomeEvent.refreshBlockedUsers() = _RefreshBlockedUsers;
  const factory HomeEvent.updateBlockedUsers(List<String> blockedUserIds) = _UpdateBlockedUsers;
  const factory HomeEvent.updateUsersWhoBlockedMe(List<String> usersWhoBlockedMeIds) = _UpdateUsersWhoBlockedMe;
}
