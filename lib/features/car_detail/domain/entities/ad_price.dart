import 'package:equatable/equatable.dart';

import '../../../home/domain/entities/car_ad.dart';

class AdPrice extends Equatable {
  const AdPrice({
    required this.ad,
    required this.perDayIncome,
    required this.totalIncome,
    required this.totalCommission,
  });

  final CarAd? ad;
  final num? perDayIncome;
  final num? totalIncome;
  final num? totalCommission;

  AdPrice copyWith({
    CarAd? ad,
    num? perDayIncome,
    num? totalIncome,
    num? totalCommission,
  }) =>
      AdPrice(
        ad: ad ?? this.ad,
        perDayIncome: perDayIncome ?? this.perDayIncome,
        totalIncome: totalIncome ?? this.totalIncome,
        totalCommission: totalCommission ?? this.totalCommission,
      );

  @override
  List<Object?> get props => [
        ad,
        perDayIncome,
        totalIncome,
        totalCommission,
      ];
}
