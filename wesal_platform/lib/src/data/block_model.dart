import 'package:freezed_annotation/freezed_annotation.dart';

part 'block_model.freezed.dart';
part 'block_model.g.dart';

@freezed
sealed class BlockModel with _$BlockModel {
  const factory BlockModel({
    required String blockedUserId,
    required String blockedByUserId,
    required DateTime blockedAt,
    String? reason,
  }) = _BlockModel;

  factory BlockModel.fromJson(Map<String, dynamic> json) =>
      _$BlockModelFromJson(json);
}




