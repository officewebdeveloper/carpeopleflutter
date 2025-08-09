import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/repositories/more_cars_repository.dart';
import '../datasources/more_cars_remote_datasource.dart';

@LazySingleton(as: MoreCarsRepository)
class MoreCarsRepositoryImpl implements MoreCarsRepository {
  final MoreCarsRemoteDatasource? datasource;

  MoreCarsRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, List<CarAd>>> getMoreCars(
    String userId,
    String? adId,
    int type,
  ) async =>
      await http.repositoryHandler<List<CarAd>>(
        result: () async => await datasource!.getMoreCars(userId, adId, type),
      );
}
