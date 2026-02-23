// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MessageModel _$MessageModelFromJson(Map<String, dynamic> json) =>
    _MessageModel(
      id: json['id'] as String,
      senderId: json['senderId'] as String,
      receiverId: json['receiverId'] as String,
      message: json['message'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      isRead: json['isRead'] as bool? ?? false,
      messageType: json['messageType'] == null
          ? const MessageType.text()
          : MessageType.fromJson(json['messageType'] as Map<String, dynamic>),
      imageUrl: json['imageUrl'] as String?,
      audioUrl: json['audioUrl'] as String?,
    );

Map<String, dynamic> _$MessageModelToJson(_MessageModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'senderId': instance.senderId,
      'receiverId': instance.receiverId,
      'message': instance.message,
      'timestamp': instance.timestamp.toIso8601String(),
      'isRead': instance.isRead,
      'messageType': instance.messageType,
      'imageUrl': instance.imageUrl,
      'audioUrl': instance.audioUrl,
    };

_Text _$TextFromJson(Map<String, dynamic> json) =>
    _Text($type: json['runtimeType'] as String?);

Map<String, dynamic> _$TextToJson(_Text instance) => <String, dynamic>{
  'runtimeType': instance.$type,
};

_Image _$ImageFromJson(Map<String, dynamic> json) =>
    _Image($type: json['runtimeType'] as String?);

Map<String, dynamic> _$ImageToJson(_Image instance) => <String, dynamic>{
  'runtimeType': instance.$type,
};

_Audio _$AudioFromJson(Map<String, dynamic> json) =>
    _Audio($type: json['runtimeType'] as String?);

Map<String, dynamic> _$AudioToJson(_Audio instance) => <String, dynamic>{
  'runtimeType': instance.$type,
};

_Video _$VideoFromJson(Map<String, dynamic> json) =>
    _Video($type: json['runtimeType'] as String?);

Map<String, dynamic> _$VideoToJson(_Video instance) => <String, dynamic>{
  'runtimeType': instance.$type,
};
