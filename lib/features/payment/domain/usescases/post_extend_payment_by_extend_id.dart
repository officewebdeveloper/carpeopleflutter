import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/payment_repository.dart';

@injectable
class PostExtendPaymentByExtendId {
  final PaymentRepository? repository;

  PostExtendPaymentByExtendId(this.repository);

  Future<Either<Failure, String>> pay(
    String userId,
    String? extendId,
    String? transactionId,
  ) async {
    return await repository!.extendPay(userId, extendId, transactionId);
  }
}
