import 'package:flutter/material.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/src/presentation/profile_details/widgets/block_user_dialog.dart';
import 'package:wesal_ui_system/theme/wesal_theme.dart';
import 'package:wesal_ui_system/typography/text_style.dart';
import 'package:wesal_ui_system/typography/wesal_text.dart';

class ProfileDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  final String userId;
  final String userName;

  const ProfileDetailsAppBar({
    super.key,
    required this.userId,
    required this.userName,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = WesalLocalization.of(context);
    final theme = WesalTheme.of(context);

    return AppBar(
      title: WesalText(
        l10n.profile,
        style: WesalTextStyles.header20Bold,
        textColor: theme.colors.blackColor,
      ),
      backgroundColor: theme.colors.whiteColor,
      actions: [
        PopupMenuButton<String>(
          icon: Icon(Icons.more_vert, color: theme.colors.gray1),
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
    );
  }

  void _showBlockUserDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => BlockUserDialog(
        userId: userId,
        userName: userName,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
