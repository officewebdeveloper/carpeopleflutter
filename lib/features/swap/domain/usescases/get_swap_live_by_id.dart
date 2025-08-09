import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/swap_request.dart';
import '../repositories/swap_live_repository.dart';

@injectable
class GetSwapLiveById {
  final SwapLiveRepository? repository;

  GetSwapLiveById(this.repository);

  Future<Either<Failure, List<SwapRequest>>> getSwapLive(
    String? userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  ) async {
    return await repository!.getSwapLive(
      userId,
      direction,
      limit,
      sinceTimestamp,
    );
  }
}
