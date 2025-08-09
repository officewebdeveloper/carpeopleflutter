import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/car_ad.dart';

abstract class CarAdRepository {
  Future<Either<Failure, CarAd>> getAdByTrackId(
    String? trackId,
    String? myAdId,
    String userId,
  );
}
