import 'package:freezed_annotation/freezed_annotation.dart';
part 'user_details_info_model.g.dart';
part 'user_details_info_model.freezed.dart';

@freezed
sealed class UserDetailsInfoModel with _$UserDetailsInfoModel {
  const factory UserDetailsInfoModel({
    String? name,
    String? dateOfBirth,
    String? gender,
    String? height,
    String? weight,
    String? smoker,
    String? maritalStatus,
    String? educationalLevel,
    String? religion,
    String? marriageType,
    String? tribeMembership,
    String? jobLevel,
    String? livingArrangement,
    String? preferredLanguage,
    String? incomeLevel,
    String? reproductionAfterMarriage,
    String? wifeWorkPermission,
    String? prayerFrequency,
    @Default([]) List<String> hobbies,
    String? education,
    String? accubation,
    @Default([]) List<String> images,
    String? mainImage,
    String? avatar,
    // Marriage-focused fields to differentiate from dating apps
    String? marriageTimeline, // e.g., "within_6_months", "within_1_year", etc.
    @Default(false) bool seriousIntentVerified, // Verified serious intent for marriage
    String? marriageIntentStatement, // User's statement about their marriage intentions
  }) = _UserDetailsInfoModel;

  factory UserDetailsInfoModel.fromJson(Map<String, dynamic> json) =>
      _$UserDetailsInfoModelFromJson(json);
}
