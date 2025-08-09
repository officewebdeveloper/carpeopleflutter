import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/car_ad.dart';
import '../repositories/car_ad_repository.dart';

@injectable
class GetAdByTrackId {
  final CarAdRepository? repository;
  GetAdByTrackId(this.repository);

  Future<Either<Failure, CarAd>> getData(
    String? trackId,
    String? myAdId,
    String userId,
  ) async {
    return await repository!.getAdByTrackId(
      trackId,
      myAdId,
      userId,
    );
  }
}
