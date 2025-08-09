import 'dart:typed_data';

import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/upload_ad_file.dart';

abstract class UploadAdFileRepository {
  Future<Either<Failure, UploadAdFile>> uploadAdFile(
    String trackId,
    Uint8List? file,
    int kind,
  );
}
