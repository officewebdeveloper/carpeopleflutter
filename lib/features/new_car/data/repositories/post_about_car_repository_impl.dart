import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/step_check.dart';
import '../../domain/repositories/post_about_car_repository.dart';
import '../datasources/post_about_car_remote_datasource.dart';

@LazySingleton(as: PostAboutCarRepository)
class PostAboutCarRepositoryImpl implements PostAboutCarRepository {
  final PostAboutCarRemoteDatasource? dataSource;

  PostAboutCarRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, StepCheck>> sendAboutCar(
    String trackId,
    String extraDetails,
  ) async =>
      await http.repositoryHandler<StepCheck>(
        result: () async => await dataSource!.sendAboutCar(
          trackId,
          extraDetails,
        ),
      );
}
