import 'package:flutter/material.dart';
import 'package:toastification/toastification.dart';
import 'package:wesal/src/presentation/widgets/loading_indecator.dart';
import 'package:wesal_ui_system/theme/wesal_theme.dart';
import 'package:wesal_ui_system/typography/wesal_text.dart';

class ToastsManager {
  void showToast(String message) {
      toastification.show(title: WesalText(message),type: ToastificationType.success);
  }

  void showErrorToast(String message) {
    toastification.show(title: WesalText(message), type: ToastificationType.error);
  }

  void showWarningToast(String message) {
    toastification.show(title: WesalText(message), type: ToastificationType.warning);
  }

  void showLoadingToast(BuildContext context) {
    final theme = WesalTheme.of(context);
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withOpacity(0.8),
      builder: (context) => Center(
        child: LoadingIndecator()
      ),
    );
  }

 void dismissLoadingToast(BuildContext context) {
  Navigator.of(context).pop();
}

}