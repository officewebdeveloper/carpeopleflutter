import 'dart:convert';

import '../../../home/data/models/car_ad_model.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/entities/swap_dates.dart';

class SwapDatesModel extends SwapDates {
  const SwapDatesModel({
    List<FromTo>? senderAdBusyDates,
    List<FromTo>? receiverAdBusyDates,
  }) : super(
          senderAdBusyDates: senderAdBusyDates,
          receiverAdBusyDates: receiverAdBusyDates,
        );

  factory SwapDatesModel.fromRawJson(String str) =>
      SwapDatesModel.fromJson(json.decode(str));

  factory SwapDatesModel.fromJson(Map<String, dynamic> json) => SwapDatesModel(
        senderAdBusyDates: List<FromTo>.from(
            json["senderAdBusyDates"].map((x) => FromToModel.fromJson(x))),
        receiverAdBusyDates: List<FromTo>.from(
            json["receiverAdBusyDates"].map((x) => FromToModel.fromJson(x))),
      );

  @override
  List<Object?> get props => [
        senderAdBusyDates,
        receiverAdBusyDates,
      ];
}
