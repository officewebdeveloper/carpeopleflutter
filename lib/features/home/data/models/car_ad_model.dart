import 'dart:convert';

import '../../../../core/util/time_util.dart';
import '../../../new_car/data/models/area_model.dart';
import '../../../profile/data/models/user_model.dart';
import '../../../swap/data/models/car_condition_model.dart';
import '../../domain/entities/car_ad.dart';
import 'car_class_model.dart';
import 'rate_model.dart';

CarAdModel carAdModelFromJson(String str) =>
    CarAdModel.fromJson(json.decode(str));

List<CarAdModel> carAdModelListFromJson(String str) =>
    List<CarAdModel>.from(json.decode(str).map((x) => CarAdModel.fromJson(x)));

class CarAdModel extends CarAd {
  const CarAdModel({
    List<AdFileModel>? adFiles,
    String? address,
    String? adminMessage,
    num? availabilityDate,
    String? backImage,
    String? bseatImage,
    CarModel? car,
    bool? carWashed,
    num? color,
    num? interiorColor,
    DateTime? created,
    String? details,
    bool? fillThank,
    bool? flexibleDate,
    List<FromToModel>? fromToDates,
    num? fromToTime,
    String? frontImage,
    String? fseatImage,
    String? id,
    bool? insurance,
    num? kilometer,
    num? lastCompleteStep,
    num? latitude,
    num? longitude,
    String? lsideImage,
    String? mainImage,
    num? price,
    String? priceFormatted,
    num? roundedScore,
    String? rsideImage,
    num? score,
    num? seats,
    num? dailyIncome,
    num? status,
    DateTime? updated,
    UserModel? user,
    String? video,
    String? videoThumbnail,
    String? wheelImage,
    num? year,
    bool? isBookmarked,
    List<RateModel>? adRates,
    bool? showSwapBtn,
    CarClassModel? carClass,
    AreaModel? area,
    bool? isHibernate,
    CarConditionModel? carCondition,
  }) : super(
          adFiles: adFiles,
          address: address,
          adminMessage: adminMessage,
          availabilityDate: availabilityDate,
          backImage: backImage,
          bseatImage: bseatImage,
          car: car,
          carWashed: carWashed,
          color: color,
          interiorColor: interiorColor,
          created: created,
          details: details,
          fillThank: fillThank,
          isBookmarked: isBookmarked,
          flexibleDate: flexibleDate,
          fromToDates: fromToDates,
          fromToTime: fromToTime,
          frontImage: frontImage,
          fseatImage: fseatImage,
          id: id,
          dailyIncome: dailyIncome,
          insurance: insurance,
          kilometer: kilometer,
          lastCompleteStep: lastCompleteStep,
          latitude: latitude,
          longitude: longitude,
          lsideImage: lsideImage,
          mainImage: mainImage,
          price: price,
          priceFormatted: priceFormatted,
          roundedScore: roundedScore,
          rsideImage: rsideImage,
          score: score,
          seats: seats,
          status: status,
          updated: updated,
          user: user,
          video: video,
          videoThumbnail: videoThumbnail,
          wheelImage: wheelImage,
          year: year,
          adRates: adRates,
          showSwapBtn: showSwapBtn,
          carClass: carClass,
          area: area,
          isHibernate: isHibernate,
          carCondition: carCondition,
        );

  factory CarAdModel.fromJson(Map<String, dynamic> json) => CarAdModel(
        adFiles: List<AdFileModel>.from(
            json["adFiles"].map((x) => AdFileModel.fromJson(x))),
        address: json["address"],
        adminMessage: json["adminMessage"],
        availabilityDate: json["availabilityDate"],
        backImage: json["backImage"],
        bseatImage: json["bseatImage"],
        car: CarModel.fromJson(json["car"]),
        carWashed: json["carWashed"],
        color: json["color"],
        interiorColor: json["interiorColor"],
        created: TimeUtil.parse(json["created"]),
        details: json["details"],
        fillThank: json["fillThank"],
        flexibleDate: json["flexibleDate"],
        fromToDates: List<FromToModel>.from(
            json["fromToDates"].map((x) => FromToModel.fromJson(x))),
        fromToTime: json["fromToTime"],
        frontImage: json["frontImage"],
        fseatImage: json["fseatImage"],
        id: json["id"],
        insurance: json["insurance"],
        kilometer: json["kilometer"],
        lastCompleteStep: json["lastCompleteStep"],
        latitude: json["latitude"],
        longitude: json["longitude"],
        lsideImage: json["lsideImage"],
        mainImage: json["mainImage"],
        price: json["price"],
        priceFormatted: json["priceFormatted"],
        roundedScore: json["roundedScore"],
        rsideImage: json["rsideImage"],
        score: json["score"],
        seats: json["seats"],
        status: json["status"],
        updated: TimeUtil.parse(json["updated"]),
        user: userModelFromJson(json["user"]),
        video: json["video"],
        videoThumbnail: json["videoThumbnail"],
        wheelImage: json["wheelImage"],
        year: json["year"],
        isBookmarked: json["isBookMarked"] ?? false,
        dailyIncome: json["dailyIncome"],
        adRates: json["adRates"] != null
            ? List<RateModel>.from(
                json["adRates"].map((x) => RateModel.fromJson(x)))
            : [],
        showSwapBtn: json["showSwapBtn"] ?? true,
        carClass: json["carClass"] != null
            ? CarClassModel.fromJson(json["carClass"])
            : null,
        area: json["area"] != null ? AreaModel.fromJson(json["area"]) : null,
        isHibernate: json["isHibernate"],
        carCondition: json["carCondition"] != null
            ? CarConditionModel.fromJson(json["carCondition"])
            : null,
      );

  @override
  List<Object?> get props => [
        adFiles,
        address,
        adminMessage,
        availabilityDate,
        backImage,
        bseatImage,
        car,
        carWashed,
        color,
        interiorColor,
        created,
        details,
        fillThank,
        flexibleDate,
        fromToDates,
        fromToTime,
        isBookmarked,
        frontImage,
        fseatImage,
        id,
        insurance,
        kilometer,
        lastCompleteStep,
        latitude,
        longitude,
        lsideImage,
        mainImage,
        price,
        priceFormatted,
        roundedScore,
        rsideImage,
        score,
        seats,
        dailyIncome,
        status,
        updated,
        user,
        video,
        videoThumbnail,
        wheelImage,
        year,
        adRates,
        showSwapBtn,
        carClass,
        area,
        isHibernate,
        carCondition,
      ];
}

class AdFileModel extends AdFile {
  AdFileModel({
    DateTime? created,
    String? id,
    num? kind,
    String? name,
    String? imageUrl,
    num? position,
    DateTime? updated,
  }) : super(
          created: created,
          id: id,
          kind: kind,
          name: name,
          imageUrl: imageUrl,
          position: position,
          updated: updated,
        );

  factory AdFileModel.fromJson(Map<String, dynamic> json) => AdFileModel(
        created: TimeUtil.parse(json["created"]),
        id: json["id"],
        kind: json["kind"],
        name: json["name"],
        imageUrl: json["imageUrl"],
        position: json["position"],
        updated: TimeUtil.parse(json["updated"]),
      );

  Map<String, dynamic> toJson() => {
        "created": created!.toIso8601String(),
        "id": id,
        "kind": kind,
        "name": name,
        "imageUrl": imageUrl,
        "position": position,
        "updated": updated!.toIso8601String(),
      };
}

class CarModel extends Car {
  const CarModel({
    String? brandId,
    String? brandName,
    DateTime? created,
    num? cylinders,
    num? fuel,
    String? id,
    String? model,
    num? price,
    String? priceFormatted,
    num? type,
    DateTime? updated,
  }) : super(
          brandId: brandId,
          brandName: brandName,
          created: created,
          cylinders: cylinders,
          fuel: fuel,
          id: id,
          model: model,
          price: price,
          priceFormatted: priceFormatted,
          type: type,
          updated: updated,
        );

  factory CarModel.fromJson(Map<String, dynamic>? json) => json != null
      ? CarModel(
          brandId: json["brandId"],
          brandName: json["brandName"],
          created: TimeUtil.parse(json["created"]),
          cylinders: json["cylinders"],
          fuel: json["fuel"],
          id: json["id"],
          model: json["model"],
          price: json["price"],
          priceFormatted: json["priceFormatted"],
          type: json["type"],
          updated: json["updated"] != null
              ? TimeUtil.parse(json["updated"])
              : DateTime.now(),
        )
      : const CarModel();

  Map<String, dynamic> toJson() => {
        "brandId": brandId,
        "brandName": brandName,
        "created": created!.toIso8601String(),
        "cylinders": cylinders,
        "fuel": fuel,
        "id": id,
        "model": model,
        "price": price,
        "priceFormatted": priceFormatted,
        "type": type,
        "updated": updated!.toIso8601String(),
      };
}

class FromToModel extends FromTo {
  const FromToModel({
    DateTime? from,
    String? id,
    DateTime? to,
  }) : super(
          from: from,
          id: id,
          to: to,
        );

  factory FromToModel.fromJson(Map<String, dynamic>? json) => json != null
      ? FromToModel(
          from: TimeUtil.parse(json["from"]),
          id: json["id"],
          to: TimeUtil.parse(json["to"]),
        )
      : const FromToModel();

  Map<String, dynamic> toJson() => {
        "from": from!.toIso8601String(),
        "id": id,
        "to": to!.toIso8601String(),
      };
}

class FromToTimeModel extends FromToTime {
  const FromToTimeModel({
    String? from,
    String? id,
    String? to,
  }) : super(
          from: from,
          id: id,
          to: to,
        );

  factory FromToTimeModel.fromJson(Map<String, dynamic>? json) => json != null
      ? FromToTimeModel(
          from: json["from"],
          id: json["id"],
          to: json["to"],
        )
      : const FromToTimeModel();

  Map<String, dynamic> toJson() => {
        "from": from,
        "id": id,
        "to": to,
      };
}
