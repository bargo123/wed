import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal_ui_system/wesal_ui_system.dart';

class TermsAndPrivacy extends StatelessWidget {
  const TermsAndPrivacy({super.key});

  void _handleTermsTap() async {
    try {
      final Uri termsUrl = Uri.parse('https://flutter.dev');
      
      // Try different launch modes
      bool launched = false;
      
      // First try with platformDefault
      if (await canLaunchUrl(termsUrl)) {
        try {
          await launchUrl(termsUrl, mode: LaunchMode.platformDefault);
          launched = true;
        } catch (e) {
          print('Platform default failed: $e');
        }
      }
      
      // If that fails, try externalApplication
      if (!launched) {
        try {
          await launchUrl(termsUrl, mode: LaunchMode.externalApplication);
          launched = true;
        } catch (e) {
          print('External application failed: $e');
        }
      }
      
      // If that fails, try inAppWebView
      if (!launched) {
        try {
          await launchUrl(termsUrl, mode: LaunchMode.inAppWebView);
          launched = true;
        } catch (e) {
          print('In-app web view failed: $e');
        }
      }
      
      if (!launched) {
        print('All launch modes failed for URL: $termsUrl');
      }
    } catch (e) {
      print('Error launching terms URL: $e');
    }
  }

  void _handlePrivacyTap() async {
    try {
      final Uri privacyUrl = Uri.parse('https://www.termsfeed.com/live/3b6620be-2dfc-4fba-9ecc-1695ecd1eee3');
      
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

  @override
  Widget build(BuildContext context) {
    final theme = WesalTheme.of(context);
    final localization = WesalLocalization.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        WesalText(
          localization.signup_agreement,
          textColor: theme.colors.gray2,
          style: WesalTextStyles.smallText12,
        ),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            children: [
              TextSpan(
                text: localization.terms_of_service,
                style: TextStyle(
                  color: theme.colors.blackColor,
                  decoration: TextDecoration.underline,
                ),
                recognizer: TapGestureRecognizer()..onTap = _handleTermsTap,
              ),
              TextSpan(
                text: ' ${localization.and_word} ',
                style: TextStyle(color: theme.colors.gray2),
              ),
              TextSpan(
                text: localization.privacy_policy,
                style: TextStyle(
                  color: theme.colors.blackColor,
                  decoration: TextDecoration.underline,
                ),
                recognizer: TapGestureRecognizer()..onTap = _handlePrivacyTap,
              ),
            ],
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }
}
