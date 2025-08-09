import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../swap/domain/entities/swap_request.dart';
import '../../domain/repositories/swap_repository.dart';
import '../datasources/swap_remote_datasource.dart';

@LazySingleton(as: SwapRepository)
class SwapRepositoryImpl implements SwapRepository {
  final SwapRemoteDatasource? datasource;

  SwapRepositoryImpl({
    required this.datasource,
  });

  @override
  Future<Either<Failure, SwapRequest>> getSwap(
    String? swapId,
  ) async =>
      await http.repositoryHandler<SwapRequest>(
        result: () async => await datasource!.getSwap(swapId),
      );
}
