import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/withdraw_operation_repository.dart';

@injectable
class DeleteWithdrawRequestById {
  final WithdrawOperationRepository? repository;

  DeleteWithdrawRequestById(this.repository);
  Future<Either<Failure, String>> deleteWithdraw(String? withdrawId) async {
    return repository!.deleteWithdraw(withdrawId);
  }
}
