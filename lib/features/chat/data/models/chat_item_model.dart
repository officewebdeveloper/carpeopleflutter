import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class ChatItemModel {
  ChatItemModel({
    required this.messageText,
    required this.timestamp,
    required this.senderId,
    required this.receiverId,
    required this.isSeen,
  });

  final String? messageText;
  final Timestamp? timestamp;
  final String? senderId;
  final String? receiverId;
  final bool? isSeen;

  ChatItemModel copyWith({
    String? messageText,
    Timestamp? timestamp,
    String? senderId,
    String? receiverId,
    bool? isSeen,
    String? userUUID,
  }) =>
      ChatItemModel(
        messageText: messageText ?? this.messageText,
        timestamp: timestamp ?? this.timestamp,
        senderId: senderId ?? this.senderId,
        receiverId: receiverId ?? this.receiverId,
        isSeen: isSeen ?? this.isSeen,
      );

  factory ChatItemModel.fromJson(String str) =>
      ChatItemModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory ChatItemModel.fromMap(Map<String, dynamic> json) => ChatItemModel(
        messageText: json["messageText"],
        timestamp: json["timestamp"],
        senderId: json["senderId"],
        receiverId: json["receiverId"],
        isSeen: json["isSeen"],
      );

  Map<String, dynamic> toMap() => {
        "messageText": messageText,
        "timestamp": timestamp,
        "senderId": senderId,
        "receiverId": receiverId,
        "isSeen": isSeen,
      };
}
