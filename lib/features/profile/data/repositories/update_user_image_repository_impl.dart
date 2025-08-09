import 'dart:typed_data';

import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../profile/domain/entities/user.dart';
import '../../domain/repositories/update_user_image_repository.dart';
import '../datasources/update_user_image_remote_datasource.dart';

@LazySingleton(as: UpdateUserImageRepository)
class UpdateUserImageRepositoryImpl implements UpdateUserImageRepository {
  final UpdateUserImageRemoteDatasource? dataSource;

  UpdateUserImageRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, User>> patchUpdateUserImage(
    String id,
    Uint8List? image,
  ) async =>
      await http.repositoryHandler<User>(
        result: () async => await dataSource!.patchUpdateUserImage(
          id,
          image,
        ),
      );

  @override
  Future<Either<Failure, User>> patchUpdateUserDriversLicense(
    String id,
    Uint8List? image,
  ) async =>
      await http.repositoryHandler<User>(
        result: () async => await dataSource!.patchUpdateUserDriversLisence(
          id,
          image,
        ),
      );
}
