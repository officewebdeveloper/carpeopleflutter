import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

class MessageDeleteRequestModel extends Equatable {
  final String? messageDeleteRequestId;
  final String? chatRoomId;
  final String? userId;
  final bool? isDone;
  final FieldValue? createdAt;
  final FieldValue? updatedAt;

  const MessageDeleteRequestModel({
    required this.messageDeleteRequestId,
    required this.chatRoomId,
    required this.userId,
    required this.isDone,
    required this.createdAt,
    required this.updatedAt,
  });

  Map<String, Object?> toJson() => {
        "MessageDeleteRequestId": messageDeleteRequestId,
        "ChatRoomId": chatRoomId,
        "UserId": userId,
        "IsDone": isDone,
        "CreatedAt": createdAt,
        "UpdatedAt": updatedAt,
      };

  @override
  List<Object?> get props => [
        messageDeleteRequestId,
        chatRoomId,
        userId,
        isDone,
        createdAt,
        updatedAt,
      ];
}
