import 'dart:convert';

import 'package:equatable/equatable.dart';

import '../../../../core/util/time_util.dart';

class Admin extends Equatable {
  const Admin({
    required this.id,
    required this.created,
    required this.updated,
    required this.lastUseTime,
    required this.phoneNumber,
    required this.email,
    required this.fullName,
    required this.profileImageAddress,
    required this.username,
    required this.accessLevel,
  });

  final String? id;
  final DateTime? created;
  final DateTime? updated;
  final String? lastUseTime;
  final String? phoneNumber;
  final String? email;
  final String? fullName;
  final String? profileImageAddress;
  final String? username;
  final num? accessLevel;

  Admin copyWith({
    String? id,
    DateTime? created,
    DateTime? updated,
    String? lastUseTime,
    String? phoneNumber,
    String? email,
    String? fullName,
    String? profileImageAddress,
    String? username,
    num? accessLevel,
  }) =>
      Admin(
        id: id ?? this.id,
        created: created ?? this.created,
        updated: updated ?? this.updated,
        lastUseTime: lastUseTime ?? this.lastUseTime,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        email: email ?? this.email,
        fullName: fullName ?? this.fullName,
        profileImageAddress: profileImageAddress ?? this.profileImageAddress,
        username: username ?? this.username,
        accessLevel: accessLevel ?? this.accessLevel,
      );

  factory Admin.fromRawJson(String str) => Admin.fromJson(json.decode(str));

  String toRawJson() => json.encode(toJson());

  factory Admin.fromJson(Map<String, dynamic> json) => Admin(
        id: json["id"],
        created: TimeUtil.parse(json["created"]),
        updated: TimeUtil.parse(json["updated"]),
        lastUseTime: json["lastUseTime"],
        phoneNumber: json["phoneNumber"],
        email: json["email"],
        fullName: json["fullName"],
        profileImageAddress: json["profileImageAddress"],
        username: json["username"],
        accessLevel: json["accessLevel"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "created": created!.toIso8601String(),
        "updated": updated!.toIso8601String(),
        "lastUseTime": lastUseTime,
        "phoneNumber": phoneNumber,
        "email": email,
        "fullName": fullName,
        "profileImageAddress": profileImageAddress,
        "username": username,
        "accessLevel": accessLevel,
      };

  @override
  List<Object?> get props => [
        id,
        created,
        updated,
        lastUseTime,
        phoneNumber,
        email,
        fullName,
        profileImageAddress,
        username,
        accessLevel,
      ];
}
