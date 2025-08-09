import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failures.dart';
import '../entities/user.dart';
import '../repositories/edit_user_repository.dart';

@injectable
class PutEditUserInfo {
  final EditUserRepository? repository;
  PutEditUserInfo(this.repository);

  Future<Either<Failure, User>> getData(
    String id,
    String bio,
    String email,
    String fullName,
    String phoneNumber,
    bool callAllowed,
    String iAmOnSwappyFor,
    String favoriteCars,
  ) async {
    return await repository!.putEditUserInfo(
      id,
      bio,
      email,
      fullName,
      phoneNumber,
      callAllowed,
      iAmOnSwappyFor,
      favoriteCars,
    );
  }
}
