import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wesal/src/data/filter_model.dart';
import 'package:wesal/src/presentation/home/bloc/home_bloc.dart';
import 'package:wesal_ui_system/wesal_ui_system.dart';
import 'package:wesal/l10n/gen/wesal_localization.gen.dart';

class FilterBottomSheet extends StatefulWidget {
  final FilterModel currentFilter;

  const FilterBottomSheet({
    super.key,
    required this.currentFilter,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late FilterModel _currentFilter;

  @override
  void initState() {
    super.initState();
    _currentFilter = widget.currentFilter;
  }

  @override
  void didUpdateWidget(FilterBottomSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentFilter != widget.currentFilter) {
      _currentFilter = widget.currentFilter;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = WesalTheme.of(context);
    final l10n = WesalLocalization.of(context);
    
    return BlocListener<HomeBloc, HomeState>(
      listener: (context, state) {
        // Update the current filter when the bloc state changes
        if (state.filter != _currentFilter) {
          setState(() {
            _currentFilter = state.filter;
          });
        }
      },
      child: _buildContent(theme, l10n),
    );
  }

  Widget _buildContent(WesalThemeData theme, WesalLocalization l10n) {

    return Container(
      decoration: BoxDecoration(
        color: theme.colors.whiteColor,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: theme.colors.gray5,
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Title
          Padding(
            padding: const EdgeInsets.all(20),
            child: WesalText(
              l10n.filter_users,
              style: WesalTextStyles.subheader18SemiBold,
              textColor: theme.colors.blackColor,
            ),
          ),

          // Age Range Section
          _buildAgeRangeSection(theme, l10n),

          const SizedBox(height: 20),

          // Gender Section
          _buildGenderSection(theme, l10n),

          const SizedBox(height: 30),

          // Action Buttons
          _buildActionButtons(context, theme, l10n),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildAgeRangeSection(WesalThemeData theme, WesalLocalization l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WesalText(
            l10n.age_range,
            style: WesalTextStyles.base16.copyWith(
              color: theme.colors.blackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildAgeSelector(
                  l10n.min_age,
                  _currentFilter.minAge,
                  (value) => setState(() {
                    _currentFilter = _currentFilter.copyWith(minAge: value);
                  }),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildAgeSelector(
                  l10n.max_age,
                  _currentFilter.maxAge,
                  (value) => setState(() {
                    _currentFilter = _currentFilter.copyWith(maxAge: value);
                  }),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAgeSelector(String label, int value, Function(int) onChanged) {
    final theme = WesalTheme.of(context);
    
    // Ensure the value is within the valid range
    final validValue = value.clamp(18, 100);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        WesalText(
          label,
          style: WesalTextStyles.smallText12.copyWith(
            color: theme.colors.gray3,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: theme.colors.gray5),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButton<int>(
            value: validValue,
            isExpanded: true,
            underline: const SizedBox(),
            items: List.generate(83, (index) => index + 18)
                .map((age) => DropdownMenuItem<int>(
                      value: age,
                      child: WesalText(
                        age.toString(),
                        style: WesalTextStyles.base16,
                      ),
                    ))
                .toList(),
            onChanged: (value) {
              if (value != null) onChanged(value);
            },
          ),
        ),
      ],
    );
  }

  Widget _buildGenderSection(WesalThemeData theme, WesalLocalization l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WesalText(
            l10n.gender,
            style: WesalTextStyles.base16.copyWith(
              color: theme.colors.blackColor,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildGenderOption(
                  l10n.all,
                  const GenderFilter.all(),
                  theme,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildGenderOption(
                  l10n.male,
                  const GenderFilter.male(),
                  theme,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildGenderOption(
                  l10n.female,
                  const GenderFilter.female(),
                  theme,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGenderOption(String label, GenderFilter gender, WesalThemeData theme) {
    final isSelected = _currentFilter.gender == gender;
    
    return GestureDetector(
      onTap: () => setState(() {
        _currentFilter = _currentFilter.copyWith(gender: gender);
      }),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        decoration: BoxDecoration(
          color: isSelected ? theme.colors.appPrimaryColor : theme.colors.whiteColor,
          border: Border.all(
            color: isSelected ? theme.colors.appPrimaryColor : theme.colors.gray5,
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: WesalText(
            label,
            style: WesalTextStyles.base16.copyWith(
              color: isSelected ? theme.colors.whiteColor : theme.colors.blackColor,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, WesalThemeData theme, WesalLocalization l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: WesalButton(
              labelColor: theme.colors.whiteColor,
              buttonColor: theme.colors.gray2 ,
              buttonLabel: l10n.clear,
              buttonCallBack: () {
                context.read<HomeBloc>().add(const HomeEvent.clearFilter());
                Navigator.of(context).pop();
              },
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: WesalButton(
              labelColor: theme.colors.whiteColor,
              buttonColor: theme.colors.appPrimaryColor ,
              buttonLabel: l10n.apply_filter,
             buttonCallBack: () {  
                     context.read<HomeBloc>().add(HomeEvent.applyFilter(_currentFilter));
                Navigator.of(context).pop();
              },
            ),
          ),
        ],
      ),
    );
  }
}
