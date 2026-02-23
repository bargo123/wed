import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_holo_date_picker/date_picker.dart';
import 'package:flutter_holo_date_picker/date_picker_theme.dart';
import 'package:flutter_holo_date_picker/widget/date_picker_widget.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';
import 'package:wesal/src/presentation/singup/bloc/register_bloc.dart';
import 'package:wesal_ui_system/wesal_ui_system.dart';

class NameDatePage extends StatefulWidget {
  const NameDatePage({super.key});

  @override
  State<NameDatePage> createState() => _NameDatePageState();
}

class _NameDatePageState extends State<NameDatePage> {
  late TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController();
    
    // Listen to RegisterBloc state changes
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final registerBloc = context.read<RegisterBloc>();
      registerBloc.stream.listen((state) {
        print("NameDatePage: State changed, name: ${state.name}");
        if (state.name != null && state.name != _nameController.text) {
          print("NameDatePage: Updating controller with name: ${state.name}");
          _nameController.text = state.name!;
        }
      });
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = WesalLocalization.of(context);
    final theme = WesalTheme.of(context);

    return Padding(
      padding: const EdgeInsets.all(18.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WesalText(
            l10n.please_tell_us_your_name,
            textColor: theme.colors.gray1,
            style: WesalTextStyles.header20Bold,
          ),
          const SizedBox(height: 10),
          WesalTextField(
            hintText: l10n.enter_your_name,
            controller: _nameController,
            onChange: (name) {
              context.read<RegisterBloc>().add(RegisterEvent.nameChanged(name));
            },
          ),
          const SizedBox(height: 30),
          WesalText(
            l10n.what_is_your_date_of_birth,
            textColor: theme.colors.gray1,
            style: WesalTextStyles.header20Bold,
          ),
          DatePickerWidget(
            looping: true,
            lastDate: DateTime(DateTime.now().year, 12, 31),
            initialDate: DateTime(1950, 1, 1),
            dateFormat: "dd-MMM-yyyy",

            locale: DatePicker.localeFromString('en'),
            onChange: (DateTime newDate, _) {
              context.read<RegisterBloc>().add(
                RegisterEvent.dateOfBirthChanged(newDate.toIso8601String()),
              );
            },
            pickerTheme: DateTimePickerTheme(
              itemTextStyle: WesalTextStyles.secondary14.copyWith(
                color: theme.colors.blackColor,
              ),
              dividerColor: theme.colors.appPrimaryColor,
            ),
          ),
          Spacer(),
          BlocBuilder<RegisterBloc, RegisterState>(
            buildWhen: (previous, current) =>
                previous.isNamePageButtonEnabled !=
                current.isNamePageButtonEnabled,
            builder: (context, state) {
              return WesalButton(
                buttonLabel: l10n.continue_text,
                labelColor: theme.colors.whiteColor,
                buttonCallBack: () {
                  if (state.isNamePageButtonEnabled) {
                    context.read<RegisterBloc>().add(
                      const RegisterEvent.nextStep(),
                    );
                  }
                },
                buttonColor: state.isNamePageButtonEnabled
                    ? theme.colors.appPrimaryColor
                    : theme.colors.gray3,
              );
            },
          ),
        ],
      ),
    );
  }
}
