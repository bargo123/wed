import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wesal/core/utils/avatar_selector.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/src/data/user_info_model.dart';
import 'package:wesal/src/di/di_init.dart';
import 'package:wesal/src/presentation/chat_list/bloc/chat_list_bloc.dart';
import 'package:wesal/src/presentation/navigation/routes_constants.dart';
import 'package:wesal/src/presentation/widgets/loading_indecator.dart';
import 'package:wesal_ui_system/wesal_ui_system.dart';

class ChatListScreen extends StatefulWidget {
  const ChatListScreen({super.key});

  @override
  State<ChatListScreen> createState() => _ChatListScreenState();
}

class _ChatListScreenState extends State<ChatListScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context); // Required for AutomaticKeepAliveClientMixin
    final theme = WesalTheme.of(context);

    return BlocProvider(
      create: (context) =>
          diContainer<ChatListBloc>()..add(ChatListEvent.loadExistingChats()),
      child: BlocBuilder<ChatListBloc, ChatListState>(
        builder: (context, state) {
          return Scaffold(
            backgroundColor: theme.colors.whiteColor,
            body: state.processState.map(
              loading: (_) => const Center(child: LoadingIndecator()),
              success: (_) => _buildChatList(context, state.chats),
              empty: (_) => _buildEmptyState(context),
              error: (error) => Center(child: Text(error.message)),
            ),
          );
        },
      ),
    );
  }

  Widget _buildChatList(
    BuildContext context,
    Map<String, UserInfoModel> chats,
  ) {
    final chatEntries = chats.entries.toList();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: chatEntries.length,
      itemBuilder: (context, index) {
        final entry = chatEntries[index];
        final lastMessage = entry.key;
        final user = entry.value;
        return _buildChatItem(context, user, lastMessage);
      },
    );
  }

  Widget _buildChatItem(
    BuildContext context,
    UserInfoModel user,
    String lastMessage,
  ) {
    final theme = WesalTheme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: () {
          Navigator.of(
            context,
          ).pushNamed(RoutesConstants.chatScreen, arguments: user);
        },
        onLongPress: () {
          final chatListBloc = context.read<ChatListBloc>();
          _showDeleteChatBottomSheet(context, user, chatListBloc);
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: theme.colors.whiteColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: theme.colors.gray5, width: 1),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: WesalUserAvatarProvider(
                      userAvatar: AvatarSelector.getAvatarByName(user.avatar),
                      userImage: user.mainImage,
                    ).getImageProvider(),
                  ),
                  // Online status indicator
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      width: 16,
                      height: 16,
                      decoration: BoxDecoration(
                        color: user.isOnline ? Colors.green : Colors.grey,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: theme.colors.whiteColor,
                          width: 2,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: WesalText(
                            user.name,
                            style: WesalTextStyles.bold16.copyWith(
                              color: theme.colors.blackColor,
                            ),
                          ),
                        ),
                        if (user.isOnline)
                          WesalText(
                            'Online',
                            style: WesalTextStyles.smallText12.copyWith(
                              color: Colors.green,
                              fontWeight: FontWeight.w500,
                            ),
                          )
                        else if (user.lastSeen != null)
                          WesalText(
                            _formatLastSeen(user.lastSeen!, WesalLocalization.of(context)),
                            style: WesalTextStyles.smallText12.copyWith(
                              color: theme.colors.gray3,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    WesalText(
                      lastMessage.isNotEmpty
                          ? lastMessage
                          : 'Tap to start chatting',
                      style: WesalTextStyles.secondary14.copyWith(
                        color: theme.colors.gray3,
                      ),
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: theme.colors.gray3, size: 20),
            ],
          ),
        ),
      ),
    );
  }

  String _formatLastSeen(DateTime lastSeen, WesalLocalization l10n) {
    final now = DateTime.now();
    final difference = now.difference(lastSeen);

    if (difference.inMinutes < 1) {
      return l10n.just_now;
    } else if (difference.inMinutes < 60) {
      return l10n.minutes_ago(difference.inMinutes);
    } else if (difference.inHours < 24) {
      return l10n.hours_ago(difference.inHours);
    } else if (difference.inDays < 7) {
      return l10n.days_ago(difference.inDays);
    } else {
      return '${lastSeen.day}/${lastSeen.month}/${lastSeen.year}';
    }
  }

  Widget _buildEmptyState(BuildContext context) {
    final l10n = WesalLocalization.of(context);
    final theme = WesalTheme.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.chat_bubble_outline, size: 64, color: theme.colors.gray3),
          const SizedBox(height: 16),
          WesalText(
            l10n.no_chats_yet,
            style: WesalTextStyles.bold16.copyWith(color: theme.colors.gray3),
          ),
          const SizedBox(height: 8),
          WesalText(
            l10n.start_conversation_with_matches,
            style: WesalTextStyles.secondary14.copyWith(
              color: theme.colors.gray3,
            ),
          ),
        ],
      ),
    );
  }

  void _showDeleteChatBottomSheet(BuildContext context, UserInfoModel user, ChatListBloc chatListBloc) {
    final theme = WesalTheme.of(context);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: theme.colors.whiteColor,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle bar
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: theme.colors.gray5,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 20),

                // Delete icon
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.delete_outline,
                    color: Colors.red,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 16),

                // Title
                WesalText(
                  'Delete Chat',
                  style: WesalTextStyles.subheader18SemiBold.copyWith(
                    color: theme.colors.blackColor,
                  ),
                ),
                const SizedBox(height: 8),

                // Description
                WesalText(
                  'Are you sure you want to delete this chat with ${user.name}? This action cannot be undone.',
                  style: WesalTextStyles.secondary14.copyWith(
                    color: theme.colors.gray3,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // Action buttons
                Row(
                  children: [
                    Expanded(
                      child: WesalButton(
                        buttonLabel: 'Cancel',
                        buttonCallBack: () => Navigator.of(context).pop(),
                        buttonColor: theme.colors.gray5,
                        labelColor: theme.colors.blackColor,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: WesalButton(
                        buttonLabel: 'Delete',
                        buttonCallBack: () {
                          Navigator.of(context).pop();
                          chatListBloc.add(ChatListEvent.deleteChat(user.id));
                        },
                        buttonColor: theme.colors.redColor,
                        labelColor: theme.colors.whiteColor, 
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

}
