import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../profile/domain/entities/user.dart';
import '../../domain/repositories/edit_user_repository.dart';
import '../datasources/edit_user_remote_datasource.dart';

@LazySingleton(as: EditUserRepository)
class EditUserRepositoryImpl implements EditUserRepository {
  final EditUserRemoteDatasoure? dataSource;

  EditUserRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, User>> putEditUserInfo(
    String id,
    String bio,
    String email,
    String fullName,
    String phoneNumber,
    bool callAllowed,
    String iAmOnSwappyFor,
    String favoriteCars,
  ) async =>
      await http.repositoryHandler<User>(
        result: () async => await dataSource!.putEditUserInfo(
          id,
          bio,
          email,
          fullName,
          phoneNumber,
          callAllowed,
          iAmOnSwappyFor,
          favoriteCars,
        ),
      );

  @override
  Future<Either<Failure, String>> updateUserRules(
    String id,
    String rules,
  ) async =>
      await http.repositoryHandler<String>(
        result: () async => await dataSource!.updateUserRules(id, rules),
      );
}
