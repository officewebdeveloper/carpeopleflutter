import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../domain/entities/car_model.dart';

List<CarModelModel> carModelModelFromJson(String str) =>
    List<CarModelModel>.from(
        json.decode(str).map((x) => CarModelModel.fromJson(x)));

class CarModelModel extends CarModel {
  const CarModelModel({
    // CarBrandModel carBrandModel,
    DateTime? created,
    num? cylinders,
    num? fuel,
    String? id,
    String? model,
    String? brandName,
    num? price,
    String? priceFormatted,
    num? type,
    DateTime? updated,
    bool? verified,
  }) : super(
          // carBrand: carBrandModel,
          created: created,
          cylinders: cylinders,
          fuel: fuel,
          id: id,
          model: model,
          price: price,
          priceFormatted: priceFormatted,
          type: type,
          updated: updated,
          verified: verified,
          brandName: brandName,
        );

  factory CarModelModel.fromJson(Map<String, dynamic> json) => CarModelModel(
        created: TimeUtil.parse(json["created"]),
        cylinders: json["cylinders"],
        brandName: json["brandName"],
        fuel: json["fuel"],
        id: json["id"],
        model: json["model"],
        price: json["price"],
        priceFormatted: json["priceFormatted"],
        type: json["type"],
        updated: TimeUtil.parse(json["updated"]),
        verified: json["verified"],
      );
}
