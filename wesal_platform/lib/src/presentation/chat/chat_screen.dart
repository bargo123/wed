import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:preferences/preferences.dart';
import 'package:wesal/core/constants/app_constants.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/src/data/message_model.dart';
import 'package:wesal/src/data/user_info_model.dart';
import 'package:wesal/src/di/di_init.dart';
import 'package:wesal/src/presentation/chat/bloc/chat_bloc.dart';
import 'package:just_audio/just_audio.dart' as just_audio;
import 'package:wesal/src/presentation/chat/widgets/block_user_dialog.dart';
import 'package:wesal/src/presentation/widgets/loading_indecator.dart';
import 'package:wesal_ui_system/wesal_ui_system.dart';

class ChatScreen extends StatefulWidget {
  final UserInfoModel user;
  
  const ChatScreen({
    super.key,
    required this.user,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  bool _hasMessageBeenSent = false;
  late ChatBloc _chatBloc;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _chatBloc = diContainer<ChatBloc>();
    _chatBloc.add(ChatEvent.loadMessages(widget.user.id,(){
      WidgetsBinding.instance.addPostFrameCallback((_) async{
        if (_scrollController.hasClients) {
          _scrollController.animateTo(
            _scrollController.position.maxScrollExtent,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
          );
        }
      });
    
    }));
  }

  @override
  void dispose() {
    _messageController.dispose();
    _chatBloc.add(ChatEvent.clearMessages());
    super.dispose();
  }

  void _addToChatList() {
    if (!_hasMessageBeenSent) {
      _hasMessageBeenSent = true;
    }
  }

  void _sendMessage() {
    final message = _messageController.text.trim();
    if (message.isNotEmpty) {
      // Add to chat list when first message is sent
      _addToChatList();
      
      // Get current user ID
      final currentUserId = diContainer<WesalPreferences>().getValue('uid', '');
      
      // Send message through BLoC
      _chatBloc.add(ChatEvent.sendMessage(
        currentUserId,
        widget.user.id,
        message,
      ));
      
      _messageController.clear();
    }
  }

  void _showBlockUserDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => BlockUserDialog(
        userId: widget.user.id,
        userName: widget.user.name,
        onBlockSuccess: () {
          // Navigate back to chat list after blocking
          Navigator.of(context).pop(); // Close dialog
          Navigator.of(context).pop(); // Go back to chat list
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = WesalTheme.of(context);
    final l10n = WesalLocalization.of(context);
    
    return Scaffold(
      backgroundColor: theme.colors.whiteColor,
      appBar: AppBar(
        title: WesalText(
          widget.user.name,
          style: WesalTextStyles.bold16.copyWith(
            color: theme.colors.whiteColor,
          ),
        ),
        backgroundColor: theme.colors.datingModePrimary,
        foregroundColor: theme.colors.whiteColor,
        elevation: 0,
        actions: [
          PopupMenuButton<String>(
            icon: Icon(Icons.more_vert, color: theme.colors.whiteColor),
            onSelected: (value) {
              if (value == 'block') {
                _showBlockUserDialog(context);
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem<String>(
                value: 'block',
                child: Row(
                  children: [
                    Icon(Icons.block, color: Colors.red),
                    const SizedBox(width: 8),
                    WesalText(
                      l10n.block_user,
                      style: WesalTextStyles.base16.copyWith(
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body:  BlocProvider.value(
            value: _chatBloc,
            child: BlocBuilder<ChatBloc, ChatState>(
              builder: (context, state) {
                return Column(
                  children: [
                    // Chat messages area
                    Expanded(
                      child: state.processState.map(
                        loading: (_) => Center(
                          child: LoadingIndecator(),
                        ),
                        success: (_) => _buildMessagesList(state.messages, theme),
                        error: (error) => Center(
                          child: WesalText(
                            'Error: ${error.message}',
                            style: WesalTextStyles.bold14.copyWith(
                              color: theme.colors.redColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                    // Message input area
                    _buildMessageInput(theme),
                    const SizedBox(height: 10),
                  ],
                );
              },
            ),
          )
        
      
    );
  }

  Widget _buildMessagesList(List<MessageModel> messages, WesalThemeData theme) {
    final l10n = WesalLocalization.of(context);
    if (messages.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Column(
            children: [
              WesalText(
                "",
                textAlign: TextAlign.center,
                style: WesalTextStyles.bold16,
               
              ),
              SizedBox(
                height: 40,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.only(topRight: Radius.circular(72), bottomLeft: Radius.circular(72)),
                      color: theme.colors.datingModeSecondary,
                ),
                child: Padding(
                  padding: const EdgeInsets.only(top: 70, bottom: 70, left: 50, right: 50),
                  child: Column(
                    children: [
                      WesalText(
                        "👋",
                        textAlign: TextAlign.center,
                        style: WesalTextStyles.bold16,
                        fontSize: 50,
                     
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      WesalText(
                        l10n.say_hi_to,
                        textAlign: TextAlign.center,
                        style: WesalTextStyles.bold16,
        
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      WesalText(
                        widget.user.name,
                        textAlign: TextAlign.center,
                        style: WesalTextStyles.header20Bold,
                        textColor: theme.colors.datingModePrimary,
                  
                      ),
                      SizedBox(height: 30),
                      // Structured Conversation Starters - Differentiates from dating apps
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: theme.colors.whiteColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: theme.colors.datingModePrimary.withOpacity(0.3)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.chat_bubble_outline, 
                                  color: theme.colors.datingModePrimary, 
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                WesalText(
                                  l10n.conversation_starters,
                                  style: WesalTextStyles.bold14,
                                  textColor: theme.colors.datingModePrimary,
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            _buildConversationStarter(
                              theme,
                              l10n.what_are_your_hobbies,
                              () => _setQuickReply(l10n.what_are_your_hobbies),
                            ),
                            const SizedBox(height: 8),
                            _buildConversationStarter(
                              theme,
                              l10n.tell_me_about_yourself,
                              () => _setQuickReply(l10n.tell_me_about_yourself),
                            ),
                            const SizedBox(height: 8),
                            _buildConversationStarter(
                              theme,
                              l10n.marriage_goals,
                              () => _setQuickReply(l10n.marriage_goals),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: messages.length,
      controller: _scrollController,
      itemBuilder: (context, index) {
        final message = messages[index];
        return _buildMessageBubble(message, theme);
      },
    );
  }

  Widget _buildMessageBubble(MessageModel message, WesalThemeData theme) {
    // Get current user ID from preferences
    final currentUserId = diContainer<WesalPreferences>().getValue('uid', '');
    final isMe = message.senderId == currentUserId;
    final l10n = WesalLocalization.of(context);
    
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: isMe ? theme.colors.datingModePrimary : theme.colors.datingModeSecondary,
          borderRadius: BorderRadius.circular(20),
        ),
        child: message.messageType.when(
          text: () => WesalText(
            message.message,
            style: WesalTextStyles.secondary14.copyWith(
              color: isMe ? theme.colors.whiteColor : theme.colors.blackColor,
            ),
          ),
          image: () => _buildImageMessage(message, theme, isMe),
          audio: () => _buildAudioMessage(message, theme, isMe),
          video: () => WesalText(
            '🎥 ${l10n.video_message}',
            style: WesalTextStyles.secondary14.copyWith(
              color: isMe ? theme.colors.whiteColor : theme.colors.blackColor,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImageMessage(MessageModel message, WesalThemeData theme, bool isMe) {
    final l10n = WesalLocalization.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (message.imageUrl != null)
          GestureDetector(
            onTap: () => _showImagePreview(message.imageUrl!),
            child: Container(
              constraints: const BoxConstraints(
                maxWidth: 200,
                maxHeight: 200,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isMe ? theme.colors.whiteColor : theme.colors.gray3,
                  width: 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: message.imageUrl != null && 
                       message.imageUrl!.isNotEmpty && 
                       Uri.tryParse(message.imageUrl!)?.hasAbsolutePath == true
                    ? Image.network(
                        message.imageUrl!,
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return Container(
                            height: 200,
                            color: theme.colors.gray5,
                            child: Center(
                              child: CircularProgressIndicator(
                                value: loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                                color: theme.colors.datingModePrimary,
                              ),
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            height: 200,
                            color: theme.colors.gray5,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.error_outline,
                                  color: theme.colors.redColor,
                                  size: 32,
                                ),
                                const SizedBox(height: 8),
                                WesalText(
                                  l10n.failed_to_load_image,
                                  style: WesalTextStyles.secondary14.copyWith(
                                    color: theme.colors.redColor,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      )
                    : Container(
                        height: 200,
                        color: theme.colors.gray5,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.error_outline,
                              color: theme.colors.redColor,
                              size: 32,
                            ),
                            const SizedBox(height: 8),
                            WesalText(
                              l10n.failed_to_load_image,
                              style: WesalTextStyles.secondary14.copyWith(
                                color: theme.colors.redColor,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ),
          ),
        if (message.message.isNotEmpty) ...[
          const SizedBox(height: 8),
          WesalText(
            message.message,
            style: WesalTextStyles.secondary14.copyWith(
              color: isMe ? theme.colors.whiteColor : theme.colors.blackColor,
            ),
          ),
        ],
      ],
    );
  }

  void _showImagePreview(String imageUrl) {
    if (imageUrl.isEmpty || Uri.tryParse(imageUrl)?.hasAbsolutePath != true) {
      return;
    }
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: Colors.black,
        child: Stack(
          children: [
            Center(
              child: InteractiveViewer(
                child: Image.network(
                  imageUrl,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Center(
                      child: Icon(
                        Icons.error_outline,
                        color: Colors.white,
                        size: 64,
                      ),
                    );
                  },
                ),
              ),
            ),
            Positioned(
              top: 40,
              right: 20,
              child: IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(
                  Icons.close,
                  color: Colors.white,
                  size: 32,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMessageInput(WesalThemeData theme) {
    final l10n = WesalLocalization.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colors.whiteColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Column(
        children: [
          // Quick Reply Buttons
          SizedBox(
            height: 40,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                _buildQuickReplyButton(
                  l10n.say_hi,
                  theme,
                  () => _setQuickReply(l10n.say_hi),
                ),
                const SizedBox(width: 8),
                _buildQuickReplyButton(
                  l10n.how_are_you,
                  theme,
                  () => _setQuickReply(l10n.how_are_you),
                ),
                const SizedBox(width: 8),
                _buildQuickReplyButton(
                  l10n.nice_to_meet_you,
                  theme,
                  () => _setQuickReply(l10n.nice_to_meet_you),
                ),
                const SizedBox(width: 8),
                _buildQuickReplyButton(
                  l10n.what_are_you_doing,
                  theme,
                  () => _setQuickReply(l10n.what_are_you_doing),
                ),
                const SizedBox(width: 8),
                _buildQuickReplyButton(
                  l10n.how_was_your_day,
                  theme,
                  () => _setQuickReply(l10n.how_was_your_day),
                ),
                const SizedBox(width: 8),
                _buildQuickReplyButton(
                  l10n.good_morning,
                  theme,
                  () => _setQuickReply(l10n.good_morning),
                ),
                const SizedBox(width: 8),
                _buildQuickReplyButton(
                  l10n.good_evening,
                  theme,
                  () => _setQuickReply(l10n.good_evening),
                ),
                const SizedBox(width: 8),
                _buildQuickReplyButton(
                  l10n.have_a_great_day,
                  theme,
                  () => _setQuickReply(l10n.have_a_great_day),
                ),
                const SizedBox(width: 8),
                _buildQuickReplyButton(
                  l10n.what_are_your_hobbies,
                  theme,
                  () => _setQuickReply(l10n.what_are_your_hobbies),
                ),
                const SizedBox(width: 8),
                _buildQuickReplyButton(
                  l10n.tell_me_about_yourself,
                  theme,
                  () => _setQuickReply(l10n.tell_me_about_yourself),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // Recording Indicator
          BlocBuilder<ChatBloc, ChatState>(
            builder: (context, state) {
              if (state.isRecording) {
                return _buildRecordingIndicator(theme);
              }
              if (state.isUploadingAudio) {
                return _buildUploadingIndicator(theme, isAudio: true);
              }
              if (state.isUploadingImage) {
                return _buildUploadingIndicator(theme, isAudio: false);
              }
              return const SizedBox.shrink();
            },
          ),
          // Message Input
          Row(
            children: [
              // Image picker button
              GestureDetector(
                onTap: _pickAndSendImage,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: theme.colors.gray5,
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Icon(
                    Icons.image_outlined,
                    color: theme.colors.datingModePrimary,
                    size: 24,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Audio recording button
              BlocBuilder<ChatBloc, ChatState>(
                builder: (context, state) {
                  return GestureDetector(
                    onTap: () {
                      if (state.isRecording) {
                        _stopRecording();
                      } else {
                        _startRecording();
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: state.isRecording 
                            ? theme.colors.redColor.withOpacity(0.2)
                            : theme.colors.gray5,
                        borderRadius: BorderRadius.circular(24),
                        border: state.isRecording 
                            ? Border.all(color: theme.colors.redColor, width: 2)
                            : null,
                      ),
                      child: Icon(
                        state.isRecording ? Icons.stop : Icons.mic,
                        color: state.isRecording 
                            ? theme.colors.redColor
                            : theme.colors.datingModePrimary,
                        size: 24,
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _messageController,
                  style: WesalTextStyles.secondary14.copyWith(
                    color: theme.colors.blackColor,
                  ),
                  decoration: InputDecoration(
                    hintText: l10n.type_a_message,
                    hintStyle: WesalTextStyles.secondary14.copyWith(
                      color: theme.colors.gray3,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(color: theme.colors.gray5),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(color: theme.colors.gray5),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: BorderSide(color: theme.colors.datingModePrimary),
                    ),
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                  onSubmitted: (_) => _sendMessage(),
                ),
              ),
              const SizedBox(width: 8),
              FloatingActionButton(
                onPressed: _sendMessage,
                mini: true,
                backgroundColor: theme.colors.datingModePrimary,
                child: Icon(
                  Icons.send,
                  color: theme.colors.whiteColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickReplyButton(String text, WesalThemeData theme, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: theme.colors.datingModePrimary),
          borderRadius: BorderRadius.circular(20),
        ),
        child: WesalText(
          text,
          style: WesalTextStyles.secondary14.copyWith(
            color: theme.colors.datingModePrimary,
          ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }

  Widget _buildConversationStarter(WesalThemeData theme, String text, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: theme.colors.datingModePrimary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: theme.colors.datingModePrimary.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Expanded(
              child: WesalText(
                text,
                style: WesalTextStyles.secondary14,
                textColor: theme.colors.datingModePrimary,
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 14,
              color: theme.colors.datingModePrimary,
            ),
          ],
        ),
      ),
    );
  }

  void _setQuickReply(String text) {
    _messageController.text = text;
  }

  void _pickAndSendImage() {
    // Get current user ID from preferences
    final currentUserId = diContainer<WesalPreferences>().getValue(AppConstants.uid, '');
    
    _addToChatList();
    
    _chatBloc.add(ChatEvent.pickAndUploadImage(
      currentUserId,        
      widget.user.id,     
      caption: _messageController.text.trim().isNotEmpty 
          ? _messageController.text.trim() 
          : null,
    ));
    
    _messageController.clear();
  }

  Widget _buildAudioMessage(MessageModel message, WesalThemeData theme, bool isMe) {
    return _AudioPlayerWidget(
      audioUrl: message.audioUrl!,
      isMe: isMe,
      theme: theme,
    );
  }

  void _startRecording() {
    _chatBloc.add(ChatEvent.startRecording());
  }

  void _stopRecording() {
    final currentUserId = diContainer<WesalPreferences>().getValue(AppConstants.uid, '');
    _chatBloc.add(ChatEvent.stopRecording(currentUserId, widget.user.id));
  }

  void _cancelRecording() {
    _chatBloc.add(ChatEvent.cancelRecording());
  }


  Widget _buildRecordingIndicator(WesalThemeData theme) {
    final l10n = WesalLocalization.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: theme.colors.redColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colors.redColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Animated recording dot
          TweenAnimationBuilder<double>(
            duration: const Duration(milliseconds: 1000),
            tween: Tween(begin: 0.0, end: 1.0),
            builder: (context, value, child) {
              return Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  color: theme.colors.redColor,
                  shape: BoxShape.circle,
                ),
                child: AnimatedOpacity(
                  opacity: value,
                  duration: const Duration(milliseconds: 500),
                  child: Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: theme.colors.redColor,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              );
            },
            onEnd: () {
              // Restart animation
              if (mounted) {
                setState(() {});
              }
            },
          ),
          const SizedBox(width: 12),
          // Recording text
          WesalText(
            l10n.recording,
            style: WesalTextStyles.secondary14.copyWith(
              color: theme.colors.redColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(width: 8),
          // Cancel button
          GestureDetector(
            onTap: _cancelRecording,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: theme.colors.redColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: WesalText(
                l10n.cancel,
                style: WesalTextStyles.secondary14.copyWith(
                  color: theme.colors.redColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadingIndicator(WesalThemeData theme, {bool isAudio = true}) {
    final l10n = WesalLocalization.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: theme.colors.datingModePrimary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.colors.datingModePrimary.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Animated uploading spinner
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              valueColor: AlwaysStoppedAnimation<Color>(theme.colors.datingModePrimary),
            ),
          ),
          const SizedBox(width: 12),
          // Uploading text
          WesalText(
            isAudio ? l10n.uploading_audio : l10n.uploading_image,
            style: WesalTextStyles.secondary14.copyWith(
              color: theme.colors.datingModePrimary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _AudioPlayerWidget extends StatefulWidget {
  final String audioUrl;
  final bool isMe;
  final WesalThemeData theme;

  const _AudioPlayerWidget({
    required this.audioUrl,
    required this.isMe,
    required this.theme,
  });

  @override
  State<_AudioPlayerWidget> createState() => _AudioPlayerWidgetState();
}

class _AudioPlayerWidgetState extends State<_AudioPlayerWidget> {
  final just_audio.AudioPlayer _audioPlayer = just_audio.AudioPlayer();
  bool _isPlaying = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _audioPlayer.playerStateStream.listen((state) {
      if (mounted) {
        setState(() {
          _isPlaying = state.playing;
          _isLoading = state.processingState == just_audio.ProcessingState.loading;
        });

        if (state.processingState == just_audio.ProcessingState.completed) {
          setState(() {
            _isPlaying = false;
          });
          _audioPlayer.stop();
        }
      }
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  Future<void> _togglePlayPause() async {
    if (_isLoading) return; // Prevent multiple taps while loading

    setState(() {
      _isLoading = true;
    });

    try {
      if (_isPlaying) {
        await _audioPlayer.pause();
      } else {
        await _audioPlayer.setUrl(widget.audioUrl);
        await _audioPlayer.play();
      }
    } catch (e) {
      print('Error playing audio: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = WesalLocalization.of(context);
    return GestureDetector(
      onTap: _togglePlayPause,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: widget.isMe 
              ? widget.theme.colors.whiteColor.withOpacity(0.2) 
              : widget.theme.colors.blackColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_isLoading)
              SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: widget.isMe 
                      ? widget.theme.colors.whiteColor 
                      : widget.theme.colors.blackColor,
                ),
              )
            else
              Icon(
                _isPlaying ? Icons.pause : Icons.play_arrow,
                color: widget.isMe 
                    ? widget.theme.colors.whiteColor 
                    : widget.theme.colors.blackColor,
                size: 24,
              ),
            const SizedBox(width: 8),
            WesalText(
              _isPlaying ? l10n.playing : l10n.audio_message,
              style: WesalTextStyles.secondary14.copyWith(
                color: widget.isMe 
                    ? widget.theme.colors.whiteColor 
                    : widget.theme.colors.blackColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}



