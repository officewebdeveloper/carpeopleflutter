import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/step_check.dart';
import '../../domain/repositories/delete_file_repository.dart';
import '../datasources/delete_file_remote_datasource.dart';

@LazySingleton(as: DeleteFileRepository)
class DeleteFileRepositoryImpl implements DeleteFileRepository {
  final DeleteFileRemoteDatasource? dataSource;

  DeleteFileRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, StepCheck>> deleteFile(
    String? trackId,
    int kind,
  ) async =>
      await http.repositoryHandler<StepCheck>(
        result: () async => await dataSource!.deleteFile(trackId, kind),
      );
}
