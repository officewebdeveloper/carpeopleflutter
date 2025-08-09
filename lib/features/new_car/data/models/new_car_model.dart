import 'package:equatable/equatable.dart';

import 'car_detail_model.dart';
import 'car_images_model.dart';

class NewCarModel extends Equatable {
  final CarImagesModel carImages;
  final CarDetailModel carDetail;
  final List<Map<String, DateTime>> availabilityDates;
  final String swapLocation;
  final List<Map<String, DateTime>> swapTime;
  final bool hasFlexibleDate;
  final bool hasInsurance;
  final bool carWashed;
  final bool fillTheTank;
  final String extraText;

  const NewCarModel({
    required this.carImages,
    required this.carDetail,
    required this.availabilityDates,
    required this.swapLocation,
    required this.swapTime,
    required this.hasFlexibleDate,
    required this.hasInsurance,
    required this.carWashed,
    required this.fillTheTank,
    required this.extraText,
  });

  @override
  List<Object> get props => [
        carImages,
        carDetail,
        availabilityDates,
        swapLocation,
        swapTime,
        hasFlexibleDate,
        hasInsurance,
        carWashed,
        fillTheTank,
        extraText,
      ];
}
