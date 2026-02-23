// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'filter_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FilterModel _$FilterModelFromJson(Map<String, dynamic> json) => _FilterModel(
  minAge: (json['minAge'] as num?)?.toInt() ?? 18,
  maxAge: (json['maxAge'] as num?)?.toInt() ?? 100,
  gender: json['gender'] == null
      ? const GenderFilter.all()
      : GenderFilter.fromJson(json['gender'] as Map<String, dynamic>),
);

Map<String, dynamic> _$FilterModelToJson(_FilterModel instance) =>
    <String, dynamic>{
      'minAge': instance.minAge,
      'maxAge': instance.maxAge,
      'gender': instance.gender,
    };

_All _$AllFromJson(Map<String, dynamic> json) =>
    _All($type: json['runtimeType'] as String?);

Map<String, dynamic> _$AllToJson(_All instance) => <String, dynamic>{
  'runtimeType': instance.$type,
};

_Male _$MaleFromJson(Map<String, dynamic> json) =>
    _Male($type: json['runtimeType'] as String?);

Map<String, dynamic> _$MaleToJson(_Male instance) => <String, dynamic>{
  'runtimeType': instance.$type,
};

_Female _$FemaleFromJson(Map<String, dynamic> json) =>
    _Female($type: json['runtimeType'] as String?);

Map<String, dynamic> _$FemaleToJson(_Female instance) => <String, dynamic>{
  'runtimeType': instance.$type,
};
