import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/car_ad.dart';
import '../repositories/car_ads_list_repository.dart';

@injectable
class GetAdsList {
  final CarAdsListRepository? repository;
  GetAdsList(this.repository);

  Future<Either<Failure, List<CarAd>>> getData(
    String userId,
    Map<String, dynamic> filterData,
    String carId,
    int sort,
    String direction,
    String? sortId,
    int limit,
  ) async {
    return await repository!.getAdsList(
      userId,
      filterData,
      carId,
      sort,
      direction,
      sortId,
      limit,
    );
  }
}
