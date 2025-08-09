import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/swap_request.dart';

abstract class SwapLiveRepository {
  Future<Either<Failure, List<SwapRequest>>> getSwapLive(
    String? userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  );
}
