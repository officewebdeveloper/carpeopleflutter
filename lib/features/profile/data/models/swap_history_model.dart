import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../../home/data/models/car_ad_model.dart';
import '../../domain/entities/swap_history.dart';
import 'er_transaction_model.dart';

List<SwapHistoryModel> swapHistoryModelListFromJson(String str) =>
    List<SwapHistoryModel>.from(
        json.decode(str).map((x) => SwapHistoryModel.fromJson(x)));

class SwapHistoryModel extends SwapHistory {
  const SwapHistoryModel({
    DateTime? created,
    String? id,
    DateTime? updated,
    CarAdModel? senderSwapAdReq,
    CarAdModel? receiverSwapAdReq,
    String? status,
    List<FromToModel>? fromToDates,
    FromToModel? fromToTime,
    ErTransactionModel? senderTransaction,
    ErTransactionModel? receiverTransaction,
  }) : super(
          created: created,
          fromToDates: fromToDates,
          fromToTime: fromToTime,
          id: id,
          receiverSwapAdReq: receiverSwapAdReq,
          senderSwapAdReq: senderSwapAdReq,
          receiverTransaction: receiverTransaction,
          senderTransaction: senderTransaction,
          status: status,
          updated: updated,
        );

  factory SwapHistoryModel.fromRawJson(String str) =>
      SwapHistoryModel.fromJson(json.decode(str));

  factory SwapHistoryModel.fromJson(Map<String, dynamic> json) =>
      SwapHistoryModel(
        created: TimeUtil.parse(json["created"]),
        id: json["id"],
        updated: TimeUtil.parse(json["updated"]),
        senderSwapAdReq: CarAdModel.fromJson(json["senderSwapAdReq"]),
        receiverSwapAdReq: CarAdModel.fromJson(json["receiverSwapAdReq"]),
        status: json["status"],
        fromToDates: List<FromToModel>.from(
            json["fromToDates"].map((x) => FromToModel.fromJson(x))),
        fromToTime: FromToModel.fromJson(json["fromToTime"]),
        senderTransaction:
            ErTransactionModel.fromJson(json["senderTransaction"]),
        receiverTransaction:
            ErTransactionModel.fromJson(json["receiverTransaction"]),
      );

  @override
  List<Object?> get props => [
        created,
        id,
        updated,
        senderSwapAdReq,
        receiverSwapAdReq,
        status,
        fromToDates,
        fromToTime,
        senderTransaction,
        receiverTransaction,
      ];
}
