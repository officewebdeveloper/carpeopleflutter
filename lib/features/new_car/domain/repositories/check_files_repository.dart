import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/step_check.dart';

abstract class CheckFilesRepository {
  Future<Either<Failure, StepCheck>> checkFiles(String trackId);
}
