import 'dart:convert';

import '../../../home/data/models/car_ad_model.dart';
import '../../domain/entities/ad_price.dart';

List<AdPriceModel> adPriceModelListFromJson(String str) =>
    List<AdPriceModel>.from(
        json.decode(str).map((x) => AdPriceModel.fromJson(x)));

class AdPriceModel extends AdPrice {
  const AdPriceModel({
    CarAdModel? ad,
    num? perDayIncome,
    num? totalIncome,
    num? totalCommission,
  }) : super(
          ad: ad,
          perDayIncome: perDayIncome,
          totalIncome: totalIncome,
          totalCommission: totalCommission,
        );

  factory AdPriceModel.fromRawJson(String str) =>
      AdPriceModel.fromJson(json.decode(str));

  factory AdPriceModel.fromJson(Map<String, dynamic> json) => AdPriceModel(
        ad: CarAdModel.fromJson(json["ad"]),
        perDayIncome: json["perDayIncome"],
        totalIncome: json["totalIncome"],
        totalCommission: json["totalCommission"],
      );

  @override
  List<Object?> get props => [
        ad,
        perDayIncome,
        totalIncome,
        totalCommission,
      ];
}
