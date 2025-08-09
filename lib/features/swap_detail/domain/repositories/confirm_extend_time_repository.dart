import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class ConfirmExtendTimeRepository {
  Future<Either<Failure, String>> confirmExtendTimeRequest(
    String? extendTimeId,
    String? swapId,
    bool confirmation,
  );
}
