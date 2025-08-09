import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/swap_request.dart';
import '../../domain/repositories/swap_live_repository.dart';
import '../datasources/swap_live_remote_datasource.dart';

@LazySingleton(as: SwapLiveRepository)
class SwapLiveRepositoryImpl implements SwapLiveRepository {
  final SwapLiveRemoteDatasource? dataSource;

  SwapLiveRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, List<SwapRequest>>> getSwapLive(
    String? userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async =>
      await http.repositoryHandler<List<SwapRequest>>(
        result: () async => await dataSource!.getSwapLive(
          userId,
          direction,
          limit,
          sinceTimestamp,
        ),
      );
}
