import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class CancelExtendTimeRepository {
  Future<Either<Failure, String>> cancelExtendTimeRequest(
    String? extendTimeId,
  );
}
