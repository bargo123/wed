import 'package:flutter/material.dart';
import 'package:wesal/core/utils/toasts_manager.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/src/domain/usecase/block_user_use_case.dart';
import 'package:wesal/src/domain/usecase/check_user_blocked_use_case.dart';
import 'package:wesal/src/domain/usecase/unblock_user_use_case.dart';
import 'package:wesal/src/di/di_init.dart';
import 'package:wesal/src/presentation/home/bloc/home_bloc.dart';
import 'package:wesal/src/presentation/likes/bloc/likes_bloc.dart';
import 'package:wesal_ui_system/wesal_ui_system.dart';

class BlockUserDialog extends StatefulWidget {
  final String userId;
  final String userName;

  const BlockUserDialog({
    super.key,
    required this.userId,
    required this.userName,
  });

  @override
  State<BlockUserDialog> createState() => _BlockUserDialogState();
}

class _BlockUserDialogState extends State<BlockUserDialog> {
  bool _isBlocked = false;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _checkBlockStatus();
  }

  Future<void> _checkBlockStatus() async {
    setState(() => _isLoading = true);
    
    final result = await diContainer<CheckUserBlockedUseCase>()(widget.userId).run();
    result.fold(
      (l) {
        setState(() => _isLoading = false);
        print('Error checking block status: $l');
      },
      (r) {
        setState(() {
          _isBlocked = r;
          _isLoading = false;
        });
      },
    );
  }

  Future<void> _blockUser(
    BuildContext context,
  ) async {
    final l10n = WesalLocalization.of(context);
    setState(() => _isLoading = true);
    
    final result = await diContainer<BlockUserUseCase>()(widget.userId).run();
    result.fold(
      (l) {
        setState(() => _isLoading = false);
        diContainer<ToastsManager>().showErrorToast(l10n.failed_to_block_user);
      },
      (r) {
        setState(() {
          _isBlocked = true;
          _isLoading = false;
        });        
        try {
          final homeBloc = diContainer<HomeBloc>();
          homeBloc.add(const HomeEvent.refreshBlockedUsers());
          final LikesBloc likesBloc = diContainer<LikesBloc>();
          likesBloc.add(const LikesEvent.subscribe());
        } catch (e) {
          print('Could not refresh home page: $e');
        }
        
        Navigator.of(context).pop(); // Close the dialog
        Navigator.of(context).pop(); // Pop the profile details screen
      },
    );
  }

  Future<void> _unblockUser(BuildContext context) async {
    final l10n = WesalLocalization.of(context);
    setState(() => _isLoading = true);
    
    final result = await diContainer<UnblockUserUseCase>()(widget.userId).run();
    result.fold(
      (l) {
        setState(() => _isLoading = false);
        diContainer<ToastsManager>().showErrorToast(l10n.failed_to_unblock_user);
      },
      (r) {
        setState(() {
          _isBlocked = false;
          _isLoading = false;
        });
        _showSuccessSnackBar('User unblocked successfully');
        Navigator.of(context).pop();
      },
    );
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = WesalTheme.of(context);
    final l10n = WesalLocalization.of(context);

    return AlertDialog(
      title: WesalText(
        _isBlocked ? l10n.unblock_user : l10n.block_user,
        style: WesalTextStyles.subheader18SemiBold,
        textColor: theme.colors.blackColor,
      ),
      content: WesalText(
        _isBlocked 
            ? l10n.are_you_sure_unblock_user(widget.userName)
            : l10n.are_you_sure_block_user(widget.userName),
        style: WesalTextStyles.base16,
        textColor: theme.colors.blackColor,
      ),
      actions: [
        TextButton(
          onPressed: _isLoading ? null : () => Navigator.of(context).pop(),
          child: WesalText(
            l10n.cancel,
            style: WesalTextStyles.base16.copyWith(
              color: theme.colors.gray3,
            ),
          ),
        ),
        ElevatedButton(
          onPressed: _isLoading ? null : (_isBlocked ? () => _unblockUser(context) : () => _blockUser(context)),
          style: ElevatedButton.styleFrom(
            backgroundColor: _isBlocked ? Colors.green : Colors.red,
            foregroundColor: Colors.white,
          ),
          child: _isLoading
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : WesalText(
                  _isBlocked ? l10n.unblock_user : l10n.block_user,
                  style: WesalTextStyles.base16.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
        ),
      ],
    );
  }
}






