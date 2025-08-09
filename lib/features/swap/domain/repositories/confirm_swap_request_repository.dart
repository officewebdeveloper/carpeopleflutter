import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/swap_request.dart';

abstract class ConfirmSwapRequestRepository {
  Future<Either<Failure, SwapRequest>> confirmSwapRequest(
    String? swapId,
    bool isAccepted,
  );
}
