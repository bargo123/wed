import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:wesal/src/data/user_info_model.dart';
import 'package:wesal/src/domain/usecase/get_all_chats_use_case.dart';
import 'package:wesal/src/domain/usecase/delete_chat_use_case.dart';

part 'chat_list_event.dart';
part 'chat_list_state.dart';
part 'chat_list_bloc.freezed.dart';


class ChatListBloc extends Bloc<ChatListEvent, ChatListState> {
  final GetAllChatsUseCase _getAllChatsUseCase;
  final DeleteChatUseCase _deleteChatUseCase;
  
  ChatListBloc({
    required GetAllChatsUseCase getAllChatsUseCase,
    required DeleteChatUseCase deleteChatUseCase,
  }) : _getAllChatsUseCase = getAllChatsUseCase,
       _deleteChatUseCase = deleteChatUseCase,
       super(const ChatListState()) {
    // Register your event handlers here
    on<_LoadExistingChats>(_onLoadExistingChats);
    on<_LoadChats>(_onLoadChats);
    on<_DeleteChat>(_onDeleteChat);
    
    // Load existing chats when bloc is created
    add(const ChatListEvent.loadExistingChats());
  }
   StreamSubscription<Map<String, UserInfoModel>>? _chatsSubscription;

  // Add your event handler methods here


  FutureOr<void> _onLoadExistingChats(_LoadExistingChats event, Emitter<ChatListState> emit) async{
    emit(state.copyWith(processState: ChatListProcessState.loading()));
    
    final result = await _getAllChatsUseCase().run();
    result.fold(
      (l) => emit(state.copyWith(processState: ChatListProcessState.error(l.toString()))),
      (r) {
        _chatsSubscription?.cancel();
        _chatsSubscription = r.listen((data) {
          add(ChatListEvent.loadChats(data));
        });
      }
    );
  }

  FutureOr<void> _onLoadChats(_LoadChats event, Emitter<ChatListState> emit) async{
    emit(state.copyWith(
      chats: event.chats,
      processState: event.chats.isEmpty 
          ? ChatListProcessState.empty() 
          : ChatListProcessState.success(),
    ));
  }

  FutureOr<void> _onDeleteChat(_DeleteChat event, Emitter<ChatListState> emit) async {
    final result = await _deleteChatUseCase(event.chatUserId).run();
    result.fold(
      (exception) => emit(state.copyWith(
        processState: ChatListProcessState.error(exception.toString()),
      )),
      (unit) {
        // Chat deleted successfully, the stream will automatically update
        // when Firestore detects the change
      },
    );
  }
  @override
  Future<void> close() {
    _chatsSubscription?.cancel();
    return super.close();
  }
}