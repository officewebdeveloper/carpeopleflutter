import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/calc_swap.dart';

abstract class CalcSwapRepository {
  Future<Either<Failure, CalcSwap>> calculateSwap(
    String? senderAdId,
    String? receiverAdId,
    String from,
    String to,
  );
}
