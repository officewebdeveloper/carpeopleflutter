import 'package:cloud_firestore/cloud_firestore.dart';

class ChatRoomModel {
  ChatRoomModel({
    required this.chatRoomId,
    required this.usersInChat,
    required this.usersId,
    required this.usersBackendId,
    required this.createdAt,
    required this.updatedAt,
  });

  final String? chatRoomId;
  final List<dynamic>? usersInChat;
  final List<dynamic>? usersId;
  final List<dynamic>? usersBackendId;
  final dynamic createdAt;
  final dynamic updatedAt;

  ChatRoomModel copyWith({
    String? chatRoomId,
    List<dynamic>? usersInChat,
    List<dynamic>? usersId,
    List<dynamic>? usersBackendId,
    dynamic createdAt,
    dynamic updatedAt,
  }) =>
      ChatRoomModel(
        chatRoomId: chatRoomId ?? this.chatRoomId,
        usersInChat: usersInChat ?? this.usersInChat,
        usersId: usersId ?? this.usersId,
        usersBackendId: usersBackendId ?? this.usersBackendId,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  ChatRoomModel.fromJson(Map<String, dynamic> json)
      : this(
          chatRoomId: json["ChatRoomId"] as String?,
          usersInChat: json["UsersInChat"] as List<dynamic>?,
          usersId: json["UsersId"] as List<dynamic>?,
          usersBackendId: json["UsersBackendId"] as List<dynamic>?,
          createdAt: json["CreatedAt"] as Timestamp?,
          updatedAt: json["UpdatedAt"] as Timestamp?,
        );

  Map<String, Object?> toJson() => {
        "ChatRoomId": chatRoomId,
        "UsersInChat": usersInChat,
        "UsersId": usersId,
        "UsersBackendId": usersBackendId,
        "CreatedAt": createdAt,
        "UpdatedAt": updatedAt,
      };
}
