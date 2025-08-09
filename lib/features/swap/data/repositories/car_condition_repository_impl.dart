import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../home/domain/entities/car_ad.dart';
import '../../domain/repositories/car_condition_repository.dart';
import '../datasources/car_condition_remote_datasource.dart';

@LazySingleton(as: CarConditionRepository)
class CarConditionRepositoryImpl implements CarConditionRepository {
  final CarConditionRemoteDatasource? datasource;

  CarConditionRepositoryImpl({
    required this.datasource,
  });
  @override
  Future<Either<Failure, CarAd>> updateCarCondition(
    String? adId,
    Map<String, dynamic> upData,
  ) async =>
      await http.repositoryHandler<CarAd>(
        result: () async => await datasource!.updateCarCondition(adId, upData),
      );
}
