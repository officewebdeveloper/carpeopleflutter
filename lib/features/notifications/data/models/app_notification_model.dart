import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../../home/data/models/car_ad_model.dart';
import '../../../profile/data/models/user_model.dart';
import '../../../support/data/models/ticket_model.dart';
import '../../../swap/data/models/swap_request_model.dart';
import '../../domain/entities/app_notification.dart';

List<AppNotificationModel> notificationModelListFromJson(String str) =>
    List<AppNotificationModel>.from(
        json.decode(str).map((x) => AppNotificationModel.fromJson(x)));

class AppNotificationModel extends AppNotification {
  const AppNotificationModel({
    CarAdModel? ad,
    NotifAdminModel? admin,
    String? body,
    DateTime? created,
    String? id,
    int? status,
    String? relationId,
    SwapRequestModel? swap,
    String? title,
    DateTime? updated,
    UserModel? senderUser,
    UserModel? receiverUser,
    TicketModel? ticket,
    num? notifPageId,
  }) : super(
          ad: ad,
          admin: admin,
          body: body,
          created: created,
          id: id,
          status: status,
          relationId: relationId,
          swap: swap,
          title: title,
          updated: updated,
          senderUser: senderUser,
          receiverUser: receiverUser,
          ticket: ticket,
          notifPageId: notifPageId,
        );

  factory AppNotificationModel.fromRawJson(String str) =>
      AppNotificationModel.fromJson(json.decode(str));

  factory AppNotificationModel.fromJson(Map<String, dynamic> json) =>
      AppNotificationModel(
        ad: json["ad"] != null ? CarAdModel.fromJson(json["ad"]) : null,
        admin: json["admin"] != null
            ? NotifAdminModel.fromJson(json["admin"])
            : null,
        body: json["body"],
        created:
            TimeUtil.parse(json["created"] ?? DateTime.now().toIso8601String()),
        id: json["id"],
        status: json["status"],
        relationId: json["relation_id"],
        swap: json["swap"] != null
            ? SwapRequestModel.fromJson(json["swap"])
            : null,
        title: json["title"],
        updated:
            TimeUtil.parse(json["updated"] ?? DateTime.now().toIso8601String()),
        senderUser: json["senderUser"] != null
            ? UserModel.fromJson(json["senderUser"])
            : null,
        receiverUser: json["receiverUser"] != null
            ? UserModel.fromJson(json["receiverUser"])
            : null,
        ticket: json["ticket"] != null
            ? TicketModel.fromJson(json["ticket"])
            : null,
        notifPageId: json["notifPageId"],
      );

  @override
  List<Object?> get props => [
        ad,
        admin,
        body,
        created,
        id,
        status,
        swap,
        title,
        updated,
        senderUser,
        receiverUser,
        ticket,
      ];
}

class NotifAdminModel extends NotifAdmin {
  const NotifAdminModel({
    int? accessLevel,
    DateTime? created,
    String? email,
    String? fullName,
    String? id,
    DateTime? lastUseTime,
    String? phoneNumber,
    String? profileImageAddress,
    DateTime? updated,
    String? username,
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

  factory NotifAdminModel.fromRawJson(String str) =>
      NotifAdminModel.fromJson(json.decode(str));

  factory NotifAdminModel.fromJson(Map<String, dynamic> json) =>
      NotifAdminModel(
        accessLevel: json["accessLevel"],
        created:
            TimeUtil.parse(json["created"] ?? DateTime.now().toIso8601String()),
        email: json["email"],
        fullName: json["fullName"],
        id: json["id"],
        lastUseTime: TimeUtil.parse(
            json["lastUseTime"] ?? DateTime.now().toIso8601String()),
        phoneNumber: json["phoneNumber"],
        profileImageAddress: json["profileImageAddress"],
        updated:
            TimeUtil.parse(json["updated"] ?? DateTime.now().toIso8601String()),
        username: json["username"],
      );

  @override
  List<Object?> get props => [
        accessLevel,
        created,
        email,
        fullName,
        id,
        lastUseTime,
        phoneNumber,
        profileImageAddress,
        updated,
        username,
      ];
}
