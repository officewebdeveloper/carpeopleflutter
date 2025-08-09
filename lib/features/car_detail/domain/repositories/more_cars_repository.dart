import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';

abstract class MoreCarsRepository {
  Future<Either<Failure, List<CarAd>>> getMoreCars(
    String userId,
    String? adId,
    int type,
  );
}
