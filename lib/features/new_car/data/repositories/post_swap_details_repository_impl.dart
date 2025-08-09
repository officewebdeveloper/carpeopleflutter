import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/step_check.dart';
import '../../domain/repositories/post_swap_details_repository.dart';
import '../datasources/post_swap_details_remote_datasource.dart';

@LazySingleton(as: PostSwapDetailsRepository)
class PostSwapDetailsRepositoryImpl implements PostSwapDetailsRepository {
  final PostSwapDetailsRemoteDatasource? dataSource;

  PostSwapDetailsRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, StepCheck>> sendSwapDetails(
    String trackId,
    Map<String, dynamic> data,
  ) async =>
      await http.repositoryHandler<StepCheck>(
        result: () async => await dataSource!.sendSwapDetails(
          trackId,
          data,
        ),
      );
}
