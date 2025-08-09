import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/credit_card.dart';

abstract class AddCardRepository {
  Future<Either<Failure, CreditCard>> addCard(
    String userId,
    Map<String, dynamic> requestData,
  );
}
