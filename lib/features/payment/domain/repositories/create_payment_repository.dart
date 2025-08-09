import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../profile/domain/entities/er_transaction.dart';

abstract class CreatePaymentRepository {
  Future<Either<Failure, ErTransaction>> createPayment(
    String userId,
    String? swapId,
  );

  Future<Either<Failure, ErTransaction>> createExtendPayment(
    String userId,
    String? extendId,
  );
}
