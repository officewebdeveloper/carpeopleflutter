import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/step_check.dart';

abstract class DeleteFileRepository {
  Future<Either<Failure, StepCheck>> deleteFile(String? trackId, int kind);
}
