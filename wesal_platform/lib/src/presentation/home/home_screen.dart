import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wesal/core/utils/age_calculater.dart';
import 'package:wesal/core/utils/avatar_selector.dart';
import 'package:wesal/gen/assets.gen.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/src/di/di_init.dart';
import 'package:wesal/src/presentation/home/bloc/home_bloc.dart';
import 'package:wesal/src/presentation/home/widgets/filter_bottom_sheet.dart';
import 'package:wesal/src/presentation/navigation/routes_constants.dart';
import 'package:wesal/src/presentation/widgets/loading_indecator.dart';
import 'package:wesal_ui_system/wesal_ui_system.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = WesalLocalization.of(context);
    final theme = WesalTheme.of(context);
    return BlocProvider(
      create: (context) =>
          diContainer<HomeBloc>()..add(const HomeEvent.getUsers()),
      child: Scaffold(
        backgroundColor: theme.colors.whiteColor,
        appBar: AppBar(
                  title: WesalText(
                    l10n.home,
                    textColor: theme.colors.datingModePrimary,
                    style: WesalTextStyles.header20Bold,
                  ),
                  centerTitle: false,
                  actions: [
                    BlocBuilder<HomeBloc, HomeState>(builder: (builderContext, state) {
                      return GestureDetector(
                        onTap: () => _showFilterBottomSheet(builderContext),
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Assets.images.filterIc.svg(color: theme.colors.datingModePrimary),
                        ),
                      );
                    })
                  ],
          backgroundColor: theme.colors.whiteColor,
        ),
        body: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            return state.processState.map(
              loading: (_) {
                return const Center(child: LoadingIndecator());
              },
              success: (_) {
                final usersToShow = state.filteredUsers;
                
                return Column(
                  children: [
                    // Marriage Preparation Banner - Differentiates from dating apps
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushNamed(RoutesConstants.marriageResources);
                      },
                      child: Container(
                        margin: const EdgeInsets.all(16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              theme.colors.datingModePrimary,
                              theme.colors.datingModePrimary.withOpacity(0.8),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              Icons.favorite,
                              color: theme.colors.whiteColor,
                              size: 32,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  WesalText(
                                    l10n.serious_marriage_focus,
                                    style: WesalTextStyles.bold16.copyWith(
                                      color: theme.colors.whiteColor,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  WesalText(
                                    l10n.not_dating_app,
                                    style: WesalTextStyles.smallText12.copyWith(
                                      color: theme.colors.whiteColor.withOpacity(0.9),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  WesalText(
                                    l10n.tap_to_explore_resources,
                                    style: WesalTextStyles.smallText12.copyWith(
                                      color: theme.colors.whiteColor.withOpacity(0.8),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: theme.colors.whiteColor,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Family Introduction Feature - Unique to marriage platforms
                    GestureDetector(
                      onTap: () {
                        Navigator.of(context).pushNamed(RoutesConstants.familyIntroduction);
                      },
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: theme.colors.whiteColor,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: theme.colors.datingModePrimary,
                            width: 2,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: theme.colors.datingModePrimary.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Icon(
                                Icons.family_restroom,
                                color: theme.colors.datingModePrimary,
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  WesalText(
                                    l10n.family_introduction,
                                    style: WesalTextStyles.bold16,
                                    textColor: theme.colors.datingModePrimary,
                                  ),
                                  const SizedBox(height: 4),
                                  WesalText(
                                    l10n.family_introduction_short_desc,
                                    style: WesalTextStyles.smallText12,
                                    textColor: theme.colors.gray2,
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: theme.colors.datingModePrimary,
                              size: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                    // Users Grid
                    Expanded(
                      child: GridView.builder(
                  padding: const EdgeInsets.only(bottom: 100),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 0,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: usersToShow.length,
                        itemBuilder: (context, index) {
                          final user = usersToShow[index];
                          return InkWell(
                            onTap: () {
                              Navigator.of(context).pushNamed(
                                RoutesConstants.profileDetails,
                                arguments: user.id,
                              );
                            },
                            child: UsersContainer(
                              isPremium: false,
                              userAge: AgeCalculater.calculateAge(user.age),
                              userName: user.name,
                              userImage: user.mainImage,
                              userAvatar: AvatarSelector.getAvatarByName(
                                user.avatar,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                );
              },
              empty: (_) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.no_accounts, size: 64, color: theme.colors.gray3),
                      const SizedBox(height: 16),
                      WesalText(
                        l10n.no_users_found,
                        style: WesalTextStyles.bold16,
                        textColor: theme.colors.gray3,
                      ),
                    ],
                  ),
                );
              },
              error: (error) {
                return Center(child: Text(error.message));
              },
            );
          },
        ),
      ),
    );
  }

  void _showFilterBottomSheet(BuildContext context) {
    final homeBloc = context.read<HomeBloc>();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BlocProvider.value(
        value: homeBloc,
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            return FilterBottomSheet(
              currentFilter: state.filter,
            );
          },
        ),
      ),
    );
  }
}
