import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/credit_card.dart';

abstract class UpdateCardRepository {
  Future<Either<Failure, CreditCard>> updateCard(
    String userId,
    String? cardId,
    Map<String, dynamic> requestData,
  );
}
