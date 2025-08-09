import 'dart:convert' as convert;

import '../../../../core/util/time_util.dart';
import '../../../home/data/models/car_ad_model.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../../profile/data/models/er_transaction_model.dart';
import '../../../profile/data/models/user_model.dart';
import '../../domain/entities/swap_request.dart';

List<SwapRequestModel> swapRequestModelListFromJson(String str) =>
    List<SwapRequestModel>.from(
        convert.json.decode(str).map((x) => SwapRequestModel.fromJson(x)));

class SwapRequestModel extends SwapRequest {
  const SwapRequestModel({
    String? id,
    DateTime? created,
    DateTime? updated,
    CarAd? senderSwapAdReq,
    CarAd? receiverSwapAdReq,
    num? status,
    List<FromToModel>? fromToDates,
    num? fromToTime,
    ErTransactionModel? senderTransaction,
    ErTransactionModel? receiverTransaction,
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
    List<SwapExtendTimeModel>? swapExtendTime,
    List<SwapLocationReModel>? swapLocationRes,
  }) : super(
          id: id,
          created: created,
          updated: updated,
          senderSwapAdReq: senderSwapAdReq,
          receiverSwapAdReq: receiverSwapAdReq,
          status: status,
          senderTransaction: senderTransaction,
          receiverTransaction: receiverTransaction,
          swapDays: swapDays,
          extendDays: extendDays,
          totalDays: totalDays,
          perDayReceiverIncome: perDayReceiverIncome,
          perDaySenderIncome: perDaySenderIncome,
          totalReceiverIncome: totalReceiverIncome,
          totalSenderIncome: totalSenderIncome,
          totalReceiverExtendIncome: totalReceiverExtendIncome,
          totalSenderExtendIncome: totalSenderExtendIncome,
          totalCommission: totalCommission,
          swapExtendTime: swapExtendTime,
          swapLocationRes: swapLocationRes,
          fromToDates: fromToDates,
          fromToTime: fromToTime,
          swappyTotalComission: swappyTotalComission,
          extendDaysTotalCommission: extendDaysTotalCommission,
        );

  factory SwapRequestModel.fromRawJson(String str) =>
      SwapRequestModel.fromJson(convert.json.decode(str));

  factory SwapRequestModel.fromJson(Map<String, dynamic> json) {
    return SwapRequestModel(
      id: json["id"],
      created: TimeUtil.parse(json["created"]),
      updated: TimeUtil.parse(json["updated"]),
      senderSwapAdReq: json["senderSwapAdReq"] == null
          ? null
          : CarAdModel.fromJson(json["senderSwapAdReq"]),
      receiverSwapAdReq: json["receiverSwapAdReq"] == null
          ? null
          : CarAdModel.fromJson(json["receiverSwapAdReq"]),
      status: json["status"] ?? 0,
      fromToDates: List<FromToModel>.from(
          json["fromToDates"].map((x) => FromToModel.fromJson(x))),
      fromToTime: json["fromToTime"],
      senderTransaction: json["senderTransaction"] != null
          ? ErTransactionModel.fromJson(json["senderTransaction"])
          : const ErTransactionModel(),
      receiverTransaction: json["receiverTransaction"] != null
          ? ErTransactionModel.fromJson(json["receiverTransaction"])
          : const ErTransactionModel(),
      swapDays: json["swapDays"],
      extendDays: json["extendDays"],
      totalDays: json["totalDays"],
      perDayReceiverIncome: json["perDayReceiverIncome"],
      perDaySenderIncome: json["perDaySenderIncome"],
      totalReceiverIncome: json["totalReceiverIncome"],
      totalSenderIncome: json["totalSenderIncome"],
      totalReceiverExtendIncome: json["totalReceiverIncomeInExtendedDays"],
      totalSenderExtendIncome: json["totalSenderIncomeInExtendedDays"],
      totalCommission: json["totalCommission"],
      swappyTotalComission: json["swapyTotalCommission"],
      extendDaysTotalCommission: json["extendDaysTotalCommission"],
      swapExtendTime: json["swapExtendTime"] == null
          ? null
          : List<SwapExtendTimeModel>.from(json["swapExtendTime"]
              .map((x) => SwapExtendTimeModel.fromJson(x))).toList(),
      swapLocationRes: List<SwapLocationReModel>.from(json["swapLocationRes"]
          .map((x) => SwapLocationReModel.fromJson(x))).toList(),
    );
  }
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
        totalReceiverExtendIncome,
        totalSenderExtendIncome,
        totalCommission,
        swapExtendTime,
        swapLocationRes,
      ];
}

class SwapLocationReModel extends SwapLocationRe {
  const SwapLocationReModel({
    String? id,
    DateTime? created,
    DateTime? updated,
    num? status,
    AddressModel? address,
    UserModel? senderUser,
    UserModel? receiverUser,
  }) : super(
          id: id,
          created: created,
          updated: updated,
          address: address,
          status: status,
          senderUser: senderUser,
          receiverUser: receiverUser,
        );

  factory SwapLocationReModel.fromRawJson(String str) =>
      SwapLocationReModel.fromJson(convert.json.decode(str));

  factory SwapLocationReModel.fromJson(Map<String, dynamic> json) =>
      SwapLocationReModel(
        id: json["id"],
        created: TimeUtil.parse(json["created"]),
        updated: TimeUtil.parse(json["updated"]),
        status: json["status"],
        address: AddressModel.fromJson(json["address"]),
        senderUser: json["senderUser"] != null
            ? UserModel(id: json["senderUser"])
            : const UserModel(),
        receiverUser: json["receiverUser"] != null
            ? UserModel(id: json["receiverUser"])
            : const UserModel(),
      );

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

class AddressModel extends Address {
  const AddressModel({
    String? id,
    DateTime? created,
    DateTime? updated,
    bool? verified,
    dynamic user,
    dynamic ad,
    String? address,
    num? latitude,
    num? longitude,
  }) : super(
          ad: ad,
          address: address,
          created: created,
          id: id,
          latitude: latitude as double?,
          longitude: longitude as double?,
          updated: updated,
          user: user,
          verified: verified,
        );

  factory AddressModel.fromRawJson(String str) =>
      AddressModel.fromJson(convert.json.decode(str));

  factory AddressModel.fromJson(Map<String, dynamic> json) => AddressModel(
        id: json["id"],
        created: TimeUtil.parse(json["created"]),
        updated: TimeUtil.parse(json["updated"]),
        verified: json["verified"],
        user: json["user"],
        ad: json["ad"],
        address: json["address"],
        latitude: json["latitude"].toDouble(),
        longitude: json["longitude"].toDouble(),
      );

  @override
  List<Object?> get props => [
        id,
        created,
        updated,
        verified,
        address,
        latitude,
        longitude,
      ];
}

class SwapExtendTimeModel extends SwapExtendTime {
  const SwapExtendTimeModel({
    String? id,
    DateTime? created,
    DateTime? updated,
    bool? verified,
    num? status,
    FromToModel? fromToDates,
    String? senderId,
    String? receiverId,
    ErTransactionModel? senderTransaction,
    ErTransactionModel? receiverTransaction,
  }) : super(
          id: id,
          created: created,
          updated: updated,
          verified: verified,
          status: status,
          fromToDates: fromToDates,
          senderId: senderId,
          receiverId: receiverId,
          senderTransaction: senderTransaction,
          receiverTransaction: receiverTransaction,
        );

  factory SwapExtendTimeModel.fromRawJson(String str) =>
      SwapExtendTimeModel.fromJson(convert.json.decode(str));

  factory SwapExtendTimeModel.fromJson(Map<String, dynamic> json) {
    //print("fromEEE: ${json["from"]}\ntoEEE: ${json["to"]}");
    return SwapExtendTimeModel(
      id: json["id"],
      created:
          TimeUtil.parse(json["created"] ?? DateTime.now().toIso8601String()),
      updated:
          TimeUtil.parse(json["updated"] ?? DateTime.now().toIso8601String()),
      verified: json["verified"],
      status: json["status"],
      fromToDates: json["fromToDates"] != null
          ? FromToModel.fromJson(json["fromToDates"])
          : null,
      senderId: json["senderId"],
      receiverId: json["receiverId"],
      senderTransaction: json["senderTransaction"] != null
          ? ErTransactionModel.fromJson(json["senderTransaction"])
          : null,
      receiverTransaction: json["receiverTransaction"] != null
          ? ErTransactionModel.fromJson(json["receiverTransaction"])
          : null,
    );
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
