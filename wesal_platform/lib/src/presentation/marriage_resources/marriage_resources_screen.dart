import 'package:flutter/material.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal_ui_system/wesal_ui_system.dart';

/// Marriage Preparation Resources Screen
/// This feature differentiates the app from dating apps by providing
/// educational content and guidance for serious marriage preparation
class MarriageResourcesScreen extends StatelessWidget {
  const MarriageResourcesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = WesalLocalization.of(context);
    final theme = WesalTheme.of(context);

    return Scaffold(
      backgroundColor: theme.colors.whiteColor,
      appBar: AppBar(
        title: WesalText(
          l10n.marriage_preparation_resources,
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
              color: theme.colors.datingModePrimary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WesalText(
                  l10n.islamic_marriage_guidance,
                  style: WesalTextStyles.subheader18SemiBold,
                  textColor: theme.colors.datingModePrimary,
                ),
                const SizedBox(height: 8),
                WesalText(
                  l10n.marriage_focused_description,
                  style: WesalTextStyles.secondary14,
                  textColor: theme.colors.gray2,
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Resources Sections
          _buildResourceSection(
            context,
            theme,
            l10n.islamic_values,
            l10n.islamic_values_description,
            Icons.mosque,
          ),
          const SizedBox(height: 16),
          _buildResourceSection(
            context,
            theme,
            l10n.marriage_planning,
            l10n.marriage_planning_description,
            Icons.event_note,
          ),
          const SizedBox(height: 16),
          _buildResourceSection(
            context,
            theme,
            l10n.family_values,
            l10n.family_values_description,
            Icons.family_restroom,
          ),
          const SizedBox(height: 16),
          _buildResourceSection(
            context,
            theme,
            l10n.communication_skills,
            l10n.communication_skills_description,
            Icons.chat_bubble_outline,
          ),
          const SizedBox(height: 16),
          _buildResourceSection(
            context,
            theme,
            l10n.financial_planning,
            l10n.financial_planning_description,
            Icons.account_balance_wallet,
          ),
        ],
      ),
    );
  }

  Widget _buildResourceSection(
    BuildContext context,
    WesalThemeData theme,
    String title,
    String description,
    IconData icon,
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

