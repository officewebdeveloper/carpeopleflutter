import 'package:equatable/equatable.dart';

class CarConditionsModel extends Equatable {
  final bool carHasInsurance;
  final bool datesAreFlexible;
  final bool carWashed;
  final bool fillTheTank;

  const CarConditionsModel({
    required this.carHasInsurance,
    required this.datesAreFlexible,
    required this.carWashed,
    required this.fillTheTank,
  });

  CarConditionsModel copyWith({
    bool? carHasInsurance,
    bool? datesAreFlexible,
    bool? carWashed,
    bool? fillTheTank,
  }) =>
      CarConditionsModel(
        carHasInsurance: carHasInsurance ?? this.carHasInsurance,
        datesAreFlexible: datesAreFlexible ?? this.datesAreFlexible,
        carWashed: carWashed ?? this.carWashed,
        fillTheTank: fillTheTank ?? this.fillTheTank,
      );

  @override
  List<Object?> get props => [
        carHasInsurance,
        datesAreFlexible,
        carWashed,
        fillTheTank,
      ];
}
