import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/withdraw_operation_repository.dart';

@injectable
class CreateWithdrawRequestById {
  final WithdrawOperationRepository? repository;

  CreateWithdrawRequestById(this.repository);

  Future<Either<Failure, String>> createWithdrawRequest(
    String userId,
    String creditCardId,
    int amount,
  ) async {
    return await repository!.createWithdrawRequest(
      userId,
      creditCardId,
      amount,
    );
  }
}
