import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/withdraw.dart';
import '../repositories/withdraw_operation_repository.dart';

@injectable
class GetWithdrawsByUserId {
  final WithdrawOperationRepository? repository;

  GetWithdrawsByUserId(this.repository);

  Future<Either<Failure, List<Withdraw>>> getWithdraws(
    String userId,
    String direction,
    String? sinceTimestamp,
    int limit,
  ) async {
    return await repository!.getWithdraws(
      userId,
      direction,
      sinceTimestamp,
      limit,
    );
  }
}
