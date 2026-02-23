import 'package:flutter/material.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal_ui_system/wesal_ui_system.dart';

class LanguageSelectionBottomSheet extends StatelessWidget {
  final String currentLanguage;
  final Function(String) onLanguageSelected;

  const LanguageSelectionBottomSheet({
    super.key,
    required this.currentLanguage,
    required this.onLanguageSelected,
  });

  @override
  Widget build(BuildContext context) {
    final theme = WesalTheme.of(context);
    final l10n = WesalLocalization.of(context);

    return Container(
      decoration: BoxDecoration(
        color: theme.colors.whiteColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: theme.colors.gray5,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          
          // Title
          Padding(
            padding: const EdgeInsets.all(20),
            child: WesalText(
              l10n.change_language,
              style: WesalTextStyles.subheader18SemiBold,
              textColor: theme.colors.blackColor,
            ),
          ),
          
          // Language options
          _buildLanguageOption(
            context,
            theme,
            l10n.english,
            'en',
            Icons.language,
          ),
          _buildLanguageOption(
            context,
            theme,
            l10n.arabic,
            'ar',
            Icons.language,
          ),
          
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildLanguageOption(
    BuildContext context,
    WesalThemeData theme,
    String languageName,
    String languageCode,
    IconData icon,
  ) {
    final isSelected = currentLanguage == languageCode;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      child: Material(
        borderRadius: BorderRadius.circular(12),
        color: isSelected ? theme.colors.appPrimaryColor.withOpacity(0.1) : theme.colors.whiteColor,
        child: InkWell(
          onTap: () {
            Navigator.of(context).pop();
            onLanguageSelected(languageCode);
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? theme.colors.appPrimaryColor : theme.colors.gray5,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  color: isSelected ? theme.colors.appPrimaryColor : theme.colors.gray3,
                  size: 24,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: WesalText(
                    languageName,
                    style: WesalTextStyles.base16.copyWith(
                      color: isSelected ? theme.colors.appPrimaryColor : theme.colors.blackColor,
                    ),
                  ),
                ),
                if (isSelected)
                  Icon(
                    Icons.check_circle,
                    color: theme.colors.appPrimaryColor,
                    size: 24,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
