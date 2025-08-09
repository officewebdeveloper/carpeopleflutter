import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/car_model.dart';
import '../../domain/repositories/car_model_repository.dart';
import '../datasources/car_models_remote_datasource.dart';

@LazySingleton(as: CarModelRepository)
class CarModelRepositoryImpl implements CarModelRepository {
  final CarModelsRemoteDatasource? dataSource;

  CarModelRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, List<CarModel>>> getCarModels(String? id) async =>
      await http.repositoryHandler<List<CarModel>>(
        result: () async => await dataSource!.getCarModels(id),
      );
}
