import 'package:flutter/material.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/resources/gender_translations.dart';
import 'package:wesal/src/data/user_details_info_model.dart';
import 'package:wesal/resources/marital_status_translation.dart';
import 'package:wesal/resources/educational_level_translation.dart';
import 'package:wesal/resources/religion_translation.dart';
import 'package:wesal/resources/marriage_type_translation.dart';
import 'package:wesal/resources/tribe_membership_translation.dart';
import 'package:wesal/resources/smoking_translation.dart';
import 'package:wesal/resources/job_level_translation.dart';
import 'package:wesal/resources/living_arrangement_translation.dart';
import 'package:wesal/resources/preferred_language_translation.dart';
import 'package:wesal/resources/income_level_translation.dart';
import 'package:wesal/resources/reproduction_after_marriage_translation.dart';
import 'package:wesal/resources/wife_work_permission_translation.dart';
import 'package:wesal/resources/prayer_frequency_translation.dart';
import 'package:wesal_ui_system/theme/wesal_theme.dart';
import 'package:wesal_ui_system/theme/wesal_theme_data.dart';
import 'package:wesal_ui_system/typography/text_style.dart';
import 'package:wesal_ui_system/typography/wesal_text.dart';

class ProfileAboutMeSection extends StatelessWidget {
  const ProfileAboutMeSection({super.key, required this.user});
  final UserDetailsInfoModel? user; // Replace with your User model type

  @override
  Widget build(BuildContext context) {
    final l10n = WesalLocalization.of(context);
    final theme = WesalTheme.of(context);

    final hasAboutMe = _hasAboutMeInfo();

    if (!hasAboutMe) {
      return const SizedBox.shrink();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        WesalText(
          l10n.about_me,
          style: WesalTextStyles.header20Bold,
          textColor: theme.colors.blackColor,
          textAlign: TextAlign.start,
        ),
        const SizedBox(height: 20),
        _buildModernInfoList(l10n, theme),
      ],
    );
  }

  bool _hasAboutMeInfo() {
    return (user?.name != null) ||
        (user?.dateOfBirth != null) ||
        (user?.gender != null) ||
        (user?.education != null) ||
        (user?.accubation != null) ||
        (user?.height != null) ||
        (user?.weight != null) ||
        (user?.smoker != null) ||
        (user?.maritalStatus != null) ||
        (user?.educationalLevel != null) ||
        (user?.religion != null) ||
        (user?.marriageType != null) ||
        (user?.tribeMembership != null) ||
        (user?.jobLevel != null) ||
        (user?.livingArrangement != null) ||
        (user?.preferredLanguage != null) ||
        (user?.incomeLevel != null) ||
        (user?.reproductionAfterMarriage != null) ||
        (user?.wifeWorkPermission != null) ||
        (user?.prayerFrequency != null) ||
        (user?.hobbies.isNotEmpty == true);
  }

  Widget _buildModernInfoList(WesalLocalization l10n, WesalThemeData theme) {
    final List<Map<String, dynamic>> allInfo = [];
    
    if (user?.gender != null) {
      allInfo.add({
        'icon': Icons.person_outline,
        'label': l10n.gender,
        'value': GenderTranslations.getTranslation(l10n.localeName, user!.gender!),
        'category': l10n.basic_information,
      });
    }
    
    // Physical Information
    if (user?.height != null) {
      allInfo.add({
      'icon': Icons.height,
      'label': l10n.height,
      'value': "${user?.height} cm",
      'category': l10n.physical_information,
    });
    }
    if (user?.weight != null) {
      allInfo.add({
      'icon': Icons.monitor_weight,
      'label': l10n.weight,
      'value': "${user?.weight} kg",
      'category': l10n.physical_information,
    });
    }
    if (user?.smoker != null) {
      allInfo.add({
      'icon': Icons.smoking_rooms,
      'label': l10n.smoking,
      'value': SmokingTranslation.getTranslation(l10n.localeName, user!.smoker!),
      'category': l10n.physical_information,
    });
    }

    // Personal Information
    if (user?.maritalStatus != null) {
      allInfo.add({
      'icon': Icons.favorite,
      'label': l10n.marital_status,
      'value': MaritalStatusTranslation.getTranslation(l10n.localeName, user!.maritalStatus!),
      'category': l10n.personal_information,
    });
    }
    if (user?.educationalLevel != null) {
      allInfo.add({
      'icon': Icons.school,
      'label': l10n.education,
      'value': EducationalLevelTranslation.getTranslation(l10n.localeName, user!.educationalLevel!),
      'category': l10n.personal_information,
    });
    }
    if (user?.religion != null) {
      allInfo.add({
      'icon': Icons.mosque,
      'label': l10n.religion,
      'value': ReligionTranslation.getTranslation(l10n.localeName, user!.religion!),
      'category': l10n.personal_information,
    });
    }
    if (user?.marriageType != null) {
      allInfo.add({
      'icon': Icons.celebration,
      'label': l10n.marriage_type,
      'value': MarriageTypeTranslation.getTranslation(l10n.localeName, user!.marriageType!),
      'category': l10n.personal_information,
    });
    }
    if (user?.tribeMembership != null) {
      allInfo.add({
      'icon': Icons.groups,
      'label': l10n.tribe_membership,
      'value': TribeMembershipTranslation.getTranslation(l10n.localeName, user!.tribeMembership!),
      'category': l10n.personal_information,
    });
    }

    // Professional Information
    if (user?.jobLevel != null) {
      allInfo.add({
      'icon': Icons.work,
      'label': l10n.job_level,
      'value': JobLevelTranslation.getTranslation(l10n.localeName, user!.jobLevel!),
      'category': l10n.professional_information,
    });
    }
    if (user?.incomeLevel != null) {
      allInfo.add({
      'icon': Icons.attach_money,
      'label': l10n.income_level,
      'value': IncomeLevelTranslation.getTranslation(l10n.localeName, user!.incomeLevel!),
      'category': l10n.professional_information,
    });
    }

    // Lifestyle Information
    if (user?.livingArrangement != null) {
      allInfo.add({
      'icon': Icons.home,
      'label': l10n.living_arrangement,
      'value': LivingArrangementTranslation.getTranslation(l10n.localeName, user!.livingArrangement!),
      'category': l10n.lifestyle_information,
    });
    }
    if (user?.preferredLanguage != null) {
      allInfo.add({
      'icon': Icons.language,
      'label': l10n.preferred_language,
      'value': PreferredLanguageTranslation.getTranslation(l10n.localeName, user!.preferredLanguage!),
      'category': l10n.lifestyle_information,
    });
    }
    if (user?.reproductionAfterMarriage != null) {
      allInfo.add({
      'icon': Icons.child_care,
      'label': l10n.reproduction_plans,
      'value': ReproductionAfterMarriageTranslation.getTranslation(l10n.localeName, user!.reproductionAfterMarriage!),
      'category': l10n.lifestyle_information,
    });
    }
    if (user?.wifeWorkPermission != null) {
      allInfo.add({
      'icon': Icons.business_center,
      'label': l10n.wife_work_permission,
      'value': WifeWorkPermissionTranslation.getTranslation(l10n.localeName, user!.wifeWorkPermission!),
      'category': l10n.lifestyle_information,
    });
    }

    // Religious Information
    if (user?.prayerFrequency != null) {
      allInfo.add({
        'icon': Icons.mosque,
        'label': l10n.prayer_frequency,
        'value': PrayerFrequencyTranslation.getTranslation(l10n.localeName, user!.prayerFrequency!),
        'category': l10n.religious_information,
      });
    }



    return _buildGroupedInfoList(allInfo, theme);
  }

  Widget _buildGroupedInfoList(List<Map<String, dynamic>> allInfo, WesalThemeData theme) {
    // Group by category
    final Map<String, List<Map<String, dynamic>>> groupedInfo = {};
    for (final info in allInfo) {
      final category = info['category'] as String;
      if (!groupedInfo.containsKey(category)) {
        groupedInfo[category] = [];
      }
      groupedInfo[category]!.add(info);
    }

    return Column(
      children: groupedInfo.entries.map((entry) {
        return _buildCategorySection(entry.key, entry.value, theme);
      }).toList(),
    );
  }

  Widget _buildCategorySection(String categoryTitle, List<Map<String, dynamic>> items, WesalThemeData theme) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Category Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            decoration: BoxDecoration(
              color: theme.colors.datingModeSecondary,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: WesalText(
              categoryTitle,
              style: WesalTextStyles.semiBold14,
              textColor: theme.colors.blackColor,
            ),
          ),
          const SizedBox(height: 12),
          // Items List
          ...items.map((item) => _buildModernInfoItem(
            icon: item['icon'] as IconData,
            label: item['label'] as String,
            value: item['value'] as String,
            theme: theme,
          )),
        ],
      ),
    );
  }

  Widget _buildModernInfoItem({
    required IconData icon,
    required String label,
    required String value,
    required WesalThemeData theme,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: theme.colors.whiteColor,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: theme.colors.appPrimaryColor.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10.0),
            decoration: BoxDecoration(
              color: theme.colors.datingModePrimary,
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: Icon(
              icon,
              color: theme.colors.whiteColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WesalText(
                  label,
                  style: WesalTextStyles.semiBold14,
                  textColor: theme.colors.blackColor,
                ),
                const SizedBox(height: 4),
                WesalText(
                  value,
                  style: WesalTextStyles.secondary14,
                  textColor: theme.colors.blackColor.withOpacity(0.7),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
