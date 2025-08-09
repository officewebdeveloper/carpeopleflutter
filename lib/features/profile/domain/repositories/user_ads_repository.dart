import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';

abstract class UserAdsRepository {
  Future<Either<Failure, List<CarAd>>> getUserAds(
    String? userId,
    String adId,
  );
}
