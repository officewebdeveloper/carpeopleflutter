import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../profile/domain/entities/er_transaction.dart';
import '../repositories/create_payment_repository.dart';

@injectable
class PostCreatePaymentById {
  final CreatePaymentRepository? repository;

  PostCreatePaymentById(this.repository);

  Future<Either<Failure, ErTransaction>> createPayment(
    String userId,
    String? swapId,
  ) async {
    return await repository!.createPayment(
      userId,
      swapId,
    );
  }
}
