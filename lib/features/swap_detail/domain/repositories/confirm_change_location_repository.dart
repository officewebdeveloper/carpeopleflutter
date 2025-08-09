import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class ConfirmChangeLocationRepository {
  Future<Either<Failure, String>> confirmChangeLocation(
    bool confirmation,
    String? swapLocationId,
  );
}
