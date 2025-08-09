import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/car_ad.dart';

abstract class SearchAdsRepository {
  Future<Either<Failure, List<CarAd>>> searchAds(
    String userId,
    String query,
    String adId,
    String direction,
    int limit,
    String? sinceTimestamp,
  );
}
