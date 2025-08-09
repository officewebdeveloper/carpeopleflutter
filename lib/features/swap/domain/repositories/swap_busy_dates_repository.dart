import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/swap_dates.dart';

abstract class SwapBusyDatesRepository {
  Future<Either<Failure, SwapDates>> getSwapBusyDates(
    String? senderAdId,
    String? receiverAdId,
  );
}
