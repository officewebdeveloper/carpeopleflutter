import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../home/domain/entities/car_ad.dart';
import '../repositories/bookmarked_ads_list_repository.dart';

@injectable
class GetBookmarkedAdsList {
  final BookmarkedAdsListRepository? repository;
  GetBookmarkedAdsList(this.repository);

  Future<Either<Failure, List<CarAd>>> getData(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async {
    return await repository!.getBookmarkedAdsList(
      userId,
      direction,
      limit,
      sinceTimestamp,
    );
  }
}
