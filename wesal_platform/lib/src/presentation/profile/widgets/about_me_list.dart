import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/src/presentation/model/about_me_item_model.dart';
import 'package:wesal/src/presentation/profile/bloc/profile_bloc.dart';
import 'package:wesal/src/presentation/profile/widgets/text_field_bottom_sheet.dart';
import 'package:wesal/src/presentation/profile/widgets/selection_bottom_sheet.dart';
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
import 'package:wesal_ui_system/wesal_ui_system.dart';

class AboutMeList {
  final BuildContext context;
  final ProfileState state;
  final WesalThemeData theme;

  AboutMeList({required this.context, required this.state}) : theme = WesalTheme.of(context);

  List<AboutMeItem> get items => [
    AboutMeItem(
      title: WesalLocalization.of(context).height,
      value: state.currentUser?.height,
      icon: Icons.straighten,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext.mounted?innerContext:context).viewInsets.bottom,
              ),
            child: BlocProvider.value(
            value: BlocProvider.of<ProfileBloc>(context),
            child: TextFieldBottomSheet(
              firebaseKey: "height",
              hintText: WesalLocalization.of(context).height_cm,
              suffix: WesalText(
                WesalLocalization.of(context).cm,
                style: WesalTextStyles.secondary14,
              ),
              intitalValue: state.currentUser?.height ?? "",
              title: WesalLocalization.of(context).height,
              keyboardType: TextInputType.number,
            ),
          ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).weight,
      icon: Icons.monitor_weight_outlined,
      value: state.currentUser?.weight,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
  padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext.mounted?innerContext:context).viewInsets.bottom,
              ),
              child: BlocProvider.value(
              value: BlocProvider.of<ProfileBloc>(context),
              child: TextFieldBottomSheet(
                firebaseKey: "weight",
                hintText: WesalLocalization.of(context).weight_kg,
                suffix: WesalText(
                  WesalLocalization.of(context).kg,
                  style: WesalTextStyles.secondary14,
                ),
                intitalValue: state.currentUser?.weight ?? "",
                title: WesalLocalization.of(context).weight,
                keyboardType: TextInputType.number,
                ),
              ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).smoking,
      icon: Icons.smoking_rooms,
      value: state.currentUser?.smoker != null
          ? SmokingTranslation.getTranslation(
              WesalLocalization.of(context).localeName,
              state.currentUser!.smoker!,
            )
          : null,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext).viewInsets.bottom,
              ),
              child: BlocProvider.value(
                value: BlocProvider.of<ProfileBloc>(context),
                child: SelectionBottomSheet(
                  title: WesalLocalization.of(context).smoking,
                  options: SmokingTranslation.getSmokingOptions(),
                  firebaseKey: "smoker",
                  initialValue: state.currentUser?.smoker,
                  translations: {
                    'smoker': WesalLocalization.of(context).smoker,
                    'non_smoker': WesalLocalization.of(context).non_smoker,
                  },
                ),
              ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).marital_status,
      icon: Icons.favorite,
      value: state.currentUser?.maritalStatus != null
          ? MaritalStatusTranslation.getTranslation(
              WesalLocalization.of(context).localeName,
              state.currentUser!.maritalStatus!,
            )
          : null,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext).viewInsets.bottom,
              ),
              child: BlocProvider.value(
                value: BlocProvider.of<ProfileBloc>(context),
                child: SelectionBottomSheet(
                  title: WesalLocalization.of(context).marital_status,
                  options: MaritalStatusTranslation.getMaritalStatusOptions(),
                  firebaseKey: "maritalStatus",
                  initialValue: state.currentUser?.maritalStatus,
                  translations: {
                    'single': WesalLocalization.of(context).single,
                    'married': WesalLocalization.of(context).married,
                    'divorced': WesalLocalization.of(context).divorced,
                    'widowed': WesalLocalization.of(context).widowed,
                  },
                ),
              ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).educational_level,
      icon: Icons.school,
      value: state.currentUser?.educationalLevel != null
          ? EducationalLevelTranslation.getTranslation(
              WesalLocalization.of(context).localeName,
              state.currentUser!.educationalLevel!,
            )
          : null,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext).viewInsets.bottom,
              ),
              child: BlocProvider.value(
                value: BlocProvider.of<ProfileBloc>(context),
                child: SelectionBottomSheet(
                  title: WesalLocalization.of(context).educational_level,
                  options: EducationalLevelTranslation.getEducationalLevelOptions(),
                  firebaseKey: "educationalLevel",
                  initialValue: state.currentUser?.educationalLevel,
                  translations: {
                    'high_school_diploma': WesalLocalization.of(context).high_school_diploma,
                    'bachelors_degree': WesalLocalization.of(context).bachelors_degree,
                    'masters_degree': WesalLocalization.of(context).masters_degree,
                    'phd': WesalLocalization.of(context).phd,
                  },
                ),
              ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).religion,
      icon: Icons.mosque,
      value: state.currentUser?.religion != null
          ? ReligionTranslation.getTranslation(
              WesalLocalization.of(context).localeName,
              state.currentUser!.religion!,
            )
          : null,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext).viewInsets.bottom,
              ),
              child: BlocProvider.value(
                value: BlocProvider.of<ProfileBloc>(context),
                child: SelectionBottomSheet(
                  title: WesalLocalization.of(context).religion,
                  options: ReligionTranslation.getReligionOptions(),
                  firebaseKey: "religion",
                  initialValue: state.currentUser?.religion,
                  translations: {
                    'muslim': WesalLocalization.of(context).muslim,
                    'christian': WesalLocalization.of(context).christian,
                  },
                ),
              ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).marriage_type,
      icon: Icons.favorite_border,
      value: state.currentUser?.marriageType != null
          ? MarriageTypeTranslation.getTranslation(
              WesalLocalization.of(context).localeName,
              state.currentUser!.marriageType!,
            )
          : null,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext).viewInsets.bottom,
              ),
              child: BlocProvider.value(
                value: BlocProvider.of<ProfileBloc>(context),
                child: SelectionBottomSheet(
                  title: WesalLocalization.of(context).marriage_type,
                  options: MarriageTypeTranslation.getMarriageTypeOptions(),
                  firebaseKey: "marriageType",
                  initialValue: state.currentUser?.marriageType,
                  translations: {
                    'civil': WesalLocalization.of(context).civil,
                    'traditional': WesalLocalization.of(context).traditional,
                    'misyar': WesalLocalization.of(context).misyar,
                    'polygamy': WesalLocalization.of(context).polygamy,
                    'does_not_matter': WesalLocalization.of(context).does_not_matter,
                  },
                ),
              ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).tribe_membership,
      icon: Icons.group,
      value: state.currentUser?.tribeMembership != null
          ? TribeMembershipTranslation.getTranslation(
              WesalLocalization.of(context).localeName,
              state.currentUser!.tribeMembership!,
            )
          : null,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext).viewInsets.bottom,
              ),
              child: BlocProvider.value(
                value: BlocProvider.of<ProfileBloc>(context),
                child: SelectionBottomSheet(
                  title: WesalLocalization.of(context).tribe_membership,
                  options: TribeMembershipTranslation.getTribeMembershipOptions(),
                  firebaseKey: "tribeMembership",
                  initialValue: state.currentUser?.tribeMembership,
                  translations: {
                    'yes': WesalLocalization.of(context).yes,
                    'no': WesalLocalization.of(context).no,
                  },
                ),
              ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).job_level,
      icon: Icons.work_outline,
      value: state.currentUser?.jobLevel != null
          ? JobLevelTranslation.getTranslation(
              WesalLocalization.of(context).localeName,
              state.currentUser!.jobLevel!,
            )
          : null,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext).viewInsets.bottom,
              ),
              child: BlocProvider.value(
                value: BlocProvider.of<ProfileBloc>(context),
                child: SelectionBottomSheet(
                  title: WesalLocalization.of(context).job_level,
                  options: JobLevelTranslation.getJobLevelOptions(),
                  firebaseKey: "jobLevel",
                  initialValue: state.currentUser?.jobLevel,
                  translations: {
                    'manager': WesalLocalization.of(context).manager,
                    'employee': WesalLocalization.of(context).employee,
                    'student': WesalLocalization.of(context).student,
                    'unemployed': WesalLocalization.of(context).unemployed,
                    'prefer_not_to_answer': WesalLocalization.of(context).prefer_not_to_answer,
                  },
                ),
              ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).living_arrangement,
      icon: Icons.home_outlined,
      value: state.currentUser?.livingArrangement != null
          ? LivingArrangementTranslation.getTranslation(
              WesalLocalization.of(context).localeName,
              state.currentUser!.livingArrangement!,
            )
          : null,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext).viewInsets.bottom,
              ),
            child: BlocProvider.value(
              value: BlocProvider.of<ProfileBloc>(context),
                child: SelectionBottomSheet(
                  title: WesalLocalization.of(context).living_arrangement,
                  options: LivingArrangementTranslation.getLivingArrangementOptions(),
                  firebaseKey: "livingArrangement",
                  initialValue: state.currentUser?.livingArrangement,
                  translations: {
                    'at_parents_house': WesalLocalization.of(context).at_parents_house,
                    'havent_decided_yet': WesalLocalization.of(context).havent_decided_yet,
                    'at_parents_house_temporarily': WesalLocalization.of(context).at_parents_house_temporarily,
                    'in_my_own_house': WesalLocalization.of(context).in_my_own_house,
                  },
                ),
              ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).preferred_language,
      icon: Icons.language,
      value: state.currentUser?.preferredLanguage != null
          ? PreferredLanguageTranslation.getTranslation(
              WesalLocalization.of(context).localeName,
              state.currentUser!.preferredLanguage!,
            )
          : null,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext).viewInsets.bottom,
              ),
              child: BlocProvider.value(
                value: BlocProvider.of<ProfileBloc>(context),
                child: SelectionBottomSheet(
                  title: WesalLocalization.of(context).preferred_language,
                  options: PreferredLanguageTranslation.getPreferredLanguageOptions(),
                  firebaseKey: "preferredLanguage",
                  initialValue: state.currentUser?.preferredLanguage,
                  translations: {
                    'english': WesalLocalization.of(context).english,
                    'arabic': WesalLocalization.of(context).arabic,
                  },
                ),
              ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).income_level,
      icon: Icons.attach_money,
      value: state.currentUser?.incomeLevel != null
          ? IncomeLevelTranslation.getTranslation(
              WesalLocalization.of(context).localeName,
              state.currentUser!.incomeLevel!,
            )
          : null,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext).viewInsets.bottom,
              ),
              child: BlocProvider.value(
                value: BlocProvider.of<ProfileBloc>(context),
                child: SelectionBottomSheet(
                  title: WesalLocalization.of(context).income_level,
                  options: IncomeLevelTranslation.getIncomeLevelOptions(),
                  firebaseKey: "incomeLevel",
                  initialValue: state.currentUser?.incomeLevel,
                  translations: {
                    'high': WesalLocalization.of(context).high,
                    'low': WesalLocalization.of(context).low,
                    'average': WesalLocalization.of(context).average,
                  },
                ),
              ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).reproduction_after_marriage,
      icon: Icons.child_care,
      value: state.currentUser?.reproductionAfterMarriage != null
          ? ReproductionAfterMarriageTranslation.getTranslation(
              WesalLocalization.of(context).localeName,
              state.currentUser!.reproductionAfterMarriage!,
            )
          : null,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext).viewInsets.bottom,
              ),
              child: BlocProvider.value(
                value: BlocProvider.of<ProfileBloc>(context),
                child: SelectionBottomSheet(
                  title: WesalLocalization.of(context).reproduction_after_marriage,
                  options: ReproductionAfterMarriageTranslation.getReproductionAfterMarriageOptions(),
                  firebaseKey: "reproductionAfterMarriage",
                  initialValue: state.currentUser?.reproductionAfterMarriage,
                  translations: {
                    'after_at_least_two_years': WesalLocalization.of(context).after_at_least_two_years,
                    'as_soon_as_possible': WesalLocalization.of(context).as_soon_as_possible,
                    'do_not_want_children': WesalLocalization.of(context).do_not_want_children,
                    'depending_on_circumstances': WesalLocalization.of(context).depending_on_circumstances,
                  },
                ),
              ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).allow_wife_to_work,
      icon: Icons.work,
      value: state.currentUser?.wifeWorkPermission != null
          ? WifeWorkPermissionTranslation.getTranslation(
              WesalLocalization.of(context).localeName,
              state.currentUser!.wifeWorkPermission!,
            )
          : null,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext).viewInsets.bottom,
              ),
              child: BlocProvider.value(
                value: BlocProvider.of<ProfileBloc>(context),
                child: SelectionBottomSheet(
                  title: WesalLocalization.of(context).allow_wife_to_work,
                  options: WifeWorkPermissionTranslation.getWifeWorkPermissionOptions(),
                  firebaseKey: "wifeWorkPermission",
                  initialValue: state.currentUser?.wifeWorkPermission,
                  translations: {
                    'yes': WesalLocalization.of(context).yes,
                    'no': WesalLocalization.of(context).no,
                    'depending_on_circumstances': WesalLocalization.of(context).depending_on_circumstances,
                    'yes_but_from_home': WesalLocalization.of(context).yes_but_from_home,
                  },
                ),
              ),
            ),
          ),
        );
      },
    ),
    AboutMeItem(
      title: WesalLocalization.of(context).prayer_frequency,
      icon: Icons.mosque,
      value: state.currentUser?.prayerFrequency != null
          ? PrayerFrequencyTranslation.getTranslation(
              WesalLocalization.of(context).localeName,
              state.currentUser!.prayerFrequency!,
            )
          : null,
      onTap: () {
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: Colors.transparent,
          builder: (innerContext) => Container(
            decoration: BoxDecoration(
              color: theme.colors.whiteColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(innerContext).viewInsets.bottom,
              ),
              child: BlocProvider.value(
                value: BlocProvider.of<ProfileBloc>(context),
                child: SelectionBottomSheet(
                  title: WesalLocalization.of(context).prayer_frequency,
                  options: PrayerFrequencyTranslation.getPrayerFrequencyOptions(),
                  firebaseKey: "prayerFrequency",
                  initialValue: state.currentUser?.prayerFrequency,
                  translations: {
                    'daily': WesalLocalization.of(context).daily,
                    'weekly': WesalLocalization.of(context).weekly,
                    'sometimes': WesalLocalization.of(context).sometimes,
                    'never': WesalLocalization.of(context).never,
                  },
                ),
              ),
            ),
          ),
        );
      },
    ),
    // AboutMeItem(
    //   title: 'Socializing method',
    //   icon: Icons.groups,
    //   onTap: () => print('Socializing tapped'),
    // ),
    // // Additional items that will be hidden initially
    // AboutMeItem(
    //   title: 'Exercise',
    //   icon: Icons.fitness_center,
    //   value: '5 times a week',
    //   onTap: () => print('Exercise tapped'),
    // ),
    // AboutMeItem(
    //   title: 'Diet',
    //   icon: Icons.restaurant,
    //   onTap: () => print('Diet tapped'),
    // ),
    // AboutMeItem(
    //   title: 'Pets',
    //   icon: Icons.pets,
    //   value: 'Dog lover',
    //   onTap: () => print('Pets tapped'),
    // ),
  ];
}
