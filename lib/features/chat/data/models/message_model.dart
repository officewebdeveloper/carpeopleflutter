import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class Message extends Equatable {
  final String? messageId;
  final String? chatRoomId;
  final List<dynamic>? accessibleByUsers;
  final String? senderId;
  final String? receiverId;
  final String? message;
  final bool? isNotificationSent;
  final bool? isSeen;

  const Message({
    required this.messageId,
    required this.chatRoomId,
    required this.accessibleByUsers,
    required this.senderId,
    required this.receiverId,
    required this.message,
    required this.isNotificationSent,
    required this.isSeen,
  });

  @override
  List<Object?> get props => [
        messageId,
        chatRoomId,
        accessibleByUsers,
        senderId,
        receiverId,
        message,
        isNotificationSent,
        isSeen,
      ];
}

class MessageModel extends Message {
  final Timestamp? createdAt;
  final Timestamp? updatedAt;

  const MessageModel({
    required String? messageId,
    required String? chatRoomId,
    required List<dynamic>? accessibleByUsers,
    required String? senderId,
    required String? receiverId,
    required String? message,
    required bool? isNotificationSent,
    required bool? isSeen,
    required this.createdAt,
    required this.updatedAt,
  }) : super(
          messageId: messageId,
          chatRoomId: chatRoomId,
          accessibleByUsers: accessibleByUsers,
          senderId: senderId,
          receiverId: receiverId,
          message: message,
          isNotificationSent: isNotificationSent,
          isSeen: isSeen,
        );

  MessageModel.fromJson(Map<String, Object?> json)
      : this(
          messageId: json['MessageId'] as String?,
          chatRoomId: json["ChatRoomId"] as String?,
          accessibleByUsers: json["AccessibleByUsers"] as List<dynamic>?,
          senderId: json["SenderId"] as String?,
          receiverId: json["ReceiverId"] as String?,
          message: json["Message"] as String?,
          isNotificationSent: json["IsNotificationSent"] as bool?,
          isSeen: json["IsSeen"] as bool?,
          createdAt: json["CreatedAt"] as Timestamp?,
          updatedAt: json["UpdatedAt"] as Timestamp?,
        );

  Map<String, Object?> toJson() => {
        "MessageId": messageId,
        "ChatRoomId": chatRoomId,
        "AccessibleByUsers": accessibleByUsers,
        "SenderId": senderId,
        "ReceiverId": receiverId,
        "Message": message,
        "IsNotificationSent": isNotificationSent,
        "IsSeen": isSeen,
        "CreatedAt": createdAt,
        "UpdatedAt": updatedAt,
      };

  @override
  List<Object?> get props => [
        messageId,
        chatRoomId,
        accessibleByUsers,
        senderId,
        receiverId,
        message,
        isSeen,
        updatedAt,
        createdAt,
      ];
}

class MessageCreator extends Message {
  final FieldValue? createdAt;
  final FieldValue? updatedAt;

  const MessageCreator({
    required String? messageId,
    required String? chatRoomId,
    required List<dynamic>? accessibleByUsers,
    required String? senderId,
    required String? receiverId,
    required String? message,
    required bool? isNotificationSent,
    required bool? isSeen,
    required this.createdAt,
    required this.updatedAt,
  }) : super(
          messageId: messageId,
          chatRoomId: chatRoomId,
          accessibleByUsers: accessibleByUsers,
          senderId: senderId,
          receiverId: receiverId,
          message: message,
          isNotificationSent: isNotificationSent,
          isSeen: isSeen,
        );

  Map<String, Object?> toJson() => {
        "MessageId": messageId,
        "ChatRoomId": chatRoomId,
        "AccessibleByUsers": accessibleByUsers,
        "SenderId": senderId,
        "ReceiverId": receiverId,
        "Message": message,
        "IsNotificationSent": isNotificationSent,
        "IsSeen": isSeen,
        "CreatedAt": createdAt,
        "UpdatedAt": updatedAt,
      };

  @override
  List<Object?> get props => [
        messageId,
        chatRoomId,
        accessibleByUsers,
        senderId,
        receiverId,
        message,
        isSeen,
        updatedAt,
        createdAt,
      ];
}
