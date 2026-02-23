import 'package:flutter/material.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal_ui_system/theme/wesal_theme.dart';
import 'package:wesal_ui_system/typography/text_style.dart';
import 'package:wesal_ui_system/typography/wesal_text.dart';

class AppSubtitle extends StatelessWidget {
  const AppSubtitle({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = WesalTheme.of(context);
    final localization = WesalLocalization.of(context);

    return Column(
      children: [
        const SizedBox(height: 8),
        WesalText(
          localization.app_subtitle,
          textAlign: TextAlign.center,
          textColor: theme.colors.gray2,
          style: WesalTextStyles.secondary14,
        ),
        const SizedBox(height: 16),
        WesalText(
          localization.marriage_focused_description,
          textAlign: TextAlign.center,
          textColor: theme.colors.gray3,
          style: WesalTextStyles.smallText12,
        ),
      ],
    );
  }
}
