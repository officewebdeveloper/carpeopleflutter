import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/step_check.dart';

abstract class PostAboutCarRepository {
  Future<Either<Failure, StepCheck>> sendAboutCar(
    String trackId,
    String extraDetails,
  );
}
