import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/step_check.dart';

abstract class PostSwapDetailsRepository {
  Future<Either<Failure, StepCheck>> sendSwapDetails(
    String trackId,
    Map<String, dynamic> data,
  );
}
