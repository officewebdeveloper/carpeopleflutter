// ignore_for_file: unnecessary_this

import 'dart:convert';

import 'package:equatable/equatable.dart';

import '../../../home/domain/entities/car_ad.dart';
import '../../../profile/domain/entities/er_transaction.dart';
import '../../../profile/domain/entities/user.dart';

class SwapRequest extends Equatable {
  const SwapRequest({
    required this.id,
    required this.created,
    required this.updated,
    required this.senderSwapAdReq,
    required this.receiverSwapAdReq,
    required this.status,
    required this.fromToDates,
    required this.fromToTime,
    required this.senderTransaction,
    required this.receiverTransaction,
    required this.swapDays,
    required this.extendDays,
    required this.totalDays,
    required this.perDayReceiverIncome,
    required this.perDaySenderIncome,
    required this.totalReceiverIncome,
    required this.totalSenderIncome,
    required this.totalReceiverExtendIncome,
    required this.totalSenderExtendIncome,
    required this.totalCommission,
    required this.swapExtendTime,
    required this.swapLocationRes,
    required this.swappyTotalComission,
    required this.extendDaysTotalCommission,
  });

  final String? id;
  final DateTime? created;
  final DateTime? updated;
  final CarAd? senderSwapAdReq;
  final CarAd? receiverSwapAdReq;
  final num? status;
  final List<FromTo>? fromToDates;
  final num? fromToTime;
  final ErTransaction? senderTransaction;
  final ErTransaction? receiverTransaction;
  final num? swapDays;
  final num? extendDays;
  final num? totalDays;
  final num? perDayReceiverIncome;
  final num? perDaySenderIncome;
  final num? totalReceiverIncome;
  final num? totalSenderIncome;
  final num? totalReceiverExtendIncome;
  final num? totalSenderExtendIncome;
  final num? totalCommission;
  final num? swappyTotalComission;
  final num? extendDaysTotalCommission;
  final List<SwapExtendTime>? swapExtendTime;
  final List<SwapLocationRe>? swapLocationRes;

  SwapRequest copyWith({
    String? id,
    DateTime? created,
    DateTime? updated,
    CarAd? senderSwapAdReq,
    CarAd? receiverSwapAdReq,
    dynamic status,
    List<FromTo>? fromToDates,
    num? fromToTime,
    ErTransaction? senderTransaction,
    ErTransaction? receiverTransaction,
    num? swapDays,
    num? extendDays,
    num? totalDays,
    num? perDayReceiverIncome,
    num? perDaySenderIncome,
    num? totalReceiverIncome,
    num? totalSenderIncome,
    num? totalReceiverExtendIncome,
    num? totalSenderExtendIncome,
    num? totalCommission,
    num? swappyTotalComission,
    num? extendDaysTotalCommission,
    List<SwapExtendTime>? swapExtendTime,
    List<SwapLocationRe>? swapLocationRes,
  }) =>
      SwapRequest(
        id: id ?? this.id,
        created: created ?? this.created,
        updated: updated ?? this.updated,
        senderSwapAdReq: senderSwapAdReq ?? this.senderSwapAdReq,
        receiverSwapAdReq: receiverSwapAdReq ?? this.receiverSwapAdReq,
        status: status ?? this.status,
        fromToDates: fromToDates ?? this.fromToDates,
        fromToTime: fromToTime ?? this.fromToTime,
        senderTransaction: senderTransaction ?? this.senderTransaction,
        receiverTransaction: receiverTransaction ?? this.receiverTransaction,
        swapDays: swapDays ?? this.swapDays,
        extendDays: extendDays ?? this.extendDays,
        totalDays: totalDays ?? this.totalDays,
        perDayReceiverIncome: perDayReceiverIncome ?? this.perDayReceiverIncome,
        perDaySenderIncome: perDaySenderIncome ?? this.perDaySenderIncome,
        totalReceiverIncome: totalReceiverIncome ?? this.totalReceiverIncome,
        totalSenderIncome: totalSenderIncome ?? this.totalSenderIncome,
        totalReceiverExtendIncome:
            totalReceiverExtendIncome ?? this.totalReceiverExtendIncome,
        totalSenderExtendIncome:
            totalSenderExtendIncome ?? this.totalSenderExtendIncome,
        totalCommission: totalCommission ?? this.totalCommission,
        swapExtendTime: swapExtendTime ?? this.swapExtendTime,
        swapLocationRes: swapLocationRes ?? this.swapLocationRes,
        swappyTotalComission: swappyTotalComission ?? this.swappyTotalComission,
        extendDaysTotalCommission:
            extendDaysTotalCommission ?? this.extendDaysTotalCommission,
      );

  @override
  List<Object?> get props => [
        id,
        created,
        updated,
        senderSwapAdReq,
        receiverSwapAdReq,
        status,
        fromToDates,
        fromToTime,
        senderTransaction,
        receiverTransaction,
        swapDays,
        extendDays,
        totalDays,
        perDayReceiverIncome,
        perDaySenderIncome,
        totalReceiverIncome,
        totalSenderIncome,
        totalCommission,
        swapExtendTime,
        swapLocationRes,
        swappyTotalComission,
        extendDaysTotalCommission,
      ];
}

class SwapLocationRe extends Equatable {
  const SwapLocationRe({
    required this.id,
    required this.created,
    required this.updated,
    required this.status,
    required this.address,
    required this.senderUser,
    required this.receiverUser,
  });

  final String? id;
  final DateTime? created;
  final DateTime? updated;
  final num? status;
  final Address? address;
  final User? senderUser;
  final User? receiverUser;

  SwapLocationRe copyWith({
    String? id,
    DateTime? created,
    DateTime? updated,
    num? status,
    Address? address,
    User? senderUser,
    User? receiverUser,
  }) =>
      SwapLocationRe(
        id: id ?? this.id,
        created: created ?? this.created,
        updated: updated ?? this.updated,
        status: status ?? this.status,
        address: address ?? this.address,
        senderUser: senderUser ?? this.senderUser,
        receiverUser: receiverUser ?? this.receiverUser,
      );

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "id": id,
        "created": created!.toIso8601String(),
        "updated": updated!.toIso8601String(),
        "status": status,
        "address": address!.toJson(),
      };

  @override
  List<Object?> get props => [
        id,
        created,
        updated,
        status,
        address,
        senderUser,
        receiverUser,
      ];
}

class Address extends Equatable {
  const Address({
    required this.id,
    required this.created,
    required this.updated,
    required this.verified,
    required this.ad,
    required this.user,
    required this.address,
    required this.latitude,
    required this.longitude,
  });

  final String? id;
  final DateTime? created;
  final DateTime? updated;
  final bool? verified;
  final dynamic ad;
  final dynamic user;
  final String? address;
  final double? latitude;
  final double? longitude;

  Address copyWith({
    String? id,
    DateTime? created,
    DateTime? updated,
    bool? verified,
    dynamic user,
    dynamic ad,
    String? address,
    double? latitude,
    double? longitude,
  }) =>
      Address(
        id: id ?? this.id,
        created: created ?? this.created,
        updated: updated ?? this.updated,
        verified: verified ?? this.verified,
        ad: ad ?? this.ad,
        user: user ?? this.user,
        address: address ?? this.address,
        latitude: latitude ?? this.latitude,
        longitude: longitude ?? this.longitude,
      );

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "id": id,
        "created": created!.toIso8601String(),
        "updated": updated!.toIso8601String(),
        "verified": verified,
        "ad": ad,
        "user": user,
        "address": address,
        "latitude": latitude,
        "longitude": longitude,
      };

  @override
  List<Object?> get props => [
        id,
        created,
        updated,
        verified,
        ad,
        user,
        address,
        latitude,
        longitude,
      ];
}

class SwapExtendTime extends Equatable {
  const SwapExtendTime({
    required this.id,
    required this.created,
    required this.updated,
    required this.verified,
    required this.status,
    required this.fromToDates,
    required this.senderId,
    required this.receiverId,
    required this.senderTransaction,
    required this.receiverTransaction,
  });

  final String? id;
  final DateTime? created;
  final DateTime? updated;
  final bool? verified;
  final num? status;
  final FromTo? fromToDates;
  final String? senderId;
  final String? receiverId;
  final ErTransaction? senderTransaction;
  final ErTransaction? receiverTransaction;

  SwapExtendTime copyWith({
    String? id,
    DateTime? created,
    DateTime? updated,
    bool? verified,
    num? status,
    FromTo? fromToDates,
    String? senderId,
    String? receiverId,
    ErTransaction? senderTransaction,
    ErTransaction? receiverTransaction,
  }) =>
      SwapExtendTime(
        id: id ?? this.id,
        created: created ?? this.created,
        updated: updated ?? this.updated,
        verified: verified ?? this.verified,
        status: status ?? this.status,
        fromToDates: fromToDates ?? this.fromToDates,
        receiverId: receiverId ?? this.receiverId,
        senderId: senderId ?? this.senderId,
        senderTransaction: senderTransaction ?? this.senderTransaction,
        receiverTransaction: receiverTransaction ?? this.receiverTransaction,
      );

  @override
  String toString() {
    return "from: ${this.fromToDates!.from!.toIso8601String()}\nto: ${this.fromToDates!.to!.toIso8601String()}";
  }

  @override
  List<Object?> get props => [
        id,
        created,
        updated,
        verified,
        status,
        fromToDates,
      ];
}
