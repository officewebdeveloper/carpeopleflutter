import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/swap_request.dart';

abstract class GetSwapRequestsRepository {
  Future<Either<Failure, List<SwapRequest>>> getSwapRequests(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  );
}
