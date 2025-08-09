import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/util/http_util.dart' as http;
import '../../../profile/domain/entities/user.dart';
import '../../domain/repositories/complete_user_signup_repository.dart';
import '../datasources/complete_user_signup_remote_datasource.dart';

@LazySingleton(as: CompleteUserSignupRepository)
class CompleteUserSignupRepositoryImpl implements CompleteUserSignupRepository {
  final CompeleteUserSignupRemoteDatasoure? dataSource;

  CompleteUserSignupRepositoryImpl({
    required this.dataSource,
  });

  @override
  Future<Either<Failure, User>> postCompleteUserSignup(
    String id,
    String fullName,
    String phoneNumber,
  ) async =>
      await http.repositoryHandler<User>(
        result: () async => await dataSource!.postCompleteUserSignup(
          id,
          fullName,
          phoneNumber,
        ),
      );
}
