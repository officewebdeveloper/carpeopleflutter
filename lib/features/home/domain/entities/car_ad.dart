import 'package:equatable/equatable.dart';

import '../../../new_car/domain/entities/area.dart';
import '../../../profile/domain/entities/user.dart';
import '../../../swap/domain/entities/car_condition.dart';
import 'car_class.dart';
import 'rate.dart';

class CarAd extends Equatable {
  const CarAd({
    required this.adFiles,
    required this.address,
    required this.adminMessage,
    required this.availabilityDate,
    required this.backImage,
    required this.bseatImage,
    required this.car,
    required this.carWashed,
    required this.color,
    required this.interiorColor,
    required this.created,
    required this.details,
    required this.fillThank,
    required this.flexibleDate,
    required this.fromToDates,
    required this.fromToTime,
    required this.frontImage,
    required this.fseatImage,
    required this.id,
    required this.insurance,
    required this.kilometer,
    required this.lastCompleteStep,
    required this.latitude,
    required this.longitude,
    required this.lsideImage,
    required this.mainImage,
    required this.price,
    required this.priceFormatted,
    required this.roundedScore,
    required this.rsideImage,
    required this.score,
    required this.seats,
    required this.status,
    required this.updated,
    required this.isBookmarked,
    required this.user,
    required this.video,
    required this.dailyIncome,
    required this.videoThumbnail,
    required this.wheelImage,
    required this.year,
    required this.adRates,
    required this.showSwapBtn,
    required this.carClass,
    required this.area,
    required this.isHibernate,
    required this.carCondition,
  });

  final List<AdFile>? adFiles;
  final String? address;
  final String? adminMessage;
  final num? availabilityDate;
  final String? backImage;
  final String? bseatImage;
  final Car? car;
  final bool? carWashed;
  final num? color;
  final num? interiorColor;
  final DateTime? created;
  final String? details;
  final bool? fillThank;
  final bool? flexibleDate;
  final List<FromTo>? fromToDates;
  final num? fromToTime;
  final String? frontImage;
  final String? fseatImage;
  final String? id;
  final bool? insurance;
  final num? kilometer;
  final num? lastCompleteStep;
  final num? latitude;
  final num? longitude;
  final String? lsideImage;
  final String? mainImage;
  final num? price;
  final String? priceFormatted;
  final bool? isBookmarked;
  final num? roundedScore;
  final String? rsideImage;
  final num? score;
  final num? seats;
  final num? status;
  final DateTime? updated;
  final User? user;
  final num? dailyIncome;
  final String? video;
  final String? videoThumbnail;
  final String? wheelImage;
  final num? year;
  final List<Rate>? adRates;
  final bool? showSwapBtn;
  final CarClass? carClass;
  final Area? area;
  final bool? isHibernate;
  final CarCondition? carCondition;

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

class AdFile {
  AdFile({
    required this.created,
    required this.id,
    required this.kind,
    required this.name,
    required this.imageUrl,
    required this.position,
    required this.updated,
  });

  final DateTime? created;
  final String? id;
  final num? kind;
  final String? name;
  final String? imageUrl;
  final num? position;
  final DateTime? updated;
}

class Car extends Equatable {
  const Car({
    required this.brandId,
    required this.brandName,
    required this.created,
    required this.cylinders,
    required this.fuel,
    required this.id,
    required this.model,
    required this.price,
    required this.priceFormatted,
    required this.type,
    required this.updated,
  });

  final String? brandId;
  final String? brandName;
  final DateTime? created;
  final num? cylinders;
  final num? fuel;
  final String? id;
  final String? model;
  final num? price;
  final String? priceFormatted;
  final num? type;
  final DateTime? updated;

  @override
  List<Object?> get props => [
        brandId,
        brandName,
        created,
        cylinders,
        fuel,
        id,
        model,
        price,
        priceFormatted,
        type,
        updated,
      ];
}

class FromTo extends Equatable {
  const FromTo({
    required this.from,
    required this.id,
    required this.to,
  });

  final DateTime? from;
  final String? id;
  final DateTime? to;

  @override
  List<Object?> get props => [
        id,
        from,
        to,
      ];
}

class FromToTime extends Equatable {
  const FromToTime({
    required this.from,
    required this.id,
    required this.to,
  });

  final String? from;
  final String? id;
  final String? to;

  @override
  List<Object?> get props => [
        id,
        from,
        to,
      ];
}
