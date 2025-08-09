import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/withdraw.dart';

abstract class WithdrawOperationRepository {
  Future<Either<Failure, String>> createWithdrawRequest(
    String userId,
    String creditCardId,
    int amount,
  );

  Future<Either<Failure, String>> deleteWithdraw(String? withdrawId);

  Future<Either<Failure, List<Withdraw>>> getWithdraws(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  );
}
