import 'dart:convert';

import 'package:equatable/equatable.dart';

import '../../../home/domain/entities/car_ad.dart';
import '../../../profile/domain/entities/user.dart';
import '../../../support/domain/entities/ticket.dart';
import '../../../swap/domain/entities/swap_request.dart';

class AppNotification extends Equatable {
  const AppNotification({
    required this.ad,
    required this.admin,
    required this.body,
    required this.created,
    required this.id,
    required this.status,
    required this.relationId,
    required this.swap,
    required this.title,
    required this.updated,
    required this.senderUser,
    required this.receiverUser,
    required this.ticket,
    required this.notifPageId,
  });

  final CarAd? ad;
  final NotifAdmin? admin;
  final String? body;
  final DateTime? created;
  final String? id;
  final int? status;
  final String? relationId;
  final SwapRequest? swap;
  final String? title;
  final DateTime? updated;
  final User? senderUser;
  final User? receiverUser;
  final Ticket? ticket;
  final num? notifPageId;

  AppNotification copyWith({
    CarAd? ad,
    NotifAdmin? admin,
    String? body,
    DateTime? created,
    String? id,
    int? status,
    String? relationId,
    SwapRequest? swap,
    String? title,
    DateTime? updated,
    User? senderUser,
    User? receiverUser,
    Ticket? ticket,
    num? notifPageId,
  }) =>
      AppNotification(
        ad: ad ?? this.ad,
        admin: admin ?? this.admin,
        body: body ?? this.body,
        created: created ?? this.created,
        id: id ?? this.id,
        status: status ?? this.status,
        relationId: relationId ?? this.relationId,
        swap: swap ?? this.swap,
        title: title ?? this.title,
        updated: updated ?? this.updated,
        senderUser: senderUser ?? this.senderUser,
        receiverUser: receiverUser ?? this.receiverUser,
        ticket: ticket ?? this.ticket,
        notifPageId: notifPageId ?? this.notifPageId,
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
        notifPageId,
      ];
}

enum NotifPage {
  noPage,
  ticketHistory,
  swapRequest,
  swapping,
  request,
  homePage,
  myAds,
  withdrawHistory,
}

extension NotitPageStatus on AppNotification {
  NotifPage get notifPage => notifPageId!.toInt().getNotifPageStatus();
}

extension NotifPageStatusParsing on int {
  NotifPage getNotifPageStatus() => _intToNotifPageStatus(this);
}

NotifPage _intToNotifPageStatus(int index) {
  return NotifPage.values.singleWhere((status) => status.index == index);
}

class NotifAdmin extends Equatable {
  const NotifAdmin({
    required this.accessLevel,
    required this.created,
    required this.email,
    required this.fullName,
    required this.id,
    required this.lastUseTime,
    required this.phoneNumber,
    required this.profileImageAddress,
    required this.updated,
    required this.username,
  });

  final int? accessLevel;
  final DateTime? created;
  final String? email;
  final String? fullName;
  final String? id;
  final DateTime? lastUseTime;
  final String? phoneNumber;
  final String? profileImageAddress;
  final DateTime? updated;
  final String? username;

  NotifAdmin copyWith({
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
  }) =>
      NotifAdmin(
        accessLevel: accessLevel ?? this.accessLevel,
        created: created ?? this.created,
        email: email ?? this.email,
        fullName: fullName ?? this.fullName,
        id: id ?? this.id,
        lastUseTime: lastUseTime ?? this.lastUseTime,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        profileImageAddress: profileImageAddress ?? this.profileImageAddress,
        updated: updated ?? this.updated,
        username: username ?? this.username,
      );
  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "accessLevel": accessLevel,
        "created": created!.toIso8601String(),
        "email": email,
        "fullName": fullName,
        "id": id,
        "lastUseTime": lastUseTime!.toIso8601String(),
        "phoneNumber": phoneNumber,
        "profileImageAddress": profileImageAddress,
        "updated": updated!.toIso8601String(),
        "username": username,
      };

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
