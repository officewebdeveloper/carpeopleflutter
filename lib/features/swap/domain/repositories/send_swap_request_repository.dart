import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/swap_request.dart';

abstract class SendSwapRequestRepository {
  Future<Either<Failure, SwapRequest>> sendSwapRequest(
    String userId,
    Map<String, dynamic> swapReqData,
  );
}
