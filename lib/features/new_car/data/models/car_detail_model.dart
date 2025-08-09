import 'package:equatable/equatable.dart';

class CarDetailModel extends Equatable {
  final String carType;
  final String carBrand;
  final String carModel;
  final String carColor;
  final String carYear;
  final String carKilometer;
  final String carFuel;
  final String carCylinders;
  final String carSeats;

  const CarDetailModel({
    required this.carType,
    required this.carBrand,
    required this.carModel,
    required this.carColor,
    required this.carYear,
    required this.carKilometer,
    required this.carFuel,
    required this.carCylinders,
    required this.carSeats,
  });

  @override
  List<Object> get props => [
        carType,
        carBrand,
        carModel,
        carColor,
        carYear,
        carKilometer,
        carFuel,
        carCylinders,
        carSeats,
      ];
}
