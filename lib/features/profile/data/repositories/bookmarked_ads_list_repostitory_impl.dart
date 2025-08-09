import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/repositories/bookmarked_ads_list_repository.dart';
import '../datasources/bookmarked_ads_remote_datasource.dart';

@LazySingleton(as: BookmarkedAdsListRepository)
class BookmarkedAdsListRepositoryImpl implements BookmarkedAdsListRepository {
  final BookmarkedAdsRemoteDatasource? dataSource;

  BookmarkedAdsListRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, List<CarAd>>> getBookmarkedAdsList(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async =>
      await http.repositoryHandler<List<CarAd>>(
        result: () async => await dataSource!.getBookmarkedAds(
          userId,
          direction,
          limit,
          sinceTimestamp,
        ),
      );
}
