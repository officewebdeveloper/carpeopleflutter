import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/step_check.dart';
import '../../domain/repositories/post_availability_dates_repository.dart';
import '../datasources/post_availability_dates_remote_datasource.dart';

@LazySingleton(as: PostAvailabilityDatesRepository)
class PostAvailabilityDatesRepositoryImpl
    implements PostAvailabilityDatesRepository {
  final PostAvailabilityDatesRemoteDatasource? dataSource;

  PostAvailabilityDatesRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, StepCheck>> sendAvailabilityDates(
    String trackId,
    Map<String, dynamic> data,
  ) async =>
      await http.repositoryHandler<StepCheck>(
        result: () async => await dataSource!.sendAvailabilityDates(
          trackId,
          data,
        ),
      );
}
