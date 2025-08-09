import 'dart:typed_data';

import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../profile/domain/entities/user.dart';

abstract class UpdateUserImageRepository {
  Future<Either<Failure, User>> patchUpdateUserImage(
    String id,
    Uint8List? image,
    //OnUploadProgressCallback onUploadProgressCallback,
  );

  Future<Either<Failure, User>> patchUpdateUserDriversLicense(
    String id,
    Uint8List? image,
  );
}
