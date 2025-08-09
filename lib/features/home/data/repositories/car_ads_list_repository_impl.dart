import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/car_ad.dart';
import '../../domain/repositories/car_ads_list_repository.dart';
import '../datasources/get_ads_list_remote_datasource.dart';

@LazySingleton(as: CarAdsListRepository)
class CarAdsListRepositoryImpl implements CarAdsListRepository {
  final GetAdsListRemoteDatasource? dataSource;

  CarAdsListRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, List<CarAd>>> getAdsList(
    String userId,
    Map<String, dynamic> filterData,
    String carId,
    int sort,
    String direction,
    String? sortId,
    int limit,
  ) async =>
      await http.repositoryHandler<List<CarAd>>(
        result: () async => await dataSource!.getAdsList(
          userId,
          filterData,
          carId,
          sort,
          direction,
          sortId,
          limit
        ),
      );
}
