import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/car_ad.dart';

abstract class CarAdsListRepository {
  Future<Either<Failure, List<CarAd>>> getAdsList(
    String userId,
    Map<String, dynamic> filterData,
    String carId,
    int sort,
    String direction,
    String? sortId,
    int limit,
  );
}
