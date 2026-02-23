import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_info_model.freezed.dart';
part 'user_info_model.g.dart';

@freezed
sealed class UserInfoModel with _$UserInfoModel {
  factory UserInfoModel({
    required String name,
    required String mainImage,
    required String age,
    required String id,
    required String avatar,
    required String gender,
    @Default(false) bool isOnline,
    DateTime? lastSeen,
  }) = _UserInfoModel;

  factory UserInfoModel.fromJson(Map<String, dynamic> json) =>
      _$UserInfoModelFromJson(json);

  /// Custom fromJson factory that handles Firestore Timestamp
  factory UserInfoModel.fromFirestore(Map<String, dynamic> data) {
    DateTime? lastSeen;
    if (data['lastSeen'] != null) {
      if (data['lastSeen'] is Timestamp) {
        lastSeen = (data['lastSeen'] as Timestamp).toDate();
      } else if (data['lastSeen'] is String) {
        lastSeen = DateTime.parse(data['lastSeen'] as String);
      }
    }

    return UserInfoModel(
      name: data['name'] as String? ?? '',
      mainImage: data['mainImage'] as String? ?? '',
      age: data['age'] as String? ?? '',
      id: data['id'] as String? ?? '',
      avatar: data['avatar'] as String? ?? '',
      gender: data['gender'] as String? ?? '',
      isOnline: data['isOnline'] as bool? ?? false,
      lastSeen: lastSeen,
    );
  }
}
