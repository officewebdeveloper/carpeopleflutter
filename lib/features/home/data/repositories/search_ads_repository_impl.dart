import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/car_ad.dart';
import '../../domain/repositories/search_ads_repository.dart';
import '../datasources/search_ads_remote_datasource.dart';

@LazySingleton(as: SearchAdsRepository)
class SearchAdsRepositoryImpl implements SearchAdsRepository {
  final SearchAdsRemoteDatasource? dataSource;

  SearchAdsRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, List<CarAd>>> searchAds(
    String userId,
    String query,
    String adId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async =>
      await http.repositoryHandler<List<CarAd>>(
        result: () async => await dataSource!.searchAds(
          userId,
          query,
          adId,
          direction,
          limit,
          sinceTimestamp,
        ),
      );
}
