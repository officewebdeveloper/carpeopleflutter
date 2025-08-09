import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';

abstract class BookmarkedAdsListRepository {
  Future<Either<Failure, List<CarAd>>> getBookmarkedAdsList(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  );
}
