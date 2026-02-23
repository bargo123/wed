part of 'chat_bloc.dart';

@freezed
sealed class ChatState with _$ChatState {
  const factory ChatState({
    @Default([]) List<MessageModel> messages,
    @Default(ChatProcessState.loading()) ChatProcessState processState,
    @Default(false) bool isRecording,
    @Default(false) bool isUploadingAudio,
    @Default(false) bool isUploadingImage,
  }) = _ChatState;
}

@freezed
sealed class ChatProcessState with _$ChatProcessState {
  const factory ChatProcessState.loading() = _Loading;
  const factory ChatProcessState.success() = _Success;
  const factory ChatProcessState.error(String message) = _Error;
}
