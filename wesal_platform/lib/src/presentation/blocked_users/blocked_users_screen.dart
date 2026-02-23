import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wesal/core/utils/age_calculater.dart';
import 'package:wesal/core/utils/avatar_selector.dart';
import 'package:wesal/src/data/user_info_model.dart';
import 'package:wesal/src/di/di_init.dart';
import 'package:wesal/src/presentation/blocked_users/bloc/blocked_users_bloc.dart';
import 'package:wesal/src/presentation/home/bloc/home_bloc.dart';
import 'package:wesal/src/presentation/widgets/loading_indecator.dart';
import 'package:wesal_ui_system/wesal_ui_system.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';

class BlockedUsersScreen extends StatelessWidget {
  const BlockedUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = WesalTheme.of(context);
    final l10n = WesalLocalization.of(context);

    return BlocProvider(
      create: (context) => diContainer<BlockedUsersBloc>()
        ..add(const BlockedUsersEvent.loadBlockedUsers()),
      child: Scaffold(
        backgroundColor: theme.colors.whiteColor,
        appBar: AppBar(
          title: WesalText(
            l10n.blocked_users,
            style: WesalTextStyles.header20Bold,
            textColor: theme.colors.blackColor,
          ),
          backgroundColor: theme.colors.whiteColor,
          elevation: 0,
        ),
        body: BlocBuilder<BlockedUsersBloc, BlockedUsersState>(
          builder: (context, state) {
            return state.processState.map(
              loading: (_) => const Center(child: LoadingIndecator()),
              success: (_) => _buildBlockedUsersList(context, state.blockedUsers, theme, l10n),
              empty: (_) => _buildEmptyState(context, theme),
              error: (error) => _buildErrorState(context, error.message, theme),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBlockedUsersList(BuildContext context, List<UserInfoModel> blockedUsers, WesalThemeData theme, WesalLocalization l10n) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: blockedUsers.length,
      itemBuilder: (context, index) {
        final user = blockedUsers[index];
        return _buildBlockedUserItem(context, user, theme, l10n);
      },
    );
  }

  Widget _buildBlockedUserItem(BuildContext context, UserInfoModel user, WesalThemeData theme, WesalLocalization l10n) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 25,
              backgroundImage: 
                 WesalUserAvatar(userImage: user.mainImage,userAvatar: AvatarSelector.getAvatarByName(user.avatar),).imageProvider,
              // child: user.avatar.isEmpty 
              //     ? Icon(Icons.person, color: theme.colors.gray3)
              //     : null,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WesalText(
                    user.name,
                    style: WesalTextStyles.bold14.copyWith(
                      color: theme.colors.blackColor,
                    ),
                  ),
                  const SizedBox(height: 4),
                  WesalText(
                    'Age: ${AgeCalculater.calculateAge(user.age)}',
                    style: WesalTextStyles.smallText12.copyWith(
                      color: theme.colors.gray3,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 130,
              height: 36,
              child: WesalButton(
                buttonLabel: l10n.unblock,
                buttonCallBack: () => _showUnblockDialog(context, user),
                buttonColor: Colors.red,
                labelColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, WesalThemeData theme) {
    final l10n = WesalLocalization.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.block,
            size: 64,
            color: theme.colors.gray3,
          ),
          const SizedBox(height: 16),
          WesalText(
            l10n.no_blocked_users,
            style: WesalTextStyles.header20Bold.copyWith(
              color: theme.colors.blackColor,
            ),
          ),
          const SizedBox(height: 8),
          WesalText(
            'You haven\'t blocked any users yet',
            style: WesalTextStyles.base16.copyWith(
              color: theme.colors.gray3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState(BuildContext context, String error, WesalThemeData theme) {
    final l10n = WesalLocalization.of(context);
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: theme.colors.red3,
          ),
          const SizedBox(height: 16),
          WesalText(
            l10n.error_loading_blocked_users,
            style: WesalTextStyles.header20Bold.copyWith(
              color: theme.colors.blackColor,
            ),
          ),
          const SizedBox(height: 8),
          WesalText(
            error,
            style: WesalTextStyles.base16.copyWith(
              color: theme.colors.gray3,
            ),
          ),
          const SizedBox(height: 16),
          WesalButton(
            buttonLabel: l10n.retry,
            buttonCallBack: () {
              context.read<BlockedUsersBloc>().add(const BlockedUsersEvent.loadBlockedUsers());
            },
            buttonColor: theme.colors.appPrimaryColor,
            labelColor: Colors.white,
          ),
        ],
      ),
    );
  }

  void _showUnblockDialog(BuildContext context, UserInfoModel user) {
    final theme = WesalTheme.of(context);
    final l10n = WesalLocalization.of(context);
    final bloc = context.read<BlockedUsersBloc>();
    
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: WesalText(
          l10n.unblock_user,
          style: WesalTextStyles.subheader18SemiBold,
          textColor: theme.colors.blackColor,
        ),
        content: WesalText(
          'Are you sure you want to unblock ${user.name}? They will be able to see you again and you can match with them.',
          style: WesalTextStyles.base16,
          textColor: theme.colors.blackColor,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
                  child: WesalText(
                    l10n.cancel,
                    style: WesalTextStyles.base16.copyWith(
                      color: theme.colors.gray3,
                    ),
                  ),
          ),
          ElevatedButton(
            onPressed: () {
              bloc.add(BlockedUsersEvent.unblockUser(user.id));
              
              // Refresh home page to show the unblocked user
              try {
                final homeBloc = diContainer<HomeBloc>();
                homeBloc.add(const HomeEvent.refreshBlockedUsers());
              } catch (e) {
                print('Could not refresh home page: $e');
              }
              
              // Refresh blocked users list
              bloc.add(const BlockedUsersEvent.refreshBlockedUsers());
              
              Navigator.of(dialogContext).pop();
              _showSuccessSnackBar(context, '${user.name} has been unblocked');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              foregroundColor: Colors.white,
            ),
                  child: WesalText(
                    l10n.unblock,
                    style: WesalTextStyles.base16.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  void _showSuccessSnackBar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }
}
