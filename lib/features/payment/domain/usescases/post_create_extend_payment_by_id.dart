import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../profile/domain/entities/er_transaction.dart';
import '../repositories/create_payment_repository.dart';

@injectable
class PostCreateExtendPaymentById {
  final CreatePaymentRepository? repository;

  PostCreateExtendPaymentById(this.repository);

  Future<Either<Failure, ErTransaction>> createPayment(
    String userId,
    String? extendId,
  ) async {
    return await repository!.createExtendPayment(
      userId,
      extendId,
    );
  }
}
