import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../profile/domain/entities/user.dart';

abstract class EditUserRepository {
  Future<Either<Failure, User>> putEditUserInfo(
    String id,
    String bio,
    String email,
    String fullName,
    String phoneNumber,
    bool callAllowed,
    String iAmOnSwappyFor,
    String favoriteCars,
  );

  Future<Either<Failure, String>> updateUserRules(
    String id,
    String rules,
  );
}
