import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/src/presentation/profile/bloc/profile_bloc.dart';
import 'package:wesal_ui_system/components/wesal_button.dart';
import 'package:wesal_ui_system/components/wesal_radio_button.dart';
import 'package:wesal_ui_system/theme/wesal_theme.dart';
import 'package:wesal_ui_system/typography/text_style.dart';
import 'package:wesal_ui_system/typography/wesal_text.dart';

class SelectionBottomSheet extends StatefulWidget {
  const SelectionBottomSheet({
    super.key,
    required this.title,
    required this.options,
    required this.firebaseKey,
    this.initialValue,
    this.translations,
  });

  final String title;
  final List<String> options;
  final String firebaseKey;
  final String? initialValue;
  final Map<String, String>? translations;

  @override
  State<SelectionBottomSheet> createState() => _SelectionBottomSheetState();
}

class _SelectionBottomSheetState extends State<SelectionBottomSheet> {
  late String selectedValue;

  @override
  void initState() {
    super.initState();
    selectedValue = widget.initialValue ?? widget.options.first;
  }

  String _getDisplayText(String value) {
    if (widget.translations != null && widget.translations!.containsKey(value)) {
      return widget.translations![value]!;
    }
    return value;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = WesalLocalization.of(context);
    final theme = WesalTheme.of(context);
    
    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title
          WesalText(
            widget.title,
            style: WesalTextStyles.header20Bold,
            textColor: theme.colors.blackColor,
          ),
          SizedBox(height: 20),
          
          // Radio buttons for each option
          ...widget.options.map((option) => Column(
            children: [
              WesalRadioButton(
                text: _getDisplayText(option),
                groupValue: selectedValue,
                value: option,
                onChange: (value) {
                  setState(() {
                    selectedValue = value;
                  });
                },
              ),
              SizedBox(height: 15),
            ],
          )),
          
          SizedBox(height: 20),

          BlocBuilder<ProfileBloc, ProfileState>(
            builder: (context, state) {
              return Row(
                children: [
                  Expanded(
                    child: WesalButton(
                      buttonLabel: l10n.submit,
                      buttonCallBack: () {
                        if (widget.initialValue != selectedValue) {
                          context.read<ProfileBloc>().add(
                            ProfileEvent.updateUserValueByKey(
                              key: widget.firebaseKey,
                              value: selectedValue,
                            ),
                          );
                        }
                        Navigator.of(context).pop();
                      },
                      buttonColor: theme.colors.appPrimaryColor,
                    ),
                  ),
                  SizedBox(width: 20),

                  Expanded(
                    child: WesalButton(
                      buttonLabel: l10n.remove,
                      labelColor: theme.colors.whiteColor,
                      buttonCallBack: () {
                        context.read<ProfileBloc>().add(
                          ProfileEvent.updateUserValueByKey(
                            key: widget.firebaseKey,
                            value: null,
                          ),
                        );
                        Navigator.of(context).pop();
                      },
                      buttonColor: theme.colors.redColor,
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
