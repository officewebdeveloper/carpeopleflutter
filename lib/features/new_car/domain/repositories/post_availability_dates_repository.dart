import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/step_check.dart';

abstract class PostAvailabilityDatesRepository {
  Future<Either<Failure, StepCheck>> sendAvailabilityDates(
    String trackId,
    Map<String, dynamic> data,
  );
}
