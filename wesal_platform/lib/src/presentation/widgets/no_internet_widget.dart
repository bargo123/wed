import 'package:flutter/material.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal_ui_system/components/wesal_button.dart';
import 'package:wesal_ui_system/theme/wesal_theme.dart';
import 'package:wesal_ui_system/typography/text_style.dart';
import 'package:wesal_ui_system/typography/wesal_text.dart';

class NoInternetWidget extends StatelessWidget {
  final VoidCallback? onRetry;
  final String? customMessage;
  
  const NoInternetWidget({
    super.key,
    this.onRetry,
    this.customMessage,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = WesalLocalization.of(context);
    final theme = WesalTheme.of(context);
    
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.wifi_off,
            size: 80,
            color: theme.colors.gray3,
          ),
          const SizedBox(height: 24),
          WesalText(
            l10n.no_internet_connection,
            style: WesalTextStyles.header20Bold,
            textColor: theme.colors.blackColor,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 12),
          WesalText(
            customMessage ?? l10n.check_internet_connection,
            style: WesalTextStyles.secondary14,
            textColor: theme.colors.gray3,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 32),
          if (onRetry != null)
            WesalButton(
              buttonLabel: l10n.retry,
              buttonCallBack: onRetry!,
              buttonColor: theme.colors.datingModePrimary,
            ),
        ],
      ),
    );
  }
}






























