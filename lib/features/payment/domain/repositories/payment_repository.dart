import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class PaymentRepository {
  Future<Either<Failure, String>> pay(
    String? swapId,
    String? transactionId,
    String userId,
  );

  Future<Either<Failure, String>> extendPay(
    String userId,
    String? extendId,
    String? transactionId,
  );
}
