import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class RateRepository {
  Future<Either<Failure, String>> rate(
    String? receiverUserId,
    String? scorerUserId,
    String comment,
    int score,
    String? swapId,
  );
}
