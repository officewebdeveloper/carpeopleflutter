import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/upload_ad_file.dart';
import '../repositories/upload_ad_file_repository.dart';

@injectable
class PostUploadAdFileByTrackId {
  final UploadAdFileRepository? repository;
  PostUploadAdFileByTrackId(this.repository);

  Future<Either<Failure, UploadAdFile>> getData(
    String trackId,
    Uint8List? file,
    int kind,
  ) async {
    return await repository!.uploadAdFile(
      trackId,
      file,
      kind,
    );
  }
}
