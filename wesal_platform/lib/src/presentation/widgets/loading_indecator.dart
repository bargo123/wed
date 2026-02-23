import 'package:flutter/material.dart';
import 'package:wesal_ui_system/theme/wesal_theme.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class LoadingIndecator extends StatelessWidget {
  const LoadingIndecator({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = WesalTheme.of(context);
    return  SpinKitFadingCircle(size: 70,
          color: theme.colors.appPrimaryColor,
        );
  }
}