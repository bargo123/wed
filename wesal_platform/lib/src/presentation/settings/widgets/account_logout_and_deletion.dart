import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wesal/core/utils/toasts_manager.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/src/di/di_init.dart';
import 'package:wesal/src/presentation/navigation/routes_constants.dart';
import 'package:wesal/src/presentation/settings/bloc/settings_bloc.dart';
import 'package:wesal_ui_system/wesal_ui_system.dart';

class AccountLogoutAndDeletion extends StatelessWidget {
  const AccountLogoutAndDeletion({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = WesalLocalization.of(context);
    final theme = WesalTheme.of(context);
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          children: [
          BlocBuilder<SettingsBloc, SettingsState>(
            buildWhen: (previous, current) => false,
            builder: (builderContext, state) {
              return WesalButton(
                buttonLabel: l10n.logout,
                buttonCallBack: () {
                diContainer<ToastsManager>().showLoadingToast(context);
                  builderContext.read<SettingsBloc>().add(
                    SettingsEvent.signOut(
                      onSignoutSuccess: () async{
                        diContainer<ToastsManager>().dismissLoadingToast(context);
                        await diContainer.reset();
                        configureDependencies();
                        if (context.mounted) {
                          Navigator.of(context).pushNamedAndRemoveUntil(
                            RoutesConstants.signinScreen,
                            (route) => false,
                          );
                        }
                      },
                      
                    ),
                  );
                },
                buttonColor: theme.colors.whiteColor,

                labelColor: theme.colors.appPrimaryColor,
              );
            },
          ),
          const SizedBox(height: 10),
          WesalButton(
            buttonLabel: l10n.delete_account,
            buttonCallBack: () => _showDeleteAccountDialog(context),
            buttonColor: theme.colors.whiteColor,
            labelColor: theme.colors.gray3,
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    final l10n = WesalLocalization.of(context);
    final theme = WesalTheme.of(context);
    
    showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(
            l10n.delete_account,
            style: TextStyle(
              color: theme.colors.appPrimaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Text(
            'Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently removed.',
            style: TextStyle(color: theme.colors.gray1),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                'Cancel',
                style: TextStyle(color: theme.colors.gray3),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
                _deleteAccount(context);
              },
              child: Text(
                'Delete',
                style: TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  void _deleteAccount(BuildContext context) {
    diContainer<ToastsManager>().showLoadingToast(context);
    
    context.read<SettingsBloc>().add(
      SettingsEvent.deleteAccount(
        onDeleteSuccess: () async {
          diContainer<ToastsManager>().dismissLoadingToast(context);
          await diContainer.reset();
          configureDependencies();
          if (context.mounted) {
            Navigator.of(context).pushNamedAndRemoveUntil(
              RoutesConstants.signinScreen,
              (route) => false,
            );
          }
        },
      ),
    );
  }
}
