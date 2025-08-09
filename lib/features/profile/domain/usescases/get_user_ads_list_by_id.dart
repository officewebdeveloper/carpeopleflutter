import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../repositories/user_ads_repository.dart';

@injectable
class GetUserAdsListById {
  final UserAdsRepository? repository;
  GetUserAdsListById(this.repository);

  Future<Either<Failure, List<CarAd>>> getData(
    String? userId,
    String adId,
  ) async {
    return await repository!.getUserAds(
      userId,
      adId,
    );
  }
}
