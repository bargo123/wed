import 'package:flutter/material.dart';
import 'package:wesal/core/utils/age_calculater.dart';
import 'package:wesal/core/utils/avatar_selector.dart';
import 'package:wesal/src/data/user_info_model.dart';
import 'package:wesal/src/presentation/likes/widgets/action_button.dart';
import 'package:wesal_ui_system/components/user_container.dart';
import 'package:wesal_ui_system/theme/wesal_theme.dart';

class ProfileCard extends StatelessWidget {
  final UserInfoModel user;
  final bool iLikedBack;
  final VoidCallback onTap;
  final VoidCallback onLikeBack;
  final VoidCallback onChat;
  final VoidCallback onRemove;

  const ProfileCard({
    super.key,
    required this.user,
    required this.iLikedBack,
    required this.onTap,
    required this.onLikeBack,
    required this.onChat,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final theme = WesalTheme.of(context);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
          // Optional: Add border or background color for mutual likes
          border: iLikedBack
              ? Border.all(color: theme.colors.appPrimaryColor, width: 2)
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image at the top with mutual like indicator
            Stack(
              children: [
                SizedBox(
                  height: 230,
                  child: UsersContainer(
                    needPadding: false,
                    userAge: AgeCalculater.calculateAge(user.age),
                    userAvatar: AvatarSelector.getAvatarByName(user.avatar),
                    userImage: user.mainImage,
                    userName: user.name,
                  ),
                ),
                // Show mutual like indicator
             
              ],
            ),
            Spacer(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ActionButton(
                  icon: Icons.close,
                  color: theme.colors.blackColor,
                  onTap: onRemove,
                ),
                ActionButton(
                  icon: iLikedBack ? Icons.chat : Icons.done,
                  color: iLikedBack ? Colors.black : Colors.black,
                  onTap: iLikedBack ? onChat : onLikeBack,
                ),
              ],
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }
}

