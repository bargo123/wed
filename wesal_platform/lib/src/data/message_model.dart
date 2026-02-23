import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'message_model.freezed.dart';
part 'message_model.g.dart';

@freezed
sealed class MessageModel with _$MessageModel {
  const factory MessageModel({
    required String id,
    required String senderId,
    required String receiverId,
    required String message,
    required DateTime timestamp,
    @Default(false) bool isRead,
    @Default(MessageType.text()) MessageType messageType,
    String? imageUrl,
    String? audioUrl,
  }) = _MessageModel;

  factory MessageModel.fromJson(Map<String, dynamic> json) =>
      _$MessageModelFromJson(json);
}

@freezed
sealed class MessageType with _$MessageType {
  const factory MessageType.text() = _Text;
  const factory MessageType.image() = _Image;
  const factory MessageType.audio() = _Audio;
  const factory MessageType.video() = _Video;

  factory MessageType.fromJson(Map<String, dynamic> json) =>
      _$MessageTypeFromJson(json);
}

class MessageModelX {
  static Map<String, dynamic> toFirestore(MessageModel message) {
    return {
      'id': message.id,
      'senderId': message.senderId,
      'receiverId': message.receiverId,
      'message': message.message,
      'timestamp': Timestamp.fromDate(message.timestamp),
      'isRead': message.isRead,
      'messageType': message.messageType.when(
        text: () => 'text',
        image: () => 'image',
        audio: () => 'audio',
        video: () => 'video',
      ),
      'imageUrl': message.imageUrl,
      'audioUrl': message.audioUrl,
    };
  }

  static MessageModel fromFirestore(Map<String, dynamic> data) {
    return MessageModel(
      id: data['id'] ?? '',
      senderId: data['senderId'] ?? '',
      receiverId: data['receiverId'] ?? '',
      message: data['message'] ?? '',
      timestamp: (data['timestamp'] as Timestamp?)?.toDate() ?? DateTime.now(),
      isRead: data['isRead'] ?? false,
      messageType: _parseMessageType(data['messageType']),
      imageUrl: data['imageUrl'],
      audioUrl: data['audioUrl'],
    );
  }

  static MessageType _parseMessageType(String? type) {
    switch (type) {
      case 'image':
        return const MessageType.image();
      case 'audio':
        return const MessageType.audio();
      case 'video':
        return const MessageType.video();
      default:
        return const MessageType.text();
    }
  }
}
