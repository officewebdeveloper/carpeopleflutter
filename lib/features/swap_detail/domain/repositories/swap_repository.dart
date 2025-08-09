import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../swap/domain/entities/swap_request.dart';

abstract class SwapRepository {
  Future<Either<Failure, SwapRequest>> getSwap(String? swapId);
}
