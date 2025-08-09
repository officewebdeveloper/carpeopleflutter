import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/car_ad.dart';
import '../repositories/search_ads_repository.dart';

@injectable
class PostSearchAdsByUserId {
  final SearchAdsRepository? repository;
  PostSearchAdsByUserId(this.repository);

  Future<Either<Failure, List<CarAd>>> getData(
    String userId,
    String query,
    String adId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async {
    return await repository!.searchAds(
      userId,
      query,
      adId,
      direction,
      limit,
      sinceTimestamp,
    );
  }
}
