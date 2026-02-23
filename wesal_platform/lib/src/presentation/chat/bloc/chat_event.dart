part of 'chat_bloc.dart';

@freezed
class ChatEvent with _$ChatEvent {
  const factory ChatEvent.loadMessages(String userId,Function() onMessagesLoaded) = _LoadMessages;
  const factory ChatEvent.sendMessage(String senderId, String receiverId, String message) = _SendMessage;
  const factory ChatEvent.sendImageMessage(String senderId, String receiverId, String imageUrl, {String? caption}) = _SendImageMessage;
  const factory ChatEvent.sendAudioMessage(String senderId, String receiverId, String audioUrl) = _SendAudioMessage;
  const factory ChatEvent.pickAndUploadImage(String senderId, String receiverId, {String? caption}) = _PickAndUploadImage;
  const factory ChatEvent.startRecording() = _StartRecording;
  const factory ChatEvent.stopRecording(String senderId, String receiverId) = _StopRecording;
  const factory ChatEvent.cancelRecording() = _CancelRecording;
  const factory ChatEvent.messagesUpdated(List<MessageModel> messages,Function() onMessagesUpdated) = _MessagesUpdated;
  const factory ChatEvent.clearMessages() = _ClearMessages;
}
