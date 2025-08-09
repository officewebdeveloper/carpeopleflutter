import 'dart:convert';

import 'package:equatable/equatable.dart';

class CalcSwap extends Equatable {
  const CalcSwap({
    required this.commission,
    required this.dailyFee,
    required this.totalCost,
    required this.totalDays,
  });

  final num? commission;
  final num? dailyFee;
  final num? totalCost;
  final num? totalDays;

  CalcSwap copyWith({
    num? commission,
    num? dailyFee,
    num? totalCost,
    num? totalDays,
  }) =>
      CalcSwap(
        commission: commission ?? this.commission,
        dailyFee: dailyFee ?? this.dailyFee,
        totalCost: totalCost ?? this.totalCost,
        totalDays: totalDays ?? this.totalDays,
      );

  String toRawJson() => json.encode(toJson());

  Map<String, dynamic> toJson() => {
        "commission": commission,
        "dailyFee": dailyFee,
        "totalCost": totalCost,
        "totalDays": totalDays,
      };

  @override
  List<Object?> get props => [
        commission,
        dailyFee,
        totalCost,
        totalDays,
      ];
}
