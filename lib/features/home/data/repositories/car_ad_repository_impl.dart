import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/car_ad.dart';
import '../../domain/repositories/car_ad_repository.dart';
import '../datasources/get_ad_remote_datasource.dart';

@LazySingleton(as: CarAdRepository)
class CarAdRepositoryImpl implements CarAdRepository {
  final GetAdRemoteDatasource? dataSource;

  CarAdRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, CarAd>> getAdByTrackId(
    String? trackId,
    String? myAdId,
    String userId,
  ) async =>
      await http.repositoryHandler<CarAd>(
        result: () async => await dataSource!.getCarAdByTrackId(
          trackId,
          myAdId,
          userId,
        ),
      );
}
