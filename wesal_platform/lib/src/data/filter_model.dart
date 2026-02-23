import 'package:freezed_annotation/freezed_annotation.dart';

part 'filter_model.freezed.dart';
part 'filter_model.g.dart';

@freezed
sealed class FilterModel with _$FilterModel {
  const factory FilterModel({
    @Default(18) int minAge,
    @Default(100) int maxAge,
    @Default(GenderFilter.all()) GenderFilter gender,
  }) = _FilterModel;

  factory FilterModel.fromJson(Map<String, dynamic> json) =>
      _$FilterModelFromJson(json);
}

@freezed
sealed class GenderFilter with _$GenderFilter {
  const factory GenderFilter.all() = _All;
  const factory GenderFilter.male() = _Male;
  const factory GenderFilter.female() = _Female;

  factory GenderFilter.fromJson(Map<String, dynamic> json) =>
      _$GenderFilterFromJson(json);
}

extension GenderFilterExtension on GenderFilter {
  String get displayName {
    return when(
      all: () => 'All',
      male: () => 'Male',
      female: () => 'Female',
    );
  }

  String get value {
    return when(
      all: () => 'all',
      male: () => 'male',
      female: () => 'female',
    );
  }

  static GenderFilter fromString(String value) {
    switch (value.toLowerCase()) {
      case 'male':
        return const GenderFilter.male();
      case 'female':
        return const GenderFilter.female();
      default:
        return const GenderFilter.all();
    }
  }
}
