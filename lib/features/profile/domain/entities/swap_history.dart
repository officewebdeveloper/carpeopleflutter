import 'package:equatable/equatable.dart';

import '../../../home/domain/entities/car_ad.dart';
import 'er_transaction.dart';

class SwapHistory extends Equatable {
  const SwapHistory({
    required this.created,
    required this.id,
    required this.updated,
    required this.senderSwapAdReq,
    required this.receiverSwapAdReq,
    required this.status,
    required this.fromToDates,
    required this.fromToTime,
    required this.senderTransaction,
    required this.receiverTransaction,
  });

  final DateTime? created;
  final String? id;
  final DateTime? updated;
  final CarAd? senderSwapAdReq;
  final CarAd? receiverSwapAdReq;
  final String? status;
  final List<FromTo>? fromToDates;
  final FromTo? fromToTime;
  final ErTransaction? senderTransaction;
  final ErTransaction? receiverTransaction;

  SwapHistory copyWith({
    DateTime? created,
    String? id,
    DateTime? updated,
    CarAd? senderSwapAdReq,
    CarAd? receiverSwapAdReq,
    String? status,
    List<FromTo>? fromToDates,
    FromTo? fromToTime,
    ErTransaction? senderTransaction,
    ErTransaction? receiverTransaction,
  }) =>
      SwapHistory(
        created: created ?? this.created,
        id: id ?? this.id,
        updated: updated ?? this.updated,
        senderSwapAdReq: senderSwapAdReq ?? this.senderSwapAdReq,
        receiverSwapAdReq: receiverSwapAdReq ?? this.receiverSwapAdReq,
        status: status ?? this.status,
        fromToDates: fromToDates ?? this.fromToDates,
        fromToTime: fromToTime ?? this.fromToTime,
        senderTransaction: senderTransaction ?? this.senderTransaction,
        receiverTransaction: receiverTransaction ?? this.receiverTransaction,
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
