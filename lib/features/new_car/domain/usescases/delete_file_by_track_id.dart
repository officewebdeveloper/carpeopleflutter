import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/step_check.dart';
import '../repositories/delete_file_repository.dart';

@injectable
class DeleteFileByTrackId {
  final DeleteFileRepository? repository;
  DeleteFileByTrackId(this.repository);

  Future<Either<Failure, StepCheck>> getData(String? trackId, int kind) async {
    return await repository!.deleteFile(trackId, kind);
  }
}
