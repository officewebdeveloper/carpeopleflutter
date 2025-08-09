import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/step_check.dart';
import '../repositories/check_files_repository.dart';

@injectable
class GetCheckFilesByTrackId {
  final CheckFilesRepository? repository;
  GetCheckFilesByTrackId(this.repository);

  Future<Either<Failure, StepCheck>> getData(String trackId) async {
    return await repository!.checkFiles(trackId);
  }
}
