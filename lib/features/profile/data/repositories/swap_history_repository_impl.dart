import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/repositories/swap_history_repository.dart';
import '../datasources/swap_history_remote_datasource.dart';

@LazySingleton(as: SwapHistoryRepository)
class SwapHistoryRepositoryImpl implements SwapHistoryRepository {
  final SwapHistoryRemoteDatasource? datasource;

  SwapHistoryRepositoryImpl({
    required this.datasource,
  });
  @override
  Future<Either<Failure, List<SwapRequest>>> getSwapHistory(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
    bool? needComment,
  ) async =>
      await http.repositoryHandler<List<SwapRequest>>(
        result: () async => await datasource!.getSwapHistory(
          userId,
          direction,
          limit,
          sinceTimestamp,
          needComment,
        ),
      );
}
