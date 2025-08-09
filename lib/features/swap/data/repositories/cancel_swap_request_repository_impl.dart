import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/repositories/cancel_swap_request_repository.dart';
import '../datasources/cancel_swap_request_remote_datasource.dart';

@LazySingleton(as: CancelSwapRequestRepository)
class CancelSwapRequestRepositoryImpl implements CancelSwapRequestRepository {
  final CancelSwapRequestRemoteDatasource? dataSource;

  CancelSwapRequestRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, String>> cancelSwapRequest(String? swapId) async =>
      await http.repositoryHandler<String>(
        result: () async => await dataSource!.cancelSwapRequest(
          swapId,
        ),
      );
}
