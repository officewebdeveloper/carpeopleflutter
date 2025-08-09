
import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class ChatListModel {
  ChatListModel({
    required this.hasNewMessage,
    required this.lastMessage,
    required this.lastMessageTime,
    required this.userId,
    required this.userUUID,
    required this.userName,
    required this.userImage,
  });

  final bool? hasNewMessage;
  final String? lastMessage;
  final Timestamp? lastMessageTime;
  final String? userId;
  final String? userUUID;
  final String? userName;
  final String? userImage;

  ChatListModel copyWith({
    bool? hasNewMessage,
    String? lastMessage,
    Timestamp? lastMessageTime,
    String? userId,
    String? userName,
    String? userImage,
    String? userUUID,
  }) =>
      ChatListModel(
        hasNewMessage: hasNewMessage ?? this.hasNewMessage,
        lastMessage: lastMessage ?? this.lastMessage,
        lastMessageTime: lastMessageTime ?? this.lastMessageTime,
        userId: userId ?? this.userId,
        userName: userName ?? this.userName,
        userImage: userImage ?? this.userImage,
        userUUID: userUUID ?? this.userUUID,
      );

  factory ChatListModel.fromJson(String str) =>
      ChatListModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ChatListModel.fromMap(Map<String, dynamic> json) => ChatListModel(
        hasNewMessage: json["hasNewMessage"],
        lastMessage: json["lastMessage"],
        lastMessageTime: json["lastMessageTime"],
        userId: json["userId"],
        userName: json["userName"],
        userImage: json["userImage"],
        userUUID: json["userUUID"],
      );

  Map<String, dynamic> toMap() => {
        "hasNewMessage": hasNewMessage,
        "lastMessage": lastMessage,
        "lastMessageTime": lastMessageTime,
        "userId": userId,
        "userName": userName,
        "userImage": userImage,
        "userUUID": userUUID,
      };
}
