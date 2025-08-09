import 'package:equatable/equatable.dart';

class CarModel extends Equatable {
  const CarModel({
    // this.carBrand,
    this.created,
    this.cylinders,
    this.fuel,
    this.id,
    this.model,
    this.brandName,
    this.price,
    this.priceFormatted,
    this.type,
    this.updated,
    this.verified,
  });

  // final CarBrand carBrand;
  final DateTime? created;
  final num? cylinders;
  final num? fuel;
  final String? id;
  final String? model;
  final num? price;
  final String? priceFormatted;
  final num? type;
  final String? brandName;
  final DateTime? updated;
  final bool? verified;

  @override
  List<Object?> get props => [
        // carBrand,
        created,
        cylinders,
        fuel,
        id,
        model,
        brandName,
        price,
        priceFormatted,
        type,
        updated,
        verified,
      ];
}
