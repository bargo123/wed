import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:wesal/src/data/message_model.dart';
import 'package:wesal/src/domain/usecase/get_messages_use_case.dart';
import 'package:wesal/src/domain/usecase/send_message_use_case.dart';
import 'package:wesal/src/core/services/image_picker_service.dart';
import 'package:wesal/src/domain/repository/images_repository.dart';
import 'package:wesal/src/core/services/audio_recorder_service.dart';

part 'chat_event.dart';
part 'chat_state.dart';
part 'chat_bloc.freezed.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final GetChatMessagesUseCase _getMessagesUseCase;
  final SendMessageUseCase _sendMessageUseCase;
  final ImagePickerService _imagePickerService;
  final ImagesRepository _imagesRepository;
  final AudioRecorderService _audioRecorderService;
  
  StreamSubscription<List<MessageModel>>? _messagesSubscription;

  ChatBloc({
    required GetChatMessagesUseCase getMessagesUseCase,
    required SendMessageUseCase sendMessageUseCase,
    required ImagePickerService imagePickerService,
    required ImagesRepository imagesRepository,
    required AudioRecorderService audioRecorderService,
  }) : _getMessagesUseCase = getMessagesUseCase,
       _sendMessageUseCase = sendMessageUseCase,
       _imagePickerService = imagePickerService,
       _imagesRepository = imagesRepository,
       _audioRecorderService = audioRecorderService,
       super(const ChatState()) {
    on<_LoadMessages>(_onLoadMessages);
    on<_SendMessage>(_onSendMessage);
    on<_SendImageMessage>(_onSendImageMessage);
    on<_SendAudioMessage>(_onSendAudioMessage);
    on<_PickAndUploadImage>(_onPickAndUploadImage);
    on<_StartRecording>(_onStartRecording);
    on<_StopRecording>(_onStopRecording);
    on<_CancelRecording>(_onCancelRecording);
    on<_MessagesUpdated>(_onMessagesUpdated);
    on<_ClearMessages>(_onClearMessages);
  }

  FutureOr<void> _onLoadMessages(_LoadMessages event, Emitter<ChatState> emit) async {
    emit(state.copyWith(processState: ChatProcessState.loading()));
    
    final result = await _getMessagesUseCase(event.userId).run();
    await result.fold(
      (l) async {
        if (!emit.isDone) {
          print('Error: ${l.toString()}');
        }
      },
      (stream) async {
        _messagesSubscription?.cancel();
        _messagesSubscription = stream.listen((messages) {
          if (!isClosed) {
            add(ChatEvent.messagesUpdated(messages,event.onMessagesLoaded));
          }
        });
      },
    );
  }

  FutureOr<void> _onSendMessage(_SendMessage event, Emitter<ChatState> emit) async {
    if (event.message.trim().isEmpty) return;
    
    // Optimistic update
    final newMessage = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: event.senderId,
      receiverId: event.receiverId,
      message: event.message,
      timestamp: DateTime.now(),
      isRead: false,
    );
    
    final currentMessages = List<MessageModel>.from(state.messages);
    currentMessages.add(newMessage);
    
    emit(state.copyWith(
      messages: currentMessages,
      processState: ChatProcessState.success(),
    ));

    // Send message to repository
    final result = await _sendMessageUseCase(event.receiverId, event.message).run();
    await result.fold(
      (l) async {
        if (!emit.isDone) {
          // Remove optimistic message on error
          final updatedMessages = List<MessageModel>.from(state.messages);
          updatedMessages.removeWhere((msg) => msg.id == newMessage.id);
          emit(state.copyWith(
            messages: updatedMessages,
          ));
          print('Error: ${l.toString()}');
        }
      },
      (r) async {
        if (!emit.isDone) {
          // Message sent successfully, keep the optimistic update
          emit(state.copyWith(processState: ChatProcessState.success()));
        }
      },
    );
  }

  FutureOr<void> _onSendImageMessage(_SendImageMessage event, Emitter<ChatState> emit) async {
    // Optimistic update for image message
    final newMessage = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: event.senderId,
      receiverId: event.receiverId,
      message: event.caption ?? '',
      timestamp: DateTime.now(),
      isRead: false,
      messageType: const MessageType.image(),
      imageUrl: event.imageUrl,
    );
    
    final currentMessages = List<MessageModel>.from(state.messages);
    currentMessages.add(newMessage);
    
    emit(state.copyWith(
      messages: currentMessages,
      processState: ChatProcessState.success(),
      isUploadingImage: false, // Clear image uploading state
    ));

    // Send image message to repository
    final result = await _sendMessageUseCase.sendImageMessage(
      event.receiverId, 
      event.imageUrl,
      caption: event.caption,
    ).run();
    
    await result.fold(
      (l) async {
        if (!emit.isDone) {
          // Remove optimistic message on error
          final updatedMessages = List<MessageModel>.from(state.messages);
          updatedMessages.removeWhere((msg) => msg.id == newMessage.id);
          emit(state.copyWith(
            messages: updatedMessages,
            isUploadingImage: false,

          ));
          print('Error: ${l.toString()}');
        }
      },
      (r) async {
        if (!emit.isDone) {
          // Message sent successfully, keep the optimistic update
          emit(state.copyWith(
            processState: ChatProcessState.success(),
            isUploadingImage: false,
          ));
        }
      },
    );
  }

  FutureOr<void> _onSendAudioMessage(_SendAudioMessage event, Emitter<ChatState> emit) async {
    // Optimistic update for audio message
    final newMessage = MessageModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      senderId: event.senderId,
      receiverId: event.receiverId,
      message: '',
      timestamp: DateTime.now(),
      isRead: false,
      messageType: const MessageType.audio(),
      audioUrl: event.audioUrl,
    );
    
    final currentMessages = List<MessageModel>.from(state.messages);
    currentMessages.add(newMessage);
    
    emit(state.copyWith(
      messages: currentMessages,
      processState: ChatProcessState.success(),
      isUploadingAudio: false, // Clear uploading state
    ));

    // Send audio message to repository
    final result = await _sendMessageUseCase.sendAudioMessage(
      event.receiverId, 
      event.audioUrl,
    ).run();
    
    await result.fold(
      (l) async {
        if (!emit.isDone) {
          // Remove optimistic message on error
          final updatedMessages = List<MessageModel>.from(state.messages);
          updatedMessages.removeWhere((msg) => msg.id == newMessage.id);
          emit(state.copyWith(
            messages: updatedMessages,
            isUploadingAudio: false,
          ));
          print('Error: ${l.toString()}');
        }
      },
      (r) async {
        if (!emit.isDone) {
          // Message sent successfully, keep the optimistic update
          emit(state.copyWith(
            processState: ChatProcessState.success(),
            isUploadingAudio: false,
          ));
        }
      },
    );
  }

  FutureOr<void> _onPickAndUploadImage(_PickAndUploadImage event, Emitter<ChatState> emit) async {
    try {
      // Pick image from gallery
      final pickResult = await _imagePickerService.pickImage(
        source: ImageSource.gallery,
        cropImage: true,
      ).run();

      await pickResult.fold(
        (error) async {
          print('Error: ${error.toString()}');
        },
        (imageFile) async {
          // Start image upload
          emit(state.copyWith(isUploadingImage: true));
          
          // Upload image
          final uploadResult = await _imagesRepository.uploadImage(imageFile).run();
          
          await uploadResult.fold(
            (error) async {
              print('Error: ${error.toString()}');
            },
            (imageUrl) async {
              // Send image message
              add(ChatEvent.sendImageMessage(
                event.senderId,
                event.receiverId,
                imageUrl,
                caption: event.caption,
              ));
            },
          );
        },
      );
    } catch (e) {
      print('Error: ${e.toString()}');
      emit(state.copyWith(
        isUploadingImage: false,
      ));
    }
  }

  FutureOr<void> _onStartRecording(_StartRecording event, Emitter<ChatState> emit) async {
    // If already recording, don't start again
    if (state.isRecording) {
      return;
    }

    try {
      final result = await _audioRecorderService.startRecording().run();
      result.fold(
        (error) {
          print('Error: ${error.toString()}');
          emit(state.copyWith(
          isRecording: false,
        ));
        },
        (path) => emit(state.copyWith(
          processState: ChatProcessState.success(),
          isRecording: true,
        )),
      );
    } catch (e) {
      print('Error: ${e.toString()}');
      emit(state.copyWith(
        isRecording: false,
      ));
    }
  }

  FutureOr<void> _onStopRecording(_StopRecording event, Emitter<ChatState> emit) async {
    try {
      // First emit that recording has stopped and uploading started
      emit(state.copyWith(
        isRecording: false,
        isUploadingAudio: true,
      ));
      
      final result = await _audioRecorderService.stopRecording().run();
      await result.fold(
        (error) async {
          print('Error: ${error.toString()}');
          emit(state.copyWith(
          isUploadingAudio: false,
        ));
        },
        (audioFile) async {
          // Upload audio file
          final uploadResult = await _imagesRepository.uploadImage(audioFile).run();
          await uploadResult.fold(
            (error) async {
              print('Error: ${error.toString()}');
              emit(state.copyWith(
              isUploadingAudio: false,
            ));
            },
            (audioUrl) async {
              // Send audio message
              add(ChatEvent.sendAudioMessage(
                event.senderId,
                event.receiverId,
                audioUrl,
              ));
            },
          );
        },
      );
    } catch (e) {
      print('Error: ${e.toString()}');
      emit(state.copyWith(
        isRecording: false,
        isUploadingAudio: false,
      ));
    }
  }

  FutureOr<void> _onCancelRecording(_CancelRecording event, Emitter<ChatState> emit) async {
    try {
      final result = await _audioRecorderService.cancelRecording().run();
      result.fold(
        (error) => emit(state.copyWith(
          processState: ChatProcessState.error('Failed to cancel recording: ${error.toString()}'),
          isRecording: false,
        )),
        (_) => emit(state.copyWith(
          processState: ChatProcessState.success(),
          isRecording: false,
        )),
      );
    } catch (e) {
      print('Error: ${e.toString()}');
      emit(state.copyWith(
        isRecording: false,
      ));
    }
  }

  FutureOr<void> _onMessagesUpdated(_MessagesUpdated event, Emitter<ChatState> emit) {
    emit(state.copyWith(
      messages: event.messages,
      processState: ChatProcessState.success(),

    ));
    event.onMessagesUpdated();

  }

  FutureOr<void> _onClearMessages(_ClearMessages event, Emitter<ChatState> emit) {
    _messagesSubscription?.cancel();
    emit(const ChatState());
  }

  @override
  Future<void> close() {
    _messagesSubscription?.cancel();
    return super.close();
  }
}
