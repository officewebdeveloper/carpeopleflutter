import 'dart:convert';

import '../../domain/entities/calc_swap.dart';

class CalcSwapModel extends CalcSwap {
  const CalcSwapModel({
    num? commission,
    num? dailyFee,
    num? totalCost,
    num? totalDays,
  }) : super(
          commission: commission,
          dailyFee: dailyFee,
          totalCost: totalCost,
          totalDays: totalDays,
        );

  factory CalcSwapModel.fromRawJson(String str) =>
      CalcSwapModel.fromJson(json.decode(str));

  factory CalcSwapModel.fromJson(Map<String, dynamic> json) => CalcSwapModel(
        commission: json["commission"],
        dailyFee: json["dailyFee"],
        totalCost: json["totalCost"],
        totalDays: json["totalDays"],
      );

  @override
  List<Object?> get props => [
        commission,
        dailyFee,
        totalCost,
        totalDays,
      ];
}
