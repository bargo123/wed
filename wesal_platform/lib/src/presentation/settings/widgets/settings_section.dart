import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/src/core/utils/language_preference_manager.dart';
import 'package:wesal/src/presentation/blocked_users/blocked_users_screen.dart';
import 'package:wesal/src/presentation/settings/widgets/language_selection_bottom_sheet.dart';
import 'package:wesal/src/presentation/settings/widgets/settings_section_title.dart';
import 'package:wesal/src/presentation/settings/widgets/settings_tile.dart';

class SettingsSection extends StatefulWidget {
  const SettingsSection({super.key});

  @override
  State<SettingsSection> createState() => _SettingsSectionState();
}

class _SettingsSectionState extends State<SettingsSection> {
  @override
  Widget build(BuildContext context) {
    final l10n = WesalLocalization.of(context);
    return Consumer<LanguagePreferenceManager>(
      builder: (context, languageManager, child) {
        return Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SettingsSectionTitle(WesalLocalization.of(context).app_settings),
            SettingsTile(
              title: WesalLocalization.of(context).change_language,
              onTap: () => _showLanguageBottomSheet(context, languageManager),
              trailing: Text(
                LanguagePreferenceManager.getLanguageDisplayName(
                  languageManager.currentLanguage,
                ),
                style: TextStyle(color: Colors.grey),
              ),
            ),
            // TODO: Add notifications
            // SettingsTile(
            //   title: WesalLocalization.of(context).notifications,
            //   trailing: Icon(Icons.chevron_right),
            // ),
            SettingsTile(
              title: l10n.blocked_users,
              onTap: () => _navigateToBlockedUsers(context),
              trailing: Icon(Icons.chevron_right),
            ),

            SettingsSectionTitle(WesalLocalization.of(context).about),
            // TODO: Add terms and conditions
            // SettingsTile(
            //   title: WesalLocalization.of(context).terms_and_conditions,
            //   trailing: Icon(Icons.chevron_right),
            // ),
            SettingsTile(
              title: WesalLocalization.of(context).privacy_policy,
              trailing: Icon(Icons.chevron_right),
              onTap: () async {
                await privacyUrlLauncher();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> privacyUrlLauncher() async {
       try {
      final Uri privacyUrl = Uri.parse(
        'https://www.termsfeed.com/live/3b6620be-2dfc-4fba-9ecc-1695ecd1eee3',
      );
      
      // Try different launch modes
      bool launched = false;
      
      // First try with platformDefault
      if (await canLaunchUrl(privacyUrl)) {
        try {
          await launchUrl(privacyUrl, mode: LaunchMode.platformDefault);
          launched = true;
        } catch (e) {
          print('Platform default failed: $e');
        }
      }
      
      // If that fails, try externalApplication
      if (!launched) {
        try {
          await launchUrl(privacyUrl, mode: LaunchMode.externalApplication);
          launched = true;
        } catch (e) {
          print('External application failed: $e');
        }
      }
      
      // If that fails, try inAppWebView
      if (!launched) {
        try {
          await launchUrl(privacyUrl, mode: LaunchMode.inAppWebView);
          launched = true;
        } catch (e) {
          print('In-app web view failed: $e');
        }
      }
      
      if (!launched) {
        print('All launch modes failed for URL: $privacyUrl');
      }
    } catch (e) {
      print('Error launching privacy URL: $e');
    }
  }

  Future<void> _showLanguageBottomSheet(
    BuildContext context,
    LanguagePreferenceManager languageManager,
  ) async {
    await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => LanguageSelectionBottomSheet(
        currentLanguage: languageManager.currentLanguage,
        onLanguageSelected: (languageCode) async {
          await languageManager.setLanguage(languageCode);
          // The UI will automatically update due to ChangeNotifierProvider
        },
      ),
    );
  }

  void _navigateToBlockedUsers(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (context) => const BlockedUsersScreen()));
  }
}
