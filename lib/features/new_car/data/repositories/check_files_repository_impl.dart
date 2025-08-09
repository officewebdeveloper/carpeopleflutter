import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/step_check.dart';
import '../../domain/repositories/check_files_repository.dart';
import '../datasources/check_files_remote_datasource.dart';

@LazySingleton(as: CheckFilesRepository)
class CheckFilesRepositoryImpl implements CheckFilesRepository {
  final CheckFilesRemoteDatasource? dataSource;

  CheckFilesRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, StepCheck>> checkFiles(String trackId) async =>
      await http.repositoryHandler<StepCheck>(
        result: () async => await dataSource!.checkFiles(trackId),
      );
}
