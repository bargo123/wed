// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_details_info_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserDetailsInfoModel _$UserDetailsInfoModelFromJson(
  Map<String, dynamic> json,
) => _UserDetailsInfoModel(
  name: json['name'] as String?,
  dateOfBirth: json['dateOfBirth'] as String?,
  gender: json['gender'] as String?,
  height: json['height'] as String?,
  weight: json['weight'] as String?,
  smoker: json['smoker'] as String?,
  maritalStatus: json['maritalStatus'] as String?,
  educationalLevel: json['educationalLevel'] as String?,
  religion: json['religion'] as String?,
  marriageType: json['marriageType'] as String?,
  tribeMembership: json['tribeMembership'] as String?,
  jobLevel: json['jobLevel'] as String?,
  livingArrangement: json['livingArrangement'] as String?,
  preferredLanguage: json['preferredLanguage'] as String?,
  incomeLevel: json['incomeLevel'] as String?,
  reproductionAfterMarriage: json['reproductionAfterMarriage'] as String?,
  wifeWorkPermission: json['wifeWorkPermission'] as String?,
  prayerFrequency: json['prayerFrequency'] as String?,
  hobbies:
      (json['hobbies'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  education: json['education'] as String?,
  accubation: json['accubation'] as String?,
  images:
      (json['images'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  mainImage: json['mainImage'] as String?,
  avatar: json['avatar'] as String?,
  marriageTimeline: json['marriageTimeline'] as String?,
  seriousIntentVerified: json['seriousIntentVerified'] as bool? ?? false,
  marriageIntentStatement: json['marriageIntentStatement'] as String?,
);

Map<String, dynamic> _$UserDetailsInfoModelToJson(
  _UserDetailsInfoModel instance,
) => <String, dynamic>{
  'name': instance.name,
  'dateOfBirth': instance.dateOfBirth,
  'gender': instance.gender,
  'height': instance.height,
  'weight': instance.weight,
  'smoker': instance.smoker,
  'maritalStatus': instance.maritalStatus,
  'educationalLevel': instance.educationalLevel,
  'religion': instance.religion,
  'marriageType': instance.marriageType,
  'tribeMembership': instance.tribeMembership,
  'jobLevel': instance.jobLevel,
  'livingArrangement': instance.livingArrangement,
  'preferredLanguage': instance.preferredLanguage,
  'incomeLevel': instance.incomeLevel,
  'reproductionAfterMarriage': instance.reproductionAfterMarriage,
  'wifeWorkPermission': instance.wifeWorkPermission,
  'prayerFrequency': instance.prayerFrequency,
  'hobbies': instance.hobbies,
  'education': instance.education,
  'accubation': instance.accubation,
  'images': instance.images,
  'mainImage': instance.mainImage,
  'avatar': instance.avatar,
  'marriageTimeline': instance.marriageTimeline,
  'seriousIntentVerified': instance.seriousIntentVerified,
  'marriageIntentStatement': instance.marriageIntentStatement,
};
