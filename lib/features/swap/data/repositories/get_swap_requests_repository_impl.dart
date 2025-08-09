import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/swap_request.dart';
import '../../domain/repositories/get_swap_requests_repository.dart';
import '../datasources/get_swap_requests_remote_datasource.dart';

@LazySingleton(as: GetSwapRequestsRepository)
class GetSwapRequestsRepositoryImpl implements GetSwapRequestsRepository {
  final GetSwapRequestsRemoteDatasource? dataSource;

  GetSwapRequestsRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, List<SwapRequest>>> getSwapRequests(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async =>
      await http.repositoryHandler<List<SwapRequest>>(
        result: () async => await dataSource!.getSwapRequests(
          userId,
          direction,
          limit,
          sinceTimestamp,
        ),
      );
}
