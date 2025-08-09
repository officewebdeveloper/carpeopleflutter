import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../domain/entities/admin.dart';

class AdminModel extends Admin {
  const AdminModel({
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
  }) : super(
          accessLevel: accessLevel,
          created: created,
          email: email,
          fullName: fullName,
          id: id,
          lastUseTime: lastUseTime,
          phoneNumber: phoneNumber,
          profileImageAddress: profileImageAddress,
          updated: updated,
          username: username,
        );

  factory AdminModel.fromRawJson(String str) =>
      AdminModel.fromJson(json.decode(str));

  factory AdminModel.fromJson(Map<String, dynamic> json) => AdminModel(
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
