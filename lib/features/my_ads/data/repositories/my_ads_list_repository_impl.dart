import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/repositories/my_ads_list_repository.dart';
import '../datasources/my_ads_list_remote_datasource.dart';

@LazySingleton(as: MyAdsListRepository)
class MyAdsListRepositoryImpl implements MyAdsListRepository {
  final MyAdsListRemoteDatasource? dataSource;

  MyAdsListRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, List<CarAd>>> getMyAdsList(String? userId) async =>
      await http.repositoryHandler<List<CarAd>>(
        result: () async => await dataSource!.getMyAdsList(userId),
      );
}
