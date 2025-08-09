import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/step_check.dart';
import '../../domain/repositories/post_car_details_repository.dart';
import '../datasources/post_car_details_remote_datasource.dart';

@LazySingleton(as: PostCarDetailsRepository)
class PostCarDetailsRepositoryImpl implements PostCarDetailsRepository {
  final PostCarDetailsRemoteDatasource? dataSource;

  PostCarDetailsRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, StepCheck>> sendCarDetails(
    String trackId,
    Map<String, dynamic> data,
  ) async =>
      await http.repositoryHandler<StepCheck>(
        result: () async => await dataSource!.sendCarDetails(
          trackId,
          data,
        ),
      );
}
