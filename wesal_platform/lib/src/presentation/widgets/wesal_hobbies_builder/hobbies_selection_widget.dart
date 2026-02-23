import 'package:flutter/material.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/resources/hobbies_translations.dart';
import 'package:wesal/src/presentation/widgets/wesal_hobbies_builder/wesal_hobbies_builder.dart';
import 'package:wesal_ui_system/theme/wesal_theme.dart';
import 'package:wesal_ui_system/theme/wesal_theme_data.dart';
import 'package:wesal_ui_system/typography/text_style.dart';
import 'package:wesal_ui_system/typography/wesal_text.dart';

class HobbiesSelectionWidget extends StatelessWidget {
  const HobbiesSelectionWidget({
    super.key,
    required this.onHobbyAdded,
    required this.onHobbyRemoved,
    this.title = "Hobbies and Interests",
    this.subtitle = "Select two at least",
    this.showHeader = true,
    this.headerBackgroundColor,
    this.padding = const EdgeInsets.symmetric(horizontal: 16.0),
    this.selectedHobbies,
    this.hasBackButton = false,
  });

  // Required callbacks
  final Function(String hobby) onHobbyAdded;
  final Function(String hobby) onHobbyRemoved;

  // Header configuration
  final String title;
  final String subtitle;
  final bool showHeader;
  final Color? headerBackgroundColor;

  // Layout configuration
  final EdgeInsetsGeometry padding;

  final List<String>? selectedHobbies;
  final bool hasBackButton;

  // Fixed configurations
   static const List<String> _categories = [
    'arts',
    'lifestyle',
    'sports',
    'food',
  ];
  

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);
    Map<String, String> categoryTitles = {
    'arts': WesalLocalization.of(context).arts,
    'lifestyle': WesalLocalization.of(context).lifestyle,
    'sports': WesalLocalization.of(context).sports,
    'food': WesalLocalization.of(context).food,
    };

    final theme = WesalTheme.of(context);

    return Stack(
      children: [
        SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (showHeader) SizedBox(height: 30),
              if (showHeader) _buildHeader(theme, context),
              if (showHeader) const SizedBox(height: 20),
              Padding(
                padding: padding,
                child: Column(
                  children: _categories
                      .map(
                        (category) => Column(
                          children: [
                            _buildCategorySection(
                              category: category,
                              categoryTitles: categoryTitles,
                              locale: locale,
                              theme: theme,
                            ),
                            const SizedBox(height: 40),
                          ],
                        ),
                      )
                      .toList(),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
        hasBackButton
            ? Container(
                width: double.infinity,
                height: 30,
                color: theme.colors.whiteColor,
                child: Padding(
                  padding: const EdgeInsets.only(left: 14.0),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      child: Icon(
                         Icons.close,
                        color: theme.colors.gray1,
                        size: 30,
                      ),
                    ),
                  ),
                ),
              )
            : SizedBox.shrink(),
      ],
    );
  }

  Widget _buildHeader(WesalThemeData theme, BuildContext context) {
    return Center(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            children: [
              WesalText(
                WesalLocalization.of(context).hobbies_and_interests,
                textColor: theme.colors.gray1,
                style: WesalTextStyles.header20Bold,
              ),
              WesalText(
                WesalLocalization.of(context).select_two_at_least,
                textColor: theme.colors.gray2,
                style: WesalTextStyles.smallText12,
              ),
              SizedBox(height: 20),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCategorySection({
    required String category,
    required Map<String, String> categoryTitles,
    required Locale locale,
    required WesalThemeData theme,
  }) {
    return Column(
      children: [
        WesalText(
          categoryTitles[category] ?? category,
          textColor: theme.colors.gray1,
          style: WesalTextStyles.header20Bold,
        ),
        HobbiesInterestsBuilder(
          selectedHobbies: selectedHobbies ?? [],
          language: locale.languageCode,
          hobbiesList: HobbiesTranslations.getHobbies(category),
          onHobbiesAdded: onHobbyAdded,
          onHobbiesRemoved: onHobbyRemoved,
          isExpandable: true,
          alignment: CrossAxisAlignment.center,
        ),
      ],
    );
  }
}
