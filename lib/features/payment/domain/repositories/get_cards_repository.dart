import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/credit_card.dart';

abstract class GetCardsRepository {
  Future<Either<Failure, List<CreditCard>>> getCards(
    String userId,
    String direction,
    int limit,
    String? sinceTimestamp,
  );
}
