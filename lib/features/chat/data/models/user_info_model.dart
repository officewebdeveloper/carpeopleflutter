import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class UserInfoModel {
  UserInfoModel({
    required this.fcmToken,
    required this.uid,
    required this.userName,
    required this.userImage,
    required this.createdAt,
  });

  final String? fcmToken;
  final String? uid;
  final String? userName;
  final String? userImage;
  final Timestamp? createdAt;

  UserInfoModel copyWith({
    String? fcmToken,
    String? uid,
    String? userName,
    String? userImage,
    Timestamp? createdAt,
  }) =>
      UserInfoModel(
        fcmToken: fcmToken ?? this.fcmToken,
        uid: uid ?? this.uid,
        userName: userName ?? this.userName,
        userImage: userImage ?? this.userImage,
        createdAt: createdAt ?? this.createdAt,
      );

  factory UserInfoModel.fromJson(String str) =>
      UserInfoModel.fromMap(json.decode(str));

  String toJson() => json.encode(toMap());

  factory UserInfoModel.fromMap(Map<String, dynamic> json) => UserInfoModel(
        fcmToken: json["fcmToken"],
        uid: json["uid"],
        userName: json["userName"],
        userImage: json["userImage"],
        createdAt: json["createdAt"],
      );

  Map<String, dynamic> toMap() => {
        "fcmToken": fcmToken,
        "uid": uid,
        "userName": userName,
        "userImage": userImage,
        "createdAt": createdAt,
      };
}
