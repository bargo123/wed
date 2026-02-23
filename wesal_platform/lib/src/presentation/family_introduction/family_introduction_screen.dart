import 'package:flutter/material.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal_ui_system/wesal_ui_system.dart';

/// Family Introduction Screen
/// This unique feature differentiates the app from dating apps by allowing
/// family involvement in the marriage preparation process, which is essential
/// in Islamic marriage traditions
class FamilyIntroductionScreen extends StatelessWidget {
  const FamilyIntroductionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = WesalLocalization.of(context);
    final theme = WesalTheme.of(context);

    return Scaffold(
      backgroundColor: theme.colors.whiteColor,
      appBar: AppBar(
        title: WesalText(
          l10n.family_introduction,
          textColor: theme.colors.datingModePrimary,
          style: WesalTextStyles.header20Bold,
        ),
        backgroundColor: theme.colors.whiteColor,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header Section
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  theme.colors.datingModePrimary,
                  theme.colors.datingModePrimary.withOpacity(0.8),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.family_restroom,
                      color: theme.colors.whiteColor,
                      size: 32,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: WesalText(
                        l10n.family_introduction,
                        style: WesalTextStyles.header20Bold.copyWith(
                          color: theme.colors.whiteColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                WesalText(
                  l10n.family_introduction_description,
                  style: WesalTextStyles.secondary14.copyWith(
                    color: theme.colors.whiteColor.withOpacity(0.95),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Features Section
          _buildFeatureCard(
            theme,
            Icons.people_outline,
            l10n.family_involvement_title,
            l10n.family_involvement_description,
          ),
          const SizedBox(height: 16),
          _buildFeatureCard(
            theme,
            Icons.verified_user,
            l10n.family_verification_title,
            l10n.family_verification_description,
          ),
          const SizedBox(height: 16),
          _buildFeatureCard(
            theme,
            Icons.handshake,
            l10n.family_meeting_title,
            l10n.family_meeting_description,
          ),
          const SizedBox(height: 16),
          _buildFeatureCard(
            theme,
            Icons.favorite,
            l10n.family_blessing_title,
            l10n.family_blessing_description,
          ),
          const SizedBox(height: 24),

          // Important Note
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: theme.colors.datingModePrimary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: theme.colors.datingModePrimary.withOpacity(0.3),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.info_outline,
                  color: theme.colors.datingModePrimary,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: WesalText(
                    l10n.family_introduction_note,
                    style: WesalTextStyles.secondary14,
                    textColor: theme.colors.datingModePrimary,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard(
    WesalThemeData theme,
    IconData icon,
    String title,
    String description,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: theme.colors.gray3),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.colors.datingModePrimary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: theme.colors.datingModePrimary,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WesalText(
                  title,
                  style: WesalTextStyles.bold16,
                  textColor: theme.colors.datingModePrimary,
                ),
                const SizedBox(height: 4),
                WesalText(
                  description,
                  style: WesalTextStyles.secondary14,
                  textColor: theme.colors.gray2,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

