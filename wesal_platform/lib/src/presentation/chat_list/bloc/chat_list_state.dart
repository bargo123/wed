part of 'chat_list_bloc.dart';

@freezed
sealed class ChatListState with _$ChatListState {
  const factory ChatListState({
    @Default({}) Map<String, UserInfoModel> chats,
    @Default(ChatListProcessState.empty()) ChatListProcessState processState,
  }) = _ChatListState;
}

@freezed
class ChatListProcessState with _$ChatListProcessState {
  const factory ChatListProcessState.loading() = _Loading;
  const factory ChatListProcessState.success() = _Success;
  const factory ChatListProcessState.empty() = _Empty;
  const factory ChatListProcessState.error(String message) = _Error;
}
