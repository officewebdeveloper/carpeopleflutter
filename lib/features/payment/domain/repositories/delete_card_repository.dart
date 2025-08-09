import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class DeleteCardRepository {
  Future<Either<Failure, String>> deleteCard(
    String? cardId,
  );
}
