import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../profile/domain/entities/user.dart';
import '../repositories/update_user_image_repository.dart';

@injectable
class PatchUpdateUserDriversLisence {
  final UpdateUserImageRepository? repository;
  PatchUpdateUserDriversLisence(this.repository);

  Future<Either<Failure, User>> getData(
    String id,
    Uint8List? image,
  ) async {
    return await repository!.patchUpdateUserDriversLicense(
      id,
      image,
    );
  }
}
