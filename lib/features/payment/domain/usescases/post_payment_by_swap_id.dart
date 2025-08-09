import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/payment_repository.dart';

@injectable
class PostPaymentBySwapId {
  final PaymentRepository? repository;

  PostPaymentBySwapId(this.repository);

  Future<Either<Failure, String>> pay(
    String? swapId,
    String? transactionId,
    String userId,
  ) async {
    return await repository!.pay(swapId, transactionId, userId);
  }
}
