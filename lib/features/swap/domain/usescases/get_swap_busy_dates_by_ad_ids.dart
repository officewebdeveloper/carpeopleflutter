import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/swap_dates.dart';
import '../repositories/swap_busy_dates_repository.dart';

@injectable
class GetSwapBusyDatesByAdIds {
  final SwapBusyDatesRepository? repository;

  GetSwapBusyDatesByAdIds(this.repository);

  Future<Either<Failure, SwapDates>> getSwapBusyDates(
    String? senderAdId,
    String? receiverAdId,
  ) async {
    return await repository!.getSwapBusyDates(senderAdId, receiverAdId);
  }
}
