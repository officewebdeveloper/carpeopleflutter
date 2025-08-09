import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/repositories/user_ads_repository.dart';
import '../datasources/user_ads_remote_datasource.dart';

@LazySingleton(as: UserAdsRepository)
class UserAdsRepositoryImpl implements UserAdsRepository {
  final UserAdsRemoteDatasource? dataSource;

  UserAdsRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, List<CarAd>>> getUserAds(
    String? userId,
    String adId,
  ) async =>
      await http.repositoryHandler<List<CarAd>>(
        result: () async => await dataSource!.getUserAdsList(
          userId,
          adId,
        ),
      );
}
