part of 'chat_list_bloc.dart';

@freezed
sealed class ChatListEvent with _$ChatListEvent {
  const factory ChatListEvent.loadChats(Map<String, UserInfoModel> chats) = _LoadChats;
  const factory ChatListEvent.loadExistingChats() = _LoadExistingChats;
  const factory ChatListEvent.deleteChat(String chatUserId) = _DeleteChat;
}
