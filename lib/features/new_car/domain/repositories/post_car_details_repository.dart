import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/step_check.dart';

abstract class PostCarDetailsRepository {
  Future<Either<Failure, StepCheck>> sendCarDetails(
    String trackId,
    Map<String, dynamic> data,
  );
}
