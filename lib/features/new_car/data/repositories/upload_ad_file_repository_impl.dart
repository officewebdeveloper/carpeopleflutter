import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../domain/entities/upload_ad_file.dart';
import '../../domain/repositories/upload_ad_file_repository.dart';
import '../datasources/upload_ad_file_remote_datasource.dart';

@LazySingleton(as: UploadAdFileRepository)
class UploadAdFileRepositoryImpl implements UploadAdFileRepository {
  final UploadAdFileRemoteDatasource? dataSource;

  UploadAdFileRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, UploadAdFile>> uploadAdFile(
    String trackId,
    Uint8List? file,
    int kind,
  ) async =>
      await http.repositoryHandler<UploadAdFile>(
        result: () async => await dataSource!.uploadAdFile(
          trackId,
          file,
          kind,
        ),
      );
}
