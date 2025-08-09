import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class TakeBackRepository {
  Future<Either<Failure, String>> takeback(
    String? swapId,
    String? userId,
  );
}
