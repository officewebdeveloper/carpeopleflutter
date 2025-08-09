import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/car_class_list.dart';
import '../../domain/repositories/car_classes_repository.dart';
import '../datasources/car_classes_remote_datasource.dart';

@LazySingleton(as: CarClassesRepository)
class CarClassesRepositoryImpl implements CarClassesRepository {
  final CarClassesRemoteDatasource? datasource;

  CarClassesRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, CarClassList>> getCarClasses() async =>
      await http.repositoryHandler<CarClassList>(
        result: () async => await datasource!.getCarClasses(),
      );
}
