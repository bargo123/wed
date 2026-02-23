import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wesal/src/di/di_init.dart';
import 'package:wesal/src/presentation/likes/bloc/likes_bloc.dart';
import 'package:wesal/src/presentation/likes/widgets/profile_card.dart';
import 'package:wesal/src/presentation/navigation/routes_constants.dart';
import 'package:wesal/src/presentation/widgets/loading_indecator.dart';
import 'package:wesal_ui_system/wesal_ui_system.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';

class LikesScreen extends StatefulWidget {
  const LikesScreen({super.key});

  @override
  State<LikesScreen> createState() => _LikesScreenState();
}

class _LikesScreenState extends State<LikesScreen>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    final theme = WesalTheme.of(context);
    final l10n = WesalLocalization.of(context);
    super.build(context); // Required for AutomaticKeepAliveClientMixin
    return ColoredBox(color: theme.colors.whiteColor, child: SafeArea(
      child: BlocProvider(
        create: (context) =>
            diContainer<LikesBloc>()..add(LikesEvent.subscribe()),
        child: BlocBuilder<LikesBloc, LikesState>(
          builder: (context, state) {
            return state.processState.map(
              loading: (_) {
                return const Center(child: LoadingIndecator());
              },
              success: (_) {
                // Convert map to list of entries for easier handling
                final userEntries = state.users.entries.toList();

                return GridView.builder(
                  padding: const EdgeInsets.all(16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.6,
                  ),
                  itemCount: userEntries.length,
                  itemBuilder: (context, index) {
                    final userEntry = userEntries[index];
                    final iLikedBack = userEntry.key;
                    final user = userEntry.value;

                    return ProfileCard(
                      user: user,
                      iLikedBack: iLikedBack,
                      onTap: () {
                        Navigator.of(context).pushNamed(
                          RoutesConstants.profileDetails,
                          arguments: user.id,
                        );
                      },
                      onLikeBack: () {
                        context.read<LikesBloc>().add(
                          LikesEvent.likeBack(user.id),
                        );
                      },
                      onChat: () {
                        Navigator.of(context).pushNamed(
                          RoutesConstants.chatScreen,
                          arguments: user,
                        );
                      },
                      onRemove: () {
                        context.read<LikesBloc>().add(
                          LikesEvent.remove(user.id),
                        );
                      },
                    );
                  },
                );
              },
              empty: (_) {
                return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border,
            size: 64,
            color: theme.colors.gray3,
          ),
          const SizedBox(height: 16),
          WesalText(
            l10n.no_like_yet,
            style: WesalTextStyles.bold16.copyWith(
              color: theme.colors.gray3,
            ),
          ),
          const SizedBox(height: 8),
          WesalText(
            l10n.you_havent_liked_any_users_yet,
            style: WesalTextStyles.secondary14.copyWith(
              color: theme.colors.gray3,
            ),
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
    ));
  }
}

