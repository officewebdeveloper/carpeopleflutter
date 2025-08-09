import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/swap_request.dart';
import '../../domain/repositories/confirm_swap_request_repository.dart';
import '../datasources/confirm_swap_request_remote_datasource.dart';

@LazySingleton(as: ConfirmSwapRequestRepository)
class ConfirmSwapRequestRepositoryImpl implements ConfirmSwapRequestRepository {
  final ConfirmSwapRequestRemoteDatasource? dataSource;

  ConfirmSwapRequestRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, SwapRequest>> confirmSwapRequest(
          String? swapId, bool isAccepted) async =>
      await http.repositoryHandler<SwapRequest>(
        result: () async => await dataSource!.confirmSwapRequest(
          swapId,
          isAccepted,
        ),
      );
}
