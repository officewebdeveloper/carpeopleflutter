import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../../../profile/domain/entities/user.dart';

abstract class CompleteUserSignupRepository {
  Future<Either<Failure, User>> postCompleteUserSignup(
    String id,
    String fullName,
    String phoneNumber,
  );
}
