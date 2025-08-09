import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';

abstract class CarConditionRepository {
  Future<Either<Failure, CarAd>> updateCarCondition(
    String? adId,
    Map<String, dynamic> upData,
  );
}
