import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';

abstract class CancelChangeLocationRepository {
  Future<Either<Failure, String>> cancelChangeLocation(
    String? swapLocationId,
  );
}
