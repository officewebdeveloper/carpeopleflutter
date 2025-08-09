import 'dart:convert';

class ChatDataModel {
  ChatDataModel({
    required this.username,
    required this.userImage,
    required this.chatId,
    required this.userId,
    required this.userUUID,
    required this.myId,
    required this.myUUID,
  });

  final String username;
  final String userImage;
  final String chatId;
  final String userId;
  final String userUUID;
  final String myId;
  final String myUUID;

  ChatDataModel copyWith({
    String? username,
    String? userImage,
    String? chatId,
    String? userId,
    String? myId,
    String? myUUID,
    String? userUUID,
  }) =>
      ChatDataModel(
        username: username ?? this.username,
        userImage: userImage ?? this.userImage,
        chatId: chatId ?? this.chatId,
        userId: userId ?? this.userId,
        userUUID: userUUID ?? this.userUUID,
        myId: myId ?? this.myId,
        myUUID: myUUID ?? this.myUUID,
      );

  factory ChatDataModel.fromJson(String str) =>
      ChatDataModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ChatDataModel.fromMap(Map<String, dynamic> json) => ChatDataModel(
        username: json["username"],
        userImage: json["userImage"],
        chatId: json["chatId"],
        userId: json["userId"],
        userUUID: json["userUUID"],
        myId: json["myId"],
        myUUID: json["myUUID"],
      );

  Map<String, dynamic> toMap() => {
        "username": username,
        "userImage": userImage,
        "chatId": chatId,
        "userId": userId,
        "userUUID": userUUID,
        "myId": myId,
        "myUUID": myUUID,
      };
}
