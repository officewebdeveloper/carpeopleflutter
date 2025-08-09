import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class TakeRepository {
  Future<Either<Failure, String>> take(
    String? swapId,
    String? userId,
  );
}
