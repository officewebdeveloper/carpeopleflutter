import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';

abstract class MyAdsListRepository {
  Future<Either<Failure, List<CarAd>>> getMyAdsList(String? userId);
}
