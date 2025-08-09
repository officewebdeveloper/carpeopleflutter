import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class CancelSwapRequestRepository {
  Future<Either<Failure, String>> cancelSwapRequest(
    String? swapId,
  );
}
