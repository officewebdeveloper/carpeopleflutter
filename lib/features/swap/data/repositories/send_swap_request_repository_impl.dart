import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/swap_request.dart';
import '../../domain/repositories/send_swap_request_repository.dart';
import '../datasources/send_swap_request_remote_datasource.dart';

@LazySingleton(as: SendSwapRequestRepository)
class SendSwapRequestRepositoryImpl implements SendSwapRequestRepository {
  final SendSwapRequestRemoteDatasource? dataSource;

  SendSwapRequestRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, SwapRequest>> sendSwapRequest(
    String userId,
    Map<String, dynamic> swapReqData,
  ) async =>
      await http.repositoryHandler<SwapRequest>(
        result: () async => await dataSource!.sendSwapRequest(
          userId,
          swapReqData,
        ),
      );
}
