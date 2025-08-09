import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../swap/domain/entities/swap_request.dart';

abstract class SwapHistoryRepository {
  Future<Either<Failure, List<SwapRequest>>> getSwapHistory(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
    bool? needComment,
  );
}
