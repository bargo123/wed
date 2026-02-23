// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'block_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BlockModel _$BlockModelFromJson(Map<String, dynamic> json) => _BlockModel(
  blockedUserId: json['blockedUserId'] as String,
  blockedByUserId: json['blockedByUserId'] as String,
  blockedAt: DateTime.parse(json['blockedAt'] as String),
  reason: json['reason'] as String?,
);

Map<String, dynamic> _$BlockModelToJson(_BlockModel instance) =>
    <String, dynamic>{
      'blockedUserId': instance.blockedUserId,
      'blockedByUserId': instance.blockedByUserId,
      'blockedAt': instance.blockedAt.toIso8601String(),
      'reason': instance.reason,
    };
