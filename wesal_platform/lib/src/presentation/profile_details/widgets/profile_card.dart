import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:like_button/like_button.dart';
import 'package:wesal/core/utils/age_calculater.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/src/data/user_details_info_model.dart';
import 'package:wesal/src/presentation/profile_details/bloc/profile_details_bloc.dart';
import 'package:wesal/src/presentation/profile_details/widgets/profile_avatar.dart';
import 'package:wesal/src/presentation/profile_details/widgets/profile_info_row.dart';
import 'package:wesal_ui_system/theme/wesal_theme.dart';
import 'package:wesal_ui_system/theme/wesal_theme_data.dart';
import 'package:wesal_ui_system/typography/text_style.dart';
import 'package:wesal_ui_system/typography/wesal_text.dart';

class ProfileCard extends StatelessWidget {
  const ProfileCard({
    super.key,
    required this.user,
    required this.isLiked,
    required this.id,
  });
  final UserDetailsInfoModel? user; // Replace with your User model type
  final bool isLiked;
  final String id;

  @override
  Widget build(BuildContext context) {
    final theme = WesalTheme.of(context);

    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: theme.colors.datingModePrimary,
        boxShadow: [
          BoxShadow(
            color: theme.colors.gray3.withValues(alpha: 0.5),
            spreadRadius: 2,
            blurRadius: 7,
            offset: const Offset(0, 3),
          ),
        ],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          ProfileAvatar(user: user),
          const SizedBox(height: 16),
          _buildNameAndAge(theme),
          const SizedBox(height: 8),
          _buildInfoRow(theme, context),
        ],
      ),
    );
  }

  Widget _buildNameAndAge(WesalThemeData theme) {
    return WesalText(
      '${user?.name ?? ''}, ${AgeCalculater.calculateAge(user?.dateOfBirth ?? "")}',
      style: WesalTextStyles.header20Bold,
      textColor: theme.colors.blackColor,
    );
  }

  Widget _buildInfoRow(WesalThemeData theme, BuildContext context) {
    final l10n = WesalLocalization.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ProfileInfoRow(
          occupation: user?.accubation ?? l10n.not_specified,
          education: user?.education ?? l10n.not_specified,
        ),
        _buildLikeButton(theme, context, id),
      ],
    );
  }

  Widget _buildLikeButton(
    WesalThemeData theme,
    BuildContext context,
    String id,
  ) {
    return LikeButton(
      onTap: (liked) async {
        context.read<ProfileDetailsBloc>().add(
          ProfileDetailsEvent.likeUser(id,(){}),
        );
        return !liked; // optimistic toggle; stream will correct if needed
      },
      size: 60,
      isLiked: isLiked,
      likeBuilder: (isLiked) => Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: theme.colors.datingModeThirdColor,
        ),

        child: Icon(
          Icons.favorite,
          color: isLiked ? theme.colors.datingModePrimary : theme.colors.red3,
          size: 40,
        ),
      ),
    );
  }
}
